import 'package:flutter/material.dart';
import 'screen/home_page.dart';

void main() {
  runApp(const Cet103BookStore());
}

class Cet103BookStore extends StatelessWidget {
  const Cet103BookStore({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFFE0B2), // สีส้มอ่อน
          titleTextStyle: TextStyle(
            fontSize: 20,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}
