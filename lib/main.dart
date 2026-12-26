
import 'package:flutter/material.dart';
import 'screens/crud_test_screen.dart';

void main() {
  runApp(const ResQNepalApp());
}

class ResQNepalApp extends StatelessWidget {
  const ResQNepalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ResQ Nepal',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,
        ),
        useMaterial3: true,
      ),
      home: const CrudTestScreen(),
    );
  }
}
/*import 'package:material_ui/material_ui.dart';
import 'screens/login_page.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ResQ Nepal',
      home: const LoginPage(),
    );
  }
}*/
