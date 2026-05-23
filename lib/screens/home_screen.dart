import 'package:flutter/material.dart';
import '../models/expense_model.dart';
import '../services/database_service.dart';
import '../services/export_service.dart';
import 'add_expense_screen.dart';
import 'analytics_screen.dart';
import 'scanner_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {
  List<Expense> expenses = [];

  @override
  void initState() {
    super.initState();
    loadExpenses();
  }

  Future<void> loadExpenses() async {
    expenses =
        await DatabaseService.getExpenses();

    setState(() {});
  }

  // Category Icons
  IconData getCategoryIcon(
      String category) {
    switch (category) {
      case "Food":
        return Icons.fastfood;

      case "Travel":
        return Icons.directions_car;

      case "Shopping":
        return Icons.shopping_bag;

      case "Bills":
        return Icons.receipt;

      default:
        return Icons.money;
    }
  }

  @override
  Widget build(BuildContext context) {
    double totalExpense = expenses.fold(
      0,
      (sum, item) => sum + item.amount,
    );

    return Scaffold(
      backgroundColor:
          Colors.grey.shade100,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.green,
        title: const Text(
          "Smart Expense Tracker",
          style: TextStyle(
            color: Colors.white,
            fontWeight:
                FontWeight.bold,
          ),
        ),

        actions: [

          // Export Menu
          PopupMenuButton<String>(
            onSelected:
                (value) async {

              if (value ==
                  'pdf') {
                String path =
                    await ExportService
                        .exportPDF(
                            expenses);

                ScaffoldMessenger.of(
                        context)
                    .showSnackBar(
                  SnackBar(
                    content: Text(
                      "PDF Saved:\n$path",
                    ),
                  ),
                );
              }

              if (value ==
                  'excel') {
                String path =
                    await ExportService
                        .exportExcel(
                            expenses);

                ScaffoldMessenger.of(
                        context)
                    .showSnackBar(
                  SnackBar(
                    content: Text(
                      "Excel Saved:\n$path",
                    ),
                  ),
                );
              }
            },

            itemBuilder:
                (context) => [
              const PopupMenuItem(
                value: 'pdf',
                child:
                    Text('Export PDF'),
              ),
              const PopupMenuItem(
                value: 'excel',
                child: Text(
                    'Export Excel'),
              ),
            ],
          ),

          // Chart Button
          IconButton(
            icon: const Icon(
              Icons.bar_chart,
              color: Colors.white,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const AnalyticsScreen(),
                ),
              );
            },
          ),

          // Scanner Button
          IconButton(
            icon: const Icon(
              Icons.document_scanner,
              color: Colors.white,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const ScannerScreen(),
                ),
              );
            },
          ),
        ],
      ),

      // Add Expense Button
      floatingActionButton:
          FloatingActionButton(
        backgroundColor:
            Colors.green,
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
        onPressed: () async {

          final result =
              await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const AddExpenseScreen(),
            ),
          );

          if (result == true) {
            loadExpenses();
          }
        },
      ),

      body: Column(
        children: [

          // Dashboard Card
          Container(
            margin:
                const EdgeInsets.all(
                    15),
            padding:
                const EdgeInsets.all(
                    20),
            width: double.infinity,

            decoration:
                BoxDecoration(
              gradient:
                  const LinearGradient(
                colors: [
                  Colors.green,
                  Colors.teal,
                ],
              ),

              borderRadius:
                  BorderRadius.circular(
                      25),

              boxShadow: [
                BoxShadow(
                  color: Colors
                      .grey.shade300,
                  blurRadius: 10,
                  offset:
                      const Offset(
                          0, 5),
                )
              ],
            ),

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
              children: [

                const Text(
                  "💰 Total Expense",
                  style: TextStyle(
                    color:
                        Colors.white70,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(
                    height: 10),

                Text(
                  "₹${totalExpense.toStringAsFixed(2)}",
                  style:  
                      const TextStyle(
                    color:
                        Colors.white,
                    fontSize: 34,
                    fontWeight:
                        FontWeight
                            .bold,
                  ),
                ),

                const SizedBox(
                    height: 10),

                Text(
                  "${expenses.length} Transactions",
                  style:
                      const TextStyle(
                    color:
                        Colors.white,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),

          // Expense List
          Expanded(
            child:
                expenses.isEmpty
                    ? const Center(
                        child: Text(
                          "No Expenses Added",
                          style:
                              TextStyle(
                            fontSize:
                                18,
                          ),
                        ),
                      )

                    : ListView.builder(
                        itemCount:
                            expenses
                                .length,

                        itemBuilder:
                            (context,
                                index) {

                          final expense =
                              expenses[
                                  index];

                          return Container(
                            margin:
                                const EdgeInsets
                                    .symmetric(
                              horizontal:
                                  15,
                              vertical:
                                  8,
                            ),

                            decoration:
                                BoxDecoration(
                              color:
                                  Colors
                                      .white,

                              borderRadius:
                                  BorderRadius.circular(
                                      20),

                              boxShadow: [
                                BoxShadow(
                                  color: Colors
                                      .grey
                                      .shade200,
                                  blurRadius:
                                      8,
                                ),
                              ],
                            ),

                            child:
                                ListTile(
                              contentPadding:
                                  const EdgeInsets
                                      .all(
                                          12),

                              leading:
                                  CircleAvatar(
                                radius:
                                    28,
                                backgroundColor:
                                    Colors
                                        .green
                                        .shade100,

                                child:
                                    Icon(
                                  getCategoryIcon(
                                    expense
                                        .category,
                                  ),
                                  color:
                                      Colors.green,
                                ),
                              ),

                              title:
                                  Text(
                                expense
                                    .category,
                                style:
                                    const TextStyle(
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),

                              subtitle:
                                  Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                      expense.note),

                                  Text(
                                    expense
                                        .date,
                                    style:
                                        TextStyle(
                                      color:
                                          Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),

                             trailing: SizedBox(
  width: 110,

  child: Column(
    mainAxisAlignment:
        MainAxisAlignment.center,

    children: [

      Text(
        "₹${expense.amount}",
        style:
            const TextStyle(
          fontWeight:
              FontWeight.bold,
          fontSize: 16,
        ),
      ),

      Row(
        mainAxisSize:
            MainAxisSize.min,

        children: [

          // EDIT BUTTON
          IconButton(
            icon:
                const Icon(
              Icons.edit,
              color:
                  Colors.blue,
            ),

            onPressed:
                () async {

              final result =
                  await Navigator.push(
                context,

                MaterialPageRoute(
                  builder: (_) =>
                      AddExpenseScreen(
                    expense:
                        expense,
                  ),
                ),
              );

              if (result ==
                  true) {
                loadExpenses();
              }
            },
          ),

          // DELETE BUTTON
          IconButton(
            icon:
                const Icon(
              Icons.delete,
              color:
                  Colors.red,
            ),

            onPressed:
                () async {

              await DatabaseService
                  .deleteExpense(
                expense.id,
              );

              loadExpenses();
            },
          ),
        ],
      )
    ],
  ),
),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}