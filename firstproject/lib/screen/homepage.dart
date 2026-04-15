import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  String title = "";
  int counter = 0;

  TextEditingController number1 = TextEditingController();
  TextEditingController number2 = TextEditingController();

  double total = 0;

  @override
  void initState() {
    super.initState();
    title = "Welcome to my humble domain";
    number1.text = "0";
    number2.text = "0";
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

  void handleButtonkick() {
    setState(() {
      counter += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(title),
            Text("$counter"),

            ElevatedButton(
              onPressed: handleButtonkick,
              child: const Text("Count your sin"),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: number1,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Number 1"),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: number2,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Number 2"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: handleAddition,
              child: const Text("Addition"),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: handleSubtraction,
              child: const Text("Subtraction"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: handleMultiplication,
              child: const Text("Multiplication"),
            ),

            const SizedBox(height: 20),

            Text(
              "Sin Total is $total",
              style: const TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
