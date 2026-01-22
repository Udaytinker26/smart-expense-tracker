import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/expense_provider.dart';
import '../models/expense_model.dart';
import '../utils/category_ai.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final titleCtrl = TextEditingController();
  final amountCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Expense"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(labelText: "Expense Title"),
            ),
            TextField(
              controller: amountCtrl,
              decoration: const InputDecoration(labelText: "Amount"),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              onPressed: () {
                final detectedCategory =
                CategoryAI.detectCategory(titleCtrl.text);

                final expense = Expense(
                  title: titleCtrl.text,
                  amount: double.parse(amountCtrl.text),
                  category: detectedCategory,
                  date: DateTime.now().toString().substring(0, 10),
                );


                Provider.of<ExpenseProvider>(
                  context,
                  listen: false,
                ).addExpense(expense);

                Navigator.pop(context);
              },
              child: const Text("Save Expense"),
            ),
          ],
        ),
      ),
    );
  }
}
