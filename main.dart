import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String angka1 = "";
  String angka2 = "";
  String operasi = "";
  String output = "";
  String error = "";

  // Fungsi operasi
  double tambah(double a, double b) => a + b;
  double kurang(double a, double b) => a - b;
  double kali(double a, double b) => a * b;
  double bagi(double a, double b) => a / b;

  void onButtonClick(String value) {
    setState(() {
      error = "";

      if (value == "C") {
        angka1 = "";
        angka2 = "";
        operasi = "";
        output = "";
      } else if (value == "=") {
        hitung();
      } else if ("+-×÷".contains(value)) {
        if (angka1.isEmpty) {
          error = "Masukkan angka pertama";
        } else {
          operasi = value;
        }
      } else {
        // input angka
        if (operasi.isEmpty) {
          angka1 += value;
        } else {
          angka2 += value;
        }
      }
    });
  }

  void hitung() {
    if (angka1.isEmpty || angka2.isEmpty) {
      setState(() {
        error = "Input tidak boleh kosong";
      });
      return;
    }

    double? a = double.tryParse(angka1);
    double? b = double.tryParse(angka2);

    if (a == null || b == null) {
      setState(() {
        error = "Input harus berupa angka";
      });
      return;
    }

    if (operasi == "÷" && b == 0) {
      setState(() {
        error = "Tidak dapat membagi dengan nol";
      });
      return;
    }

    double result;

    switch (operasi) {
      case "+":
        result = tambah(a, b);
        break;
      case "-":
        result = kurang(a, b);
        break;
      case "×":
        result = kali(a, b);
        break;
      case "÷":
        result = bagi(a, b);
        break;
      default:
        result = 0;
    }

    setState(() {
      output = result % 1 == 0
          ? result.toInt().toString()
          : result.toStringAsFixed(2);
    });
  }

  Color getButtonColor(String text) {
    if (text == "C") return Colors.red;
    if (text == "=") return Colors.green;
    if ("÷×-+".contains(text)) return Colors.orange;
    return Colors.grey.shade800;
  }

  Widget buildButton(String text) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.all(20),
            backgroundColor: getButtonColor(text),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          onPressed: () => onButtonClick(text),
          child: Text(
            text,
            style: const TextStyle(fontSize: 22),
          ),
        ),
      ),
    );
  }

  Widget buildRow(List<String> buttons) {
    return Row(
      children: buttons.map((e) => buildButton(e)).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Kalkulator Sederhana"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // DISPLAY ANGKA
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(20),
              child: Text(
                "$angka1 $operasi $angka2",
                style: const TextStyle(fontSize: 28, color: Colors.grey),
              ),
            ),
          ),

          // HASIL / ERROR
          Container(
            alignment: Alignment.bottomRight,
            padding: const EdgeInsets.all(20),
            child: Text(
              error.isNotEmpty ? error : output,
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: error.isNotEmpty ? Colors.red : Colors.green,
              ),
            ),
          ),

          const Divider(),

          // BUTTONS
          buildRow(["7", "8", "9", "÷"]),
          buildRow(["4", "5", "6", "×"]),
          buildRow(["1", "2", "3", "-"]),
          buildRow(["0", "C", "=", "+"]),
        ],
      ),
    );
  }
}
