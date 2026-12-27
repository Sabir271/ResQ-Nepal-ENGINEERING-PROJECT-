
import 'package:sqflite/sqflite.dart';
import 'database_helper.dart';

class UserDao {
  final DatabaseHelper _databaseHelper = DatabaseHelper.instance;

  // CREATE: Insert a new user.
  Future<int> insertUser({
    required String name,
    required String email,
    required String phone,
    String role = 'user',
  }) async {
    final db = await _databaseHelper.database;

    final user = {
      'name': name,
      'email': email,
      'phone': phone,
      'role': role,
      'created_at': DateTime.now().toIso8601String(),
    };

    return await db.insert(
      'users',
      user,
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }
}
