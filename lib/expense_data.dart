import 'package:flutter/material.dart';

class ExpensePage extends StatefulWidget {
  const ExpensePage({super.key});

  @override
  State<ExpensePage> createState() => _ExpenseState();
}

class _ExpenseState extends State<ExpensePage> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController _categoryController = TextEditingController();
  TextEditingController _amtController = TextEditingController();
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
                          String category = _categoryController.text;
                          String amt = _amtController.text;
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
