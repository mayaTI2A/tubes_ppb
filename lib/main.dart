import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const OutlinkApp());
}

class OutlinkApp extends StatelessWidget {
  const OutlinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Outlink',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Inter',
      ),
      home: const LoginScreen(),
    );
  }
}