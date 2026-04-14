import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String title = "";

  TextEditingController number1 = TextEditingController();
  TextEditingController number2 = TextEditingController();

  double total = 0;

  @override
  void initState() {
    super.initState();
    title = "Lab Activity 1";
    number1.text = "0";
    number2.text = "0";
  }

  @override
  void dispose() {
    number1.dispose();
    number2.dispose();
    super.dispose();
  }

  void handleAddition() {
    setState(() {
      total = double.parse(number1.text) + double.parse(number2.text);
    });
  }

  void handleSubtraction() {
    setState(() {
      total = double.parse(number1.text) - double.parse(number2.text);
    });
  }

  void handleMultiplication() {
    setState(() {
      total = double.parse(number1.text) * double.parse(number2.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculator"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(child: Text(title)),
          const SizedBox(height: 20),
          TextField(
            controller: number1,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Number 1",
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: number2,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Number 2",
            ),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: handleAddition,
            child: const Text("Addition"),
          ),
          ElevatedButton(
            onPressed: handleSubtraction,
            child: const Text("Subtraction"),
          ),
          ElevatedButton(
            onPressed: handleMultiplication,
            child: const Text("Multiplication"),
          ),
          const SizedBox(height: 20),
          Text("Total is $total"),
        ],
      ),
    );
  }
}
