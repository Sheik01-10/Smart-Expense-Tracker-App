import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() =>
      _ScannerScreenState();
}

class _ScannerScreenState
    extends State<ScannerScreen> {
  File? imageFile;
  String scannedText = "";
  String amount = "Not Found";

  Future<void> pickImage() async {
    final pickedFile =
        await ImagePicker().pickImage(
      source: ImageSource.camera,
    );

    if (pickedFile == null) return;

    imageFile = File(pickedFile.path);

    setState(() {});

    scanText();
  }

  Future<void> scanText() async {
    if (imageFile == null) return;

    final inputImage =
        InputImage.fromFile(imageFile!);

    final textRecognizer =
        TextRecognizer();

    final RecognizedText recognizedText =
        await textRecognizer
            .processImage(inputImage);

    scannedText =
        recognizedText.text;

    // Find amount
    RegExp regExp = RegExp(
      r'(\d+\.\d+|\d+)',
    );

    Match? match =
        regExp.firstMatch(
      scannedText,
    );

    if (match != null) {
      amount = match.group(0)!;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Receipt Scanner",
        ),
      ),
      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: pickImage,
              child: const Text(
                "Scan Receipt",
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            if (imageFile != null)
              Image.file(
                imageFile!,
                height: 250,
              ),

            const SizedBox(
              height: 20,
            ),

            Text(
              "Amount: ₹$amount",
              style: const TextStyle(
                fontSize: 22,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            const Text(
              "Scanned Text",
              style: TextStyle(
                fontSize: 18,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            Text(scannedText),
          ],
        ),
      ),
    );
  }
}