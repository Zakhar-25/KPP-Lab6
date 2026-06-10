import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() =>
      _CalculatorScreenState();
}

class _CalculatorScreenState
    extends State<CalculatorScreen> {
  final _firstController = TextEditingController();
  final _secondController = TextEditingController();

  double result = 0;

  double get first =>
      double.tryParse(_firstController.text) ?? 0;

  double get second =>
      double.tryParse(_secondController.text) ?? 0;

  void add() {
    setState(() {
      result = first + second;
    });
  }

  void subtract() {
    setState(() {
      result = first - second;
    });
  }

  void multiply() {
    setState(() {
      result = first * second;
    });
  }

  void divide() {
    setState(() {
      if (second != 0) {
        result = first / second;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Калькулятор'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _firstController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Число 1',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: _secondController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Число 2',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            Wrap(
              spacing: 10,
              children: [
                ElevatedButton(
                  onPressed: add,
                  child: const Text('+'),
                ),
                ElevatedButton(
                  onPressed: subtract,
                  child: const Text('-'),
                ),
                ElevatedButton(
                  onPressed: multiply,
                  child: const Text('*'),
                ),
                ElevatedButton(
                  onPressed: divide,
                  child: const Text('/'),
                ),
              ],
            ),

            const SizedBox(height: 30),

            Text(
              'Результат: $result',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }
}