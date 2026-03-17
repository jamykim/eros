import 'package:flutter/material.dart';
import 'screens/splash_screen.dart'; // 곧 만들 스플래시 화면

void main() {
  runApp(const ErosApp());
}

class ErosApp extends StatelessWidget {
  const ErosApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Eros',
      debugShowCheckedModeBanner: false, // 디버그 띠 제거
      theme: ThemeData(
        primaryColor: const Color(0xFF003A2B),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const SplashScreen(), // 스플래시 화면을 시작점으로 설정
    );
  }
}
