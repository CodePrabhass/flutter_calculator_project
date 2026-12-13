
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "calculator",
      home: Calculator(),
    );
  }
}

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String display = "0";
  double firstNumber = 0;
  String operator = "";
  bool newNumber = true;

  void buttonPressed(String value) {
    setState(() {
      if (value == "C") {
        display = "0";
        firstNumber = 0;
        operator = "";
        newNumber = true;
      }
      else if (value == "DEL") {
        if (display.length > 1) {
          display = display.substring(0, display.length - 1);
        } else {
          display = "0";
        }
      }
      else if (value == "+" || value == "-" ||
          value == "*" || value == "/") {
        firstNumber = double.tryParse(display) ?? 0;
        operator = value;
        newNumber = true;
      }
      else if (value == "=") {
        double secondNumber = double.tryParse(display) ?? 0;
        double result = 0;

        if (operator == "+") {
          result = firstNumber + secondNumber;
        } else if (operator == "-") {
          result = firstNumber - secondNumber;
        } else if (operator == "*") {
          result = firstNumber * secondNumber;
        } else if (operator == "/") {
          if (secondNumber == 0) {
            display = "Error";
            operator = "";
            newNumber = false;
            return;
          }
          result = firstNumber / secondNumber;
        }

        display = result.toString();
        if (display.endsWith(".0")) {
          display = display.substring(0, display.length - 2);
        }

        operator = "";
        newNumber = true;
      }
      else if (value == ".") {
        if (newNumber) {
          display = "0.";
          newNumber = false;
        } else if (!display.contains(".")) {
          display += ".";
        }
      }
      else {
        if (newNumber || display == "0" || display == "Error") {
          display = value;
          newNumber = false;
        } else {
          display += value;
        }
      }
    });
  }

  Widget buildButton(String text,
      {Color color = const Color(0xFF333333),
        Color textColor = Colors.white}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ElevatedButton(
          onPressed: () => buttonPressed(text),
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: textColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            padding: const EdgeInsets.symmetric(vertical: 22),
          ),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Calculator"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(25),
              child: Text(
                display,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          Expanded(
            flex: 4,
            child: Column(
              children: [
                Row(
                  children: [
                    buildButton("C", color: Colors.red),
                    buildButton("DEL", color: Colors.grey),
                    buildButton("/", color: Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    buildButton("7"),
                    buildButton("8"),
                    buildButton("9"),
                    buildButton("*", color: Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    buildButton("4"),
                    buildButton("5"),
                    buildButton("6"),
                    buildButton("-", color: Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    buildButton("1"),
                    buildButton("2"),
                    buildButton("3"),
                    buildButton("+", color: Colors.orange),
                  ],
                ),
             Row(
                  children: [
                    buildButton("0"),
                    buildButton("."),
                    buildButton("=", color: Colors.green),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
