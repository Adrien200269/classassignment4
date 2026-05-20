import 'package:classwork4/models/si_model.dart';
import 'package:flutter/material.dart';

class SiScreen extends StatefulWidget {
  const SiScreen({super.key});

  @override
  State<SiScreen> createState() => _SiScreenState();
}

class _SiScreenState extends State<SiScreen> {
  late double p;
  late double t;
  late double r;
  double result=0;
late SimpleInterestModel simpleInterestModel;

 @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Simple Interest")),
      body: Column(
        children: [
          TextField(
            onChanged: (value) {
              p = double.tryParse(value) ?? 0;
            },
          ),
          TextField(),
          TextField(),
          ElevatedButton(onPressed: () {
            simpleInterestModel =SimpleInterestModel(principle: p, time: t, rate: r);
            setState(() {
              result = simpleInterestModel.simpleinterst();
            });
          }, child: Text("Calculate")),
          Text("Result : $result"),
        ],
      ),
    );
  }
}