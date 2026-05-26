import 'package:flutter/material.dart';

class ArithmeticScreen extends StatefulWidget {
  const ArithmeticScreen({super.key});

  @override
  State<ArithmeticScreen> createState() => _ArithmeticScreenState();
}

class _ArithmeticScreenState extends State<ArithmeticScreen> {
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();

  int result = 0;

  void add() {
    int a = int.parse(firstController.text);
    int b = int.parse(secondController.text);

    setState(() {
      result = a + b;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),

      child: Column(
        children: [
          TextField(
            controller: firstController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'First Number',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 16),

          TextField(
            controller: secondController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Second Number',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 16),

          ElevatedButton(
            onPressed: add,
            child: const Text('Add'),
          ),

          const SizedBox(height: 20),

          Text(
            'Result: $result',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}