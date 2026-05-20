
import 'package:classwork4/models/palindrome_model.dart';
import 'package:flutter/material.dart';

class PalindromeScreen extends StatefulWidget {
  const PalindromeScreen({super.key});

  @override
  State<PalindromeScreen> createState() => _PalindromeScreenState();
}

class _PalindromeScreenState extends State<PalindromeScreen> {
  final numberController = TextEditingController();
  final PalindromeModel palindromeModel = PalindromeModel();

  String result = "";

  void checkPalindrome() {
    String input = numberController.text;

    bool isPalindrome = palindromeModel.isPalindrome(input);

    setState(() {
      result = isPalindrome
          ? "$input is Palindrome"
          : "$input is Not Palindrome";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Palindrome Number"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: numberController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter Number",
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: checkPalindrome,
              child: const Text("Check"),
            ),
            const SizedBox(height: 10),
            Text(
              result,
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}