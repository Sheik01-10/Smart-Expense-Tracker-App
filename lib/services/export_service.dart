import 'dart:io';
import 'package:excel/excel.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import '../models/expense_model.dart';

class ExportService {

  // PDF Export
  static Future<String> exportPDF(
      List<Expense> expenses) async {

    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (context) => pw.Column(
          children: [
            pw.Text(
              'Expense Report',
              style: pw.TextStyle(
                fontSize: 24,
                fontWeight:
                    pw.FontWeight.bold,
              ),
            ),

            pw.SizedBox(height: 20),

            pw.Table.fromTextArray(
              headers: [
                'Category',
                'Amount',
                'Date',
                'Note'
              ],
              data: expenses
                  .map(
                    (e) => [
                      e.category,
                      e.amount.toString(),
                      e.date,
                      e.note
                    ],
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );

    final directory =
        await getApplicationDocumentsDirectory();

    final file = File(
      '${directory.path}/expense_report.pdf',
    );

    await file.writeAsBytes(
      await pdf.save(),
    );

    return file.path;
  }

  // Excel Export
  static Future<String> exportExcel(
      List<Expense> expenses) async {

    var excel = Excel.createExcel();

    Sheet sheet =
        excel['Expenses'];

    sheet.appendRow([
      TextCellValue("Category"),
      TextCellValue("Amount"),
      TextCellValue("Date"),
      TextCellValue("Note"),
    ]);

    for (var e in expenses) {
      sheet.appendRow([
        TextCellValue(e.category),
        TextCellValue(
            e.amount.toString()),
        TextCellValue(e.date),
        TextCellValue(e.note),
      ]);
    }

    final directory =
        await getApplicationDocumentsDirectory();

    final file = File(
      '${directory.path}/expense_report.xlsx',
    );

    await file.writeAsBytes(
      excel.encode()!,
    );

    return file.path;
  }
}