import 'package:flutter/material.dart';

class KalkulatorPage extends StatefulWidget {
  const KalkulatorPage({super.key});

  @override
  State<KalkulatorPage> createState() => _KalkulatorPageState();
}

class _KalkulatorPageState extends State<KalkulatorPage> {
  final TextEditingController angka1Controller = TextEditingController();
  final TextEditingController angka2Controller = TextEditingController();
  final TextEditingController angka3Controller = TextEditingController();

  double hasil = 0;

  void hitung(String operasi) {
    double a = double.tryParse(angka1Controller.text) ?? 0;
    double b = double.tryParse(angka2Controller.text) ?? 0;
    double c = double.tryParse(angka3Controller.text) ?? 0;

    setState(() {
      if (operasi == '+') {
        hasil = a + b + c;
      } else if (operasi == '-') {
        hasil = a - b - c;
      } else if (operasi == '*') {
        hasil = a * b * c;
      } else if (operasi == '/') {
        if (b != 0 && c != 0) {
          hasil = a / b / c;
        } else {
          hasil = 0;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Tidak bisa dibagi 0')),
          );
        }
      }
    });
  }

  void reset() {
    setState(() {
      angka1Controller.clear();
      angka2Controller.clear();
      angka3Controller.clear();
      hasil = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Kalkulator Sederhana"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: angka1Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Angka 1",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: angka2Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Angka 2",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: angka3Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Angka 3",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: () => hitung('+'), child: const Text('+')),
                ElevatedButton(onPressed: () => hitung('-'), child: const Text('-')),
                ElevatedButton(onPressed: () => hitung('*'), child: const Text('×')),
                ElevatedButton(onPressed: () => hitung('/'), child: const Text('÷')),
              ],
            ),

            const SizedBox(height: 20),

            Text(
              "Hasil: $hasil",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            ElevatedButton(onPressed: reset, child: const Text("Reset")),
          ],
        ),
      ),
    );
  }
}