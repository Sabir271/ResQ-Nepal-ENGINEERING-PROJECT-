import 'package:sqflite/sqflite.dart';
import 'package:bcrypt/bcrypt.dart';

import 'database_helper.dart';

class UserDao {
  final DatabaseHelper _databaseHelper = DatabaseHelper.instance;

  // CREATE: Register a new user.
  Future<int> insertUser({
    required String name,
    required String phone,
    required String password,
    String role = 'user',
  }) async {
    final db = await _databaseHelper.database;

    // Generate a secure password hash.
    final salt = BCrypt.gensalt();
    final passwordHash = BCrypt.hashpw(password, salt);

    final user = {
      'name': name,
      'email': '$phone@resqnepal.local',
      'phone': phone,
      'password_hash': passwordHash,
      'password_salt': salt,
      'role': role,
      'created_at': DateTime.now().toIso8601String(),
    };

    return await db.insert(
      'users',
      user,
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  // READ: Find a user by phone number.
  Future<Map<String, Object?>?> getUserByPhone(String phone) async {
    final db = await _databaseHelper.database;

    final results = await db.query(
      'users',
      where: 'phone = ?',
      whereArgs: [phone],
      limit: 1,
    );

    if (results.isEmpty) {
      return null;
    }

    return results.first;
  }

  // VERIFY: Check the entered password.
  Future<bool> verifyPassword(String phone, String password) async {
    final user = await getUserByPhone(phone);

    if (user == null) {
      return false;
    }

    final storedHash = user['password_hash'];

    if (storedHash == null) {
      return false;
    }

    return BCrypt.checkpw(password, storedHash as String);
  }
}