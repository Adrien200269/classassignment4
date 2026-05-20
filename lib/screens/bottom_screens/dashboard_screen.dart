import 'package:classwork4/screens/bottom_screens/arithmetic_screen.dart';
import 'package:classwork4/screens/bottom_screens/armstrong_screen.dart';
import 'package:classwork4/screens/bottom_screens/palindrome_screen.dart';
import 'package:classwork4/screens/bottom_screens/si_screen.dart';
import 'package:flutter/material.dart';


class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
int _selectedIndex=0;

List<Widget> lstBottomScreen=[
  const ArithmeticScreen(),
  const ArmstrongScreen(),
  const PalindromeScreen(),
  const SiScreen(),

];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        centerTitle: true,
      ),
      body: lstBottomScreen[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(type: BottomNavigationBarType.fixed,items: const[
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Arithmetic'),
        BottomNavigationBarItem(icon: Icon(Icons.person),label:'Armstrong'),
        BottomNavigationBarItem(icon: Icon(Icons.person),label:'Palindrome'),
         BottomNavigationBarItem(icon: Icon(Icons.person),label:'SI')
      ],
      backgroundColor: Colors.red,
      unselectedItemColor: Colors.black,
      selectedItemColor: Colors.white,
      currentIndex: _selectedIndex,
      onTap: (index){
        setState(() {
          _selectedIndex= index;
        });
      },),
     
      
    );
  }
}