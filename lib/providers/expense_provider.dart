import 'package:flutter/material.dart';
import '../models/expense.dart';

class ExpenseProvider extends ChangeNotifier {
  final List<Expense> _expenses = [];

  List<Expense> get expenses => List.unmodifiable(_expenses);

  void addExpense(Expense expense) {
    _expenses.insert(0, expense);
    notifyListeners();
  }

  double get totalGeneral {
    double total = 0;
    for (final expense in _expenses) {
      total += expense.monto;
    }
    return total;
  }

  double totalPorCategoria(String categoria) {
    double total = 0;
    for (final expense in _expenses) {
      if (expense.categoria == categoria) {
        total += expense.monto;
      }
    }
    return total;
  }
}