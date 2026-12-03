import 'package:flutter/material.dart';
import 'employee_list_screen.dart';

void main() => runApp(const EmployeeApp());

class EmployeeApp extends StatelessWidget {
  const EmployeeApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Employees',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
        home: const EmployeeListScreen(),
      );
}
