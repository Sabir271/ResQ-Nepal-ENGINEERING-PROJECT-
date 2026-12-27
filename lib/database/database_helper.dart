
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  // Singleton: one shared database manager for the app.
  DatabaseHelper._privateConstructor();

  static final DatabaseHelper instance =
      DatabaseHelper._privateConstructor();

  static Database? _database;

  // Get database, or create it if it doesn't exist.
  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  // Initialize SQLite database.
  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'resq_nepal.db');

    return await openDatabase(
      path,
      version: 3,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _createDatabase,
      onUpgrade: (db, oldVersion, newVersion) async {
  if (oldVersion < 2) {
    await db.execute(
      'ALTER TABLE users ADD COLUMN phone TEXT NOT NULL DEFAULT ""',
    );
  }

  if (oldVersion < 3) {
    await db.execute(
      'ALTER TABLE users ADD COLUMN password_hash TEXT',
    );

    await db.execute(
      'ALTER TABLE users ADD COLUMN password_salt TEXT',
    );
  }
},
    );
  }

  // Create all project tables.
  Future<void> _createDatabase(Database db, int version) async {
    // 1. Users
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        phone TEXT NOT NULL,
        password_hash TEXT,
        password_salt TEXT,
        role TEXT NOT NULL DEFAULT 'user',
        created_at TEXT NOT NULL
      )
    ''');

    // 2. Disaster reports
    await db.execute('''
      CREATE TABLE disaster_reports (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER,
        disaster_type TEXT NOT NULL,
        description TEXT NOT NULL,
        district TEXT NOT NULL,
        municipality TEXT NOT NULL,
        severity TEXT NOT NULL,
        status TEXT NOT NULL DEFAULT 'pending',
        created_at TEXT NOT NULL,
        FOREIGN KEY (user_id) REFERENCES users(id)
      )
    ''');

    // 3. SOS emergency records
    await db.execute('''
      CREATE TABLE sos_alerts (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER,
        latitude REAL,
        longitude REAL,
        created_at TEXT NOT NULL,
        FOREIGN KEY (user_id) REFERENCES users(id)
      )
    ''');

    // 4. Emergency contacts
    await db.execute('''
      CREATE TABLE emergency_contacts (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        phone TEXT NOT NULL,
        contact_type TEXT NOT NULL,
        district TEXT
      )
    ''');

    // 5. Disaster safety guides
    await db.execute('''
      CREATE TABLE safety_guides (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        disaster_type TEXT NOT NULL,
        instructions TEXT NOT NULL
      )
    ''');

    // 6. News and alerts
    await db.execute('''
      CREATE TABLE alerts (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        message TEXT NOT NULL,
        district TEXT,
        created_at TEXT NOT NULL,
        is_active INTEGER NOT NULL DEFAULT 1
      )
    ''');

    // 7. Report status history
    await db.execute('''
      CREATE TABLE report_status_history (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        report_id INTEGER NOT NULL,
        old_status TEXT,
        new_status TEXT NOT NULL,
        changed_at TEXT NOT NULL,
        FOREIGN KEY (report_id)
          REFERENCES disaster_reports(id)
          ON DELETE CASCADE
      )
    ''');
  }
}
