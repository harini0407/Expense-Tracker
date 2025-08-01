import 'package:flutter/foundation.dart';
import '../models/expense.dart';

class ExpensesProvider with ChangeNotifier {
  final List<Expense> _expenses = [];

  List<Expense> get expenses {
    return [..._expenses];
  }

  void addExpense(String title, double amount, DateTime date, String category) {
    final newExpense = Expense(
      id: DateTime.now().toString(),
      title: title,
      amount: amount,
      date: date,
      category: category, // Add this required parameter
    );
    _expenses.add(newExpense);
    notifyListeners();
  }

  void removeExpense(String id) {
    _expenses.removeWhere((expense) => expense.id == id);
    notifyListeners();
  }

  double get totalAmount {
    return _expenses.fold(0.0, (sum, expense) => sum + expense.amount);
  }

  // Additional helpful methods for categories
  List<String> get categories {
    return _expenses.map((expense) => expense.category).toSet().toList();
  }

  double getCategoryTotal(String category) {
    return _expenses
        .where((expense) => expense.category == category)
        .fold(0.0, (sum, expense) => sum + expense.amount);
  }
}
