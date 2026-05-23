import 'package:hive_flutter/hive_flutter.dart';
import '../models/expense_model.dart';

class DatabaseService {
  static const String boxName =
      "expensesBox";

  static Future<Box> openBox() async {
    return await Hive.openBox(
        boxName);
  }

  // Add Expense
  static Future<void> addExpense(
      Expense expense) async {
    final box = await openBox();

    await box.put(
      expense.id,
      expense.toMap(),
    );
  }

  // Get Expenses
  static Future<List<Expense>>
      getExpenses() async {

    final box = await openBox();

    return box.values.map((e) {
      return Expense.fromMap(
        Map<String, dynamic>.from(e),
      );
    }).toList();
  }

  // Delete
  static Future<void> deleteExpense(
      String id) async {

    final box = await openBox();

    await box.delete(id);
  }

  // Update Expense
  static Future<void> updateExpense(
      Expense expense) async {

    final box = await openBox();

    await box.put(
      expense.id,
      expense.toMap(),
    );
  }
}