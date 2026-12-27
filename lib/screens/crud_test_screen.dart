
import 'package:flutter/material.dart';
import '../database/user_dao.dart';
import '../database/disaster_report_dao.dart';

class CrudTestScreen extends StatefulWidget {
  const CrudTestScreen({super.key});

  @override
  State<CrudTestScreen> createState() => _CrudTestScreenState();
}

class _CrudTestScreenState extends State<CrudTestScreen> {
  final UserDao _userDao = UserDao();
  final DisasterReportDao _reportDao = DisasterReportDao();

  String _result = 'Press the button to test database operations.';
  bool _loading = false;

  // Test all four CRUD operations.
  Future<void> _testDatabase() async {
    setState(() {
      _loading = true;
      _result = 'Testing CRUD operations...';
    });

    try {
      final timestamp = DateTime.now().millisecondsSinceEpoch;

      // 1. CREATE a test user.
      final userId = await _userDao.insertUser(
  name: 'Test User',
  email: 'test$timestamp@resqnepal.example',
  phone: '9800000000',
);

      // 2. CREATE a disaster report.
      final reportId = await _reportDao.insertReport(
        userId: userId,
        disasterType: 'Flood',
        description: 'Test disaster report',
        district: 'Kathmandu',
        municipality: 'Kathmandu Metropolitan City',
        severity: 'High',
      );

      // 3. READ all reports.
      final reports = await _reportDao.getAllReports();

      final createdReport = reports.firstWhere(
        (report) => report['id'] == reportId,
      );

      // 4. UPDATE the report status.
      await _reportDao.updateReportStatus(
        reportId: reportId,
        newStatus: 'resolved',
      );

      final updatedReports = await _reportDao.getAllReports();

      final updatedReport = updatedReports.firstWhere(
        (report) => report['id'] == reportId,
      );

      // 5. DELETE the test report.
      final deletedRows = await _reportDao.deleteReport(reportId);

      if (!mounted) return;

      setState(() {
        _result = '''
CRUD TEST SUCCESSFUL!

User ID: $userId
Report ID: $reportId

CREATE: Successful
READ: ${createdReport['disaster_type']}
UPDATE: ${updatedReport['status']}
DELETE: ${deletedRows == 1 ? 'Successful' : 'Failed'}
''';
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _result = 'CRUD TEST FAILED:\n$e';
      });
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Database CRUD Test'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: SelectableText(_result),
              ),
            ),
            ElevatedButton(
              onPressed: _loading ? null : _testDatabase,
              child: const Text('Run CRUD Test'),
            ),
          ],
        ),
      ),
    );
  }
}
