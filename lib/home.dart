import 'package:flutter/material.dart';
import 'dart:math';
import 'package:fl_chart/fl_chart.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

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
            Center(
                child: Container(
                    height: 200,
                    width: 200,
                    padding: EdgeInsets.all(10),
                    margin: EdgeInsets.all(10),
                    child: PieChartWidget())),
            Center(
                child: Container(
                    height: 40,
                    width: 160,
                    padding: EdgeInsets.all(20),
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

class PieChartWidget extends StatelessWidget {
  final List<PieChartSectionData> pieChartData = [
    PieChartSectionData(
        value: 50,
        color: Color.fromRGBO(182, 81, 73, 1),
        title: 'Food',
        radius: 200),
    PieChartSectionData(
        value: 20,
        color: Color.fromRGBO(224, 155, 128, 1),
        title: 'Entertainment',
        radius: 200),
    PieChartSectionData(
        value: 10,
        color: Color.fromRGBO(232, 223, 206, 1),
        title: 'Stationary Supplies',
        radius: 200),
    PieChartSectionData(
        value: 20,
        color: Color.fromRGBO(126, 142, 101, 1),
        title: 'Savings',
        radius: 200)
  ];

  PieChartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return PieChart(
      PieChartData(
        centerSpaceRadius: 5,
        borderData: FlBorderData(show: false),
        sectionsSpace: 2,
        sections: pieChartData,
      ),
    );
  }
}
