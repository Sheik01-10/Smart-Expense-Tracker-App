import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/expense_model.dart';
import '../services/database_service.dart';

class AddExpenseScreen extends StatefulWidget {
  final Expense? expense;

  const AddExpenseScreen({
    super.key,
    this.expense,
  });

  @override
  State<AddExpenseScreen> createState() =>
      _AddExpenseScreenState();
}

class _AddExpenseScreenState
    extends State<AddExpenseScreen> {

  final amountController =
      TextEditingController();

  final noteController =
      TextEditingController();

  String category = "Food";
  String paymentMethod =
      "Cash";

  @override
  void initState() {
    super.initState();

    if (widget.expense != null) {
      amountController.text =
          widget.expense!.amount
              .toString();

      noteController.text =
          widget.expense!.note;

      category =
          widget.expense!.category;

      paymentMethod =
          widget.expense!
              .paymentMethod;
    }
  }

  Future<void> saveExpense()
      async {

    if (amountController
        .text.isEmpty) return;

    Expense expense =
        Expense(
      id: widget.expense?.id ??
          const Uuid().v4(),

      amount: double.parse(
        amountController.text,
      ),

      category: category,

      date:
          DateTime.now()
              .toString()
              .substring(
                  0, 10),

      note:
          noteController.text,

      paymentMethod:
          paymentMethod,
    );

    if (widget.expense !=
        null) {
      await DatabaseService
          .updateExpense(
              expense);
    } else {
      await DatabaseService
          .addExpense(
              expense);
    }

    Navigator.pop(
      context,
      true,
    );
  }

  InputDecoration fieldDecoration(
      String label,
      IconData icon) {

    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(
        icon,
        color: Colors.green,
      ),
      filled: true,
      fillColor:
          Colors.grey.shade100,
      border:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(
                20),
        borderSide:
            BorderSide.none,
      ),
    );
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(
      backgroundColor:
          Colors.grey.shade100,

      appBar: AppBar(
        elevation: 0,
        backgroundColor:
            Colors.green,

        title: Text(
          widget.expense == null
              ? "Add Expense"
              : "Edit Expense",
          style:
              const TextStyle(
            color: Colors.white,
            fontWeight:
                FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            // Top Header
            Container(
              width:
                  double.infinity,
              padding:
                  const EdgeInsets
                      .all(25),

              decoration:
                  const BoxDecoration(
                gradient:
                    LinearGradient(
                  colors: [
                    Colors.green,
                    Colors.teal,
                  ],
                ),

                borderRadius:
                    BorderRadius.only(
                  bottomLeft:
                      Radius.circular(
                          35),
                  bottomRight:
                      Radius.circular(
                          35),
                ),
              ),

              child: Column(
                children: [

                  const Icon(
                    Icons
                        .account_balance_wallet,
                    size: 70,
                    color:
                        Colors.white,
                  ),

                  const SizedBox(
                      height: 10),

                  Text(
                    widget.expense ==
                            null
                        ? "Track Your Spending"
                        : "Update Expense",

                    style:
                        const TextStyle(
                      color: Colors
                          .white,
                      fontSize:
                          22,
                      fontWeight:
                          FontWeight
                              .bold,
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding:
                  const EdgeInsets
                      .all(20),

              child: Column(
                children: [

                  // Amount
                  TextField(
                    controller:
                        amountController,

                    keyboardType:
                        TextInputType
                            .number,

                    decoration:
                        fieldDecoration(
                      "Amount",
                      Icons
                          .currency_rupee,
                    ),
                  ),

                  const SizedBox(
                      height: 20),

                  // Category
                  DropdownButtonFormField<
                      String>(
                    value:
                        category,

                    decoration:
                        fieldDecoration(
                      "Category",
                      Icons.category,
                    ),

                    items: [
                      "Food",
                      "Travel",
                      "Shopping",
                      "Bills"
                    ]
                        .map(
                          (e) =>
                              DropdownMenuItem(
                        value:
                            e,
                        child:
                            Text(e),
                      ),
                        )
                        .toList(),

                    onChanged:
                        (value) {
                      setState(() {
                        category =
                            value!;
                      });
                    },
                  ),

                  const SizedBox(
                      height: 20),

                  // Note
                  TextField(
                    controller:
                        noteController,

                    maxLines: 3,

                    decoration:
                        fieldDecoration(
                      "Notes",
                      Icons.note,
                    ),
                  ),

                  const SizedBox(
                      height: 20),

                  // Payment Method
                  DropdownButtonFormField<
                      String>(
                    value:
                        paymentMethod,

                    decoration:
                        fieldDecoration(
                      "Payment Method",
                      Icons.payment,
                    ),

                    items: [
                      "Cash",
                      "UPI",
                      "Card"
                    ]
                        .map(
                          (e) =>
                              DropdownMenuItem(
                        value:
                            e,
                        child:
                            Text(e),
                      ),
                        )
                        .toList(),

                    onChanged:
                        (value) {
                      setState(() {
                        paymentMethod =
                            value!;
                      });
                    },
                  ),

                  const SizedBox(
                      height: 30),

                  // Save Button
                  SizedBox(
                    width:
                        double.infinity,
                    height: 55,

                    child:
                        ElevatedButton(
                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor:
                            Colors.green,

                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(
                                  18),
                        ),
                      ),

                      onPressed:
                          saveExpense,

                      child: Text(
                        widget.expense ==
                                null
                            ? "Save Expense"
                            : "Update Expense",

                        style:
                            const TextStyle(
                          fontSize:
                              18,
                          fontWeight:
                              FontWeight
                                  .bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}