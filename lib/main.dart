import 'package:flutter/material.dart';
import 'dart:math';
import './form.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/second': (context) => FormPage(),
      },
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("SpendSmart")),
        flexibleSpace: Container(
          decoration: BoxDecoration(
              gradient: LinearGradient(colors: [
            const Color(0xFF007ADF),
            Color(0xFF00ECBC),
          ])),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Stack(),
            Center(
                child: Container(
                    height: 40,
                    width: 160,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: LinearGradient(colors: [
                          const Color(0xFF007ADF),
                          Color(0xFF00ECBC),
                        ], transform: const GradientRotation(pi / 4))),
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/second');
                      },
                      child: Text(
                        "Create New Budget",
                        style: TextStyle(color: Colors.black),
                      ),
                    )))
          ],
        ),
      ),
    );
  }
}
