import 'package:classwork4/bottom%20screen/arithmetic_screen.dart';
import 'package:classwork4/bottom%20screen/armstrong_screen.dart';
import 'package:classwork4/bottom%20screen/palindrome_screen.dart';
import 'package:classwork4/bottom%20screen/simple_interest_screen.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  List<Widget> lstBottomScreen =[
    const ArithmeticScreen(),
    const ArmstrongScreen(),
    const PalindromeScreen(),
    const SimpleInterestScreen(),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dashboard Screen'),
      centerTitle: true),
      body: lstBottomScreen[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.calculate), label: "AR"),
          BottomNavigationBarItem(icon: Icon(Icons.numbers), label: "ARM"),
          BottomNavigationBarItem(icon: Icon(Icons.text_fields), label: "PALI"),
          BottomNavigationBarItem(icon: Icon(Icons.money), label: "SI"),
        ],
        backgroundColor: Colors.blueGrey,
        selectedItemColor: Colors.lightBlueAccent,
        unselectedItemColor: Colors.white,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        ),
    );
  }
}