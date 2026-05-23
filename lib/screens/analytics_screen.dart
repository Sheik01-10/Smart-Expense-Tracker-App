import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../models/expense_model.dart';
import '../services/database_service.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() =>
      _AnalyticsScreenState();
}

class _AnalyticsScreenState
    extends State<AnalyticsScreen> {
  List<Expense> expenses = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    expenses =
        await DatabaseService.getExpenses();

    setState(() {});
  }

  Map<String, double> categoryTotals() {
    Map<String, double> data = {};

    for (var expense in expenses) {
      data[expense.category] =
          (data[expense.category] ?? 0) +
              expense.amount;
    }

    return data;
  }

  @override
  Widget build(BuildContext context) {
    final categoryData =
        categoryTotals();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Expense Analytics",
        ),
      ),
      body: categoryData.isEmpty
          ? const Center(
              child: Text(
                "No Data Available",
              ),
            )
          : Padding(
              padding:
                  const EdgeInsets.all(20),
              child: Column(
                children: [
                  const SizedBox(
                    height: 20,
                  ),

                  const Text(
                    "Category Expenses",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  SizedBox(
                    height: 300,
                    child: PieChart(
                      PieChartData(
                        sections:
                            categoryData.entries
                                .map(
                                  (entry) =>
                                      PieChartSectionData(
                                    value:
                                        entry.value,
                                    title:
                                        entry.key,
                                    radius:
                                        90,
                                  ),
                                )
                                .toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}