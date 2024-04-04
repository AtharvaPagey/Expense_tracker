import 'package:expense_tracker/expense_data.dart';
import 'package:flutter/material.dart';
import 'dart:math';
import './form.dart';
import 'package:fl_chart/fl_chart.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/second': (context) => const ExpensePage(),
        '/third': (context) => const FormPage(),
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
        child: Center(
          child: Column(
            children: [
              PieChartWidget(),
              Container(
                  height: 40,
                  width: 160,
                  margin: EdgeInsets.all(20),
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
                      "Add expense",
                      style: TextStyle(color: Colors.black),
                    ),
                  )),
              Container(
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
                      Navigator.pushNamed(context, '/third');
                    },
                    child: Text(
                      "Create New Budget",
                      style: TextStyle(color: Colors.black),
                    ),
                  )),
              Container(
                  height: 80,
                  width: 200,
                  padding: EdgeInsets.all(10),
                  margin: EdgeInsets.all(20),
                  child: TransactionList()),
            ],
          ),
        ),
      ),
    );
  }
}

class TransactionList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 1,
      physics: const NeverScrollableScrollPhysics(), // Prevent scrolling within ListView
      shrinkWrap: true,
      itemBuilder: (ctx, index) {
        return Card(
          elevation: 5,
          color: Color.fromARGB(255, 255, 255, 255),
          
          child: ListTile(
            title: Text('dusane'),
            subtitle: Text('amey'),
            // Other properties you want to display like description, category, etc.
          ),
          
        );
      },
    );
  }
}

class PieChartWidget extends StatelessWidget {
  final List<PieChartSectionData> pieChartData = [
    PieChartSectionData(
        value: 10,
        color: Color.fromRGBO(182, 81, 73, 1),
        title: 'Food',
        radius: 100),
    PieChartSectionData(
        value: 30,
        color: Color.fromRGBO(224, 155, 128, 1),
        title: 'Entertainment',
        radius: 100),
    PieChartSectionData(
        value: 50,
        color: Color.fromRGBO(232, 223, 206, 1),
        title: 'Stationary Supplies',
        radius: 100),
    PieChartSectionData(
        value: 10,
        color: Color.fromRGBO(126, 142, 101, 1),
        title: 'Savings',
        radius: 100)
  ];

  PieChartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: 200,
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.only(top: 15, bottom: 40),
      child: PieChart(
        PieChartData(
          centerSpaceRadius: 5,
          borderData: FlBorderData(show: false),
          sectionsSpace: 2,
          sections: pieChartData,
        ),
      ),
    );
  }
}
