import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const EMICalculatorApp());
}

class EMICalculatorApp extends StatelessWidget {
  const EMICalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EMI Calculator',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const EMICalculatorHome(),
    );
  }
}

class EMICalculatorHome extends StatefulWidget {
  const EMICalculatorHome({super.key});

  @override
  State<EMICalculatorHome> createState() => _EMICalculatorHomeState();
}

class _EMICalculatorHomeState extends State<EMICalculatorHome> {
  final TextEditingController _principalController = TextEditingController();
  final TextEditingController _rateController = TextEditingController();
  final TextEditingController _tenureController = TextEditingController();
  double _emi = 0;

  void _calculateEMI() {
    double principal = double.tryParse(_principalController.text) ?? 0;
    double rate = double.tryParse(_rateController.text) ?? 0;
    double tenure = double.tryParse(_tenureController.text) ?? 0;

    double monthlyRate = rate / 12 / 100;
    double emi = 0;
    if (monthlyRate != 0 && tenure != 0) {
      emi = (principal * monthlyRate * pow(1 + monthlyRate, tenure)) /
          (pow(1 + monthlyRate, tenure) - 1);
    }
    setState(() {
      _emi = emi;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('EMI Calculator')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _principalController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Principal Amount',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _rateController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Annual Interest Rate (%)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _tenureController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Tenure (Months)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _calculateEMI,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('Calculate EMI', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 24),
            Text(
              'EMI: ₹${_emi.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}