// bottom screen/armstrong_screen.dart

import 'package:flutter/material.dart';

class ArmstrongScreen extends StatefulWidget {
  const ArmstrongScreen({super.key});

  @override
  State<ArmstrongScreen> createState() => _ArmstrongScreenState();
}

class _ArmstrongScreenState extends State<ArmstrongScreen> {
  final TextEditingController controller = TextEditingController();

  String result = '';

  void checkArmstrong() {
    int number = int.parse(controller.text);
    int original = number;

    int sum = 0;

    while (number > 0) {
      int digit = number % 10;
      sum += digit * digit * digit;
      number ~/= 10;
    }

    setState(() {
      result = (sum == original)
          ? '$original is an Armstrong Number'
          : '$original is not an Armstrong Number';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),

      child: Column(
        children: [
          TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Enter Number',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 16),

          ElevatedButton(
            onPressed: checkArmstrong,
            child: const Text('Check'),
          ),

          const SizedBox(height: 20),

          Text(
            result,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}