import 'package:flutter/material.dart';
import '../db/expense_db.dart';
import '../models/expense_model.dart';

class ExpenseProvider with ChangeNotifier {
  List<Expense> _expenses = [];

  List<Expense> get expenses => _expenses;

  Future<void> loadExpenses() async {
    _expenses = await ExpenseDB.instance.getAllExpenses();
    notifyListeners();
  }

  Future<void> addExpense(Expense expense) async {
    await ExpenseDB.instance.insertExpense(expense);
    await loadExpenses();
  }
}
