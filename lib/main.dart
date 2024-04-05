import 'package:expense_tracker/expense_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:math';
import './form.dart';
import 'package:fl_chart/fl_chart.dart';
import './expense_controller.dart';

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
  final expenseController = Get.put(ExpenseController());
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
                  margin: EdgeInsets.only(top: 25),
                  child: Text("Recent Transactions")),
              Expanded(
                  child: ListView.builder(
                      itemCount: 3,
                      itemBuilder: (context, index) {
                        String firstName = getRandomName();
                        int amount = getAmount();
                        return Card(
                          margin: const EdgeInsets.all(12),
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text("Amount : $amount"),
                                        Text("$firstName"),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      })),
                      
                      
            ],
          ),
        ),
      ),
    );
  }
}

int getAmount() {
  final List<int> amounts = [
    250,
    7000,
    300,
    20,
  ];
  final Random random = Random();
  return amounts[random.nextInt(amounts.length)];
}

String getRandomName() {
  final List<String> names = [
    "Entertainment",
    "Food",
    "Stationary Supplies",
    "Transport"
  ];
  final Random random = Random();
  return names[random.nextInt(names.length)];
}

class PieChartWidget extends StatefulWidget {
  const PieChartWidget({Key? key}) : super(key: key);

  @override
  State<PieChartWidget> createState() => _PieChartWidgetState();
}

class _PieChartWidgetState extends State<PieChartWidget> {
  final expenseController = Get.put(ExpenseController());
  late List<PieChartSectionData> pieChartData;

  @override
  void initState() {
    super.initState();
    // Initialize pieChartData after expenseController is initialized
    pieChartData = [
      PieChartSectionData(
          value: 10,
          color: Color.fromRGBO(182, 81, 73, 1),
          title: 'Food',
          radius: 100),
      PieChartSectionData(
          value: 40,
          color: Color.fromRGBO(224, 155, 128, 1),
          title: 'Entertainment',
          radius: 100),
      PieChartSectionData(
          value: 40,
          color: Color.fromRGBO(232, 223, 206, 1),
          title: 'Stationary Supplies',
          radius: 100),
      PieChartSectionData(
          value: 10,
          color: Color.fromRGBO(126, 142, 101, 1),
          title: 'Transport',
          radius: 100)
    ];
  }
  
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
