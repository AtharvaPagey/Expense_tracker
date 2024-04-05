import 'dart:ffi';
import './expense_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ExpensePage extends StatefulWidget {
  const ExpensePage({super.key});

  @override
  State<ExpensePage> createState() => _ExpenseState();
}

class _ExpenseState extends State<ExpensePage> {
  final expenseController = Get.find<ExpenseController>();
  final _formKey = GlobalKey<FormState>();
  double totalExpenditure = 0;
  double foodExpenditure = 0;
  double stationaryExpenditure = 0;
  double entertainmentExpenditure = 0;
  double transportExpenditure = 0;
  late double amount;

  late String category;
  late double foodValue;
  late double entertainmentValue;
  late double stationaryValue;
  late double transportValue;

  void calc() {
    totalExpenditure = totalExpenditure + amount;
    switch (category) {
      case "Food":
        foodExpenditure += amount;
        break;
      case "Entertainment":
        entertainmentExpenditure += amount;
        break;
      case "Stationary Supplies":
        stationaryExpenditure += amount;
        break;
      case "Transport":
        transportExpenditure += amount;
        break;
    }
    expenseController.foodValue(foodExpenditure / totalExpenditure) * 100;
    expenseController.entertainmentValue
        (entertainmentExpenditure / totalExpenditure) * 100;
    expenseController.stationaryValue
        (stationaryExpenditure / totalExpenditure) * 100;
    expenseController.transportValue
        (transportExpenditure / totalExpenditure) * 100;
  }

  TextEditingController _categoryController = TextEditingController();
  TextEditingController _amtController = TextEditingController();

  @override
  void initState() {
    super.initState();
    totalExpenditure = 0;
    foodExpenditure = 0;
    stationaryExpenditure = 0;
    entertainmentExpenditure = 0;
    transportExpenditure = 0;
  }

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
        padding: EdgeInsets.all(8),
        child: Column(
          children: [
            Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextFormField(
                      controller: _categoryController,
                      decoration: InputDecoration(
                        labelText: 'Category',
                      ),
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return 'Category';
                        }
                        return null;
                      },
                    ),
                    TextFormField(
                      controller: _amtController,
                      decoration: InputDecoration(
                        labelText: 'Amount',
                      ),
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return 'Please enter amount';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16.0),
                    ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState?.validate() ?? false) {
                          // Form is valid, process data
                          category = _categoryController.text;
                          String amt = _amtController.text;
                          amount = double.parse(amt);
                          calc();
                          
                          // Process data further (e.g., submit to API, save to database, etc.)
                          // For now, just print the data
                          print('Category: $category');
                          print('Amount: $amt');
                          
                        }
                      },
                      child: Text('Submit'),
                    ),
                  ],
                ))
          ],
        ),
      ),
    );
  }
}
