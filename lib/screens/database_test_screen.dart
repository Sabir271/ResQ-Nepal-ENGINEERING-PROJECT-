import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class DatabaseTestScreen extends StatefulWidget {
  const DatabaseTestScreen({super.key});

  @override
  State<DatabaseTestScreen> createState() => _DatabaseTestScreenState();
}

class _DatabaseTestScreenState extends State<DatabaseTestScreen> {
  String _result = 'Testing database...';
  bool _loading = false;

  Future<void> _testDatabase() async {
    setState(() {
      _loading = true;
      _result = 'Checking database...';
    });

    try {
      final db = await DatabaseHelper.instance.database;

      final tables = await db.rawQuery(
        "SELECT name FROM sqlite_master "
        "WHERE type='table' AND name NOT LIKE 'sqlite_%' "
        "ORDER BY name",
      );

      final names = tables.map((row) => row['name']).join('\n');

      if (!mounted) return;

      setState(() {
        _result = 'Database opened successfully!\n\nTables found:\n$names';
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _result = 'Database test failed:\n$e';
      });
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _testDatabase();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ResQ Nepal Database Test'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('SQLite database verification'),
            const SizedBox(height: 16),
            if (_loading) const LinearProgressIndicator(),
            Expanded(
              child: SingleChildScrollView(
                child: Text(_result),
              ),
            ),
            ElevatedButton(
              onPressed: _loading ? null : _testDatabase,
              child: const Text('Test Database Again'),
            ),
          ],
        ),
      ),
    );
  }
}