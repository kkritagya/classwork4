import 'package:flutter/material.dart';

class SimpleInterestScreen extends StatefulWidget {
  const SimpleInterestScreen({super.key});

  @override
  State<SimpleInterestScreen> createState() =>
      _SimpleInterestScreenState();
}

class _SimpleInterestScreenState
    extends State<SimpleInterestScreen> {
  final TextEditingController principalController =
      TextEditingController();

  final TextEditingController rateController =
      TextEditingController();

  final TextEditingController timeController =
      TextEditingController();

  double interest = 0;

  void calculateInterest() {
    double p = double.parse(principalController.text);
    double r = double.parse(rateController.text);
    double t = double.parse(timeController.text);

    setState(() {
      interest = (p * r * t) / 100;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),

      child: Column(
        children: [
          TextField(
            controller: principalController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Principal',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 16),

          TextField(
            controller: rateController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Rate',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 16),

          TextField(
            controller: timeController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Time',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 16),

          ElevatedButton(
            onPressed: calculateInterest,
            child: const Text('Calculate'),
          ),

          const SizedBox(height: 20),

          Text(
            'Interest: $interest',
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