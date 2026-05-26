// bottom screen/palindrome_screen.dart

import 'package:flutter/material.dart';

class PalindromeScreen extends StatefulWidget {
  const PalindromeScreen({super.key});

  @override
  State<PalindromeScreen> createState() => _PalindromeScreenState();
}

class _PalindromeScreenState extends State<PalindromeScreen> {
  final TextEditingController controller = TextEditingController();

  String result = '';

  void checkPalindrome() {
    String text = controller.text;

    String reversed = text.split('').reversed.join('');

    setState(() {
      result = (text == reversed)
          ? 'Palindrome'
          : 'Not Palindrome';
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
            decoration: const InputDecoration(
              labelText: 'Enter Text',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 16),

          ElevatedButton(
            onPressed: checkPalindrome,
            child: const Text('Check'),
          ),

          const SizedBox(height: 20),

          Text(
            result,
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