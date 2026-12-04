import 'package:flutter/material.dart';
import 'package:frist_app_ui/screens/BootomNavigatobar.dart';
import 'package:frist_app_ui/screens/splash%20Screen.dart';
// import 'package:frist_app_ui/screens/Login_bage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: splash_Screen());
  }
}
