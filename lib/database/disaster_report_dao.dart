
import 'package:sqflite/sqflite.dart';
import 'database_helper.dart';

class DisasterReportDao {
  final DatabaseHelper _databaseHelper = DatabaseHelper.instance;

  // CREATE: Insert a new disaster report.
  Future<int> insertReport({
    required int userId,
    required String disasterType,
    required String description,
    required String district,
    required String municipality,
    required String severity,
  }) async {
    final db = await _databaseHelper.database;

    final report = {
      'user_id': userId,
      'disaster_type': disasterType,
      'description': description,
      'district': district,
      'municipality': municipality,
      'severity': severity,
      'status': 'pending',
      'created_at': DateTime.now().toIso8601String(),
    };

    return await db.insert(
      'disaster_reports',
      report,
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }
// READ: Retrieve all disaster reports.
Future<List<Map<String, dynamic>>> getAllReports() async {
  final db = await _databaseHelper.database;

  return await db.query(
    'disaster_reports',
    orderBy: 'created_at DESC',
  );
}
// UPDATE: Change a disaster report's status.
Future<int> updateReportStatus({
  required int reportId,
  required String newStatus,
}) async {
  final db = await _databaseHelper.database;

  return await db.update(
    'disaster_reports',
    {'status': newStatus},
    where: 'id = ?',
    whereArgs: [reportId],
  );
}
// DELETE: Remove a disaster report by ID.
Future<int> deleteReport(int reportId) async {
  final db = await _databaseHelper.database;

  return await db.delete(
    'disaster_reports',
    where: 'id = ?',
    whereArgs: [reportId],
  );
}

}
