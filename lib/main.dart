import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const OrderPocketApp());
}

class OrderPocketApp extends StatelessWidget {
  const OrderPocketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'OrderPocket',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}