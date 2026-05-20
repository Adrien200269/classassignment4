import 'package:classwork4/models/armstrong_model.dart';
import 'package:flutter/material.dart';

class ArmstrongScreen extends StatefulWidget {
  const ArmstrongScreen({super.key});

  @override
  State<ArmstrongScreen> createState() => _ArmstrongScreenState();
}

class _ArmstrongScreenState extends State<ArmstrongScreen> {
  final numberController = TextEditingController();
  final ArmstrongModel armstrongModel = ArmstrongModel();

  String result = "";

  void checkArmstrong() {
    int num = int.parse(numberController.text);

    bool isArmstrong = armstrongModel.isArmstrong(num);

    setState(() {
      result = isArmstrong
          ? "$num is Armstrong"
          : "$num is Not Armstrong";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Armstrong Number"),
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
              onPressed: checkArmstrong,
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