import 'package:flutter/material.dart';
import 'package:calculator/logic/calculator_logic.dart'; // Import the calculator logic

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // Variables to store input values and result
  double? _num1;
  double? _num2;
  String? _operation;
  String _result = "";

  // Function to handle button press
  void _onButtonPressed(String value) {
    setState(() {
      if (value == "C") {
        // Clear all inputs and result
        _num1 = null;
        _num2 = null;
        _operation = null;
        _result = "";
      } else if (value == "=" &&
          _num1 != null &&
          _num2 != null &&
          _operation != null) {
        // Perform calculation using the CalculatorLogic class
        _result = CalculatorLogic.calculate(_num1!, _num2!, _operation!);
        _num1 = null;
        _num2 = null;
        _operation = null;
      } else if (["+", "-", "×", "÷"].contains(value)) {
        // Set the operation
        _operation = value;
      } else {
        // Handle number input
        if (_operation == null) {
          _num1 = double.tryParse(((_num1?.toString() ?? "") + value));
        } else {
          _num2 = double.tryParse(((_num2?.toString() ?? "") + value));
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Simple Calculator")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Display the result
          Text(
            _result.isEmpty ? "0" : _result,
            style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          // Calculator buttons
          Expanded(
            child: GridView.count(
              crossAxisCount: 4,
              padding: const EdgeInsets.all(16),
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              children:
                  [
                    ...["7", "8", "9", "÷"],
                    ...["4", "5", "6", "×"],
                    ...["1", "2", "3", "-"],
                    ...["C", "0", "=", "+"],
                  ].map((value) {
                    return ElevatedButton(
                      onPressed: () => _onButtonPressed(value),
                      child: Text(value, style: const TextStyle(fontSize: 24)),
                    );
                  }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
