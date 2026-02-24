import 'dart:ffi';

import 'package:flutter/material.dart';

void main() => runApp(
    const MaterialApp(
        home: CalculatorApp(),
      debugShowCheckedModeBanner: false,
    )
);

class CalculatorApp extends StatefulWidget {
  const CalculatorApp({super.key});

  @override
  State<CalculatorApp> createState() => _CalculatorAppState();
}

class _CalculatorAppState extends State<CalculatorApp> {
  String _display = '0'; // What the user sees
  double? _firstNumber;
  double? _secondNumber;
  String? _operator;
  bool _shouldClear = false;


  // A list of all our button labels
  final List<dynamic> _buttons = [
    'C', 'DEL', '%', '/',
    '7', '8', '9', 'x',
    '4', '5', '6', '-',
    '1', '2', '3', '+',
    '0', '.', 'Ans', '=',
  ];

  void _onPressed(String btnText) {
    setState(() {
      if (btnText == 'C') {
        _display = '0';
        _firstNumber = null;
        _secondNumber = null;
        _operator = null;
      } else if (btnText == 'DEL') {
        _display = _display.length > 1 ? _display.substring(0, _display.length - 1) : '0';
      } else if (["+","-","x","/","%"].contains((btnText))) {
        _firstNumber = double.tryParse(_display);
        _operator = btnText;
        _shouldClear = true;
      } else if (btnText == '=') {
        if(_firstNumber != null && _operator != null){
          double secondNumber = double.parse(_display);
          double? result;
          _secondNumber = secondNumber;

          if(_operator == "+") result = _firstNumber! + secondNumber;
          if(_operator == "-") result = _firstNumber! - secondNumber;
          if(_operator == "x") result = _firstNumber! * secondNumber;
          if(_operator == "/") result = _firstNumber! / secondNumber;
          if(_operator == "%") result = _firstNumber! % secondNumber;

          _display = result.toString();
        }else{
          btnText = "0";
        }
      } else {
        if(_display == "0" || _shouldClear){
          _display = btnText;
          _shouldClear = false;
        }else{
          _display += btnText;
        }
      }
    });
  }
  
  // format string to number
  String _formatDisplay(String value) {
    // If it's not a number just return it
    double? numValue = double.tryParse(value);
    if (numValue == null) return value;

    // Check if it is a whole number
    if (numValue == numValue.toInt().toDouble()) {
      return numValue.toInt().toString(); // Returns "5"
    } else {
      return numValue.toString(); // Returns "5.5"
    }
  }

  // format number
  dynamic _formatDisplayNum(double? value) {
    if(value == null) return value;
    // If the number is exactly equal to its integer version
    if (value == value.toInt().toDouble()) {
      return value.toInt(); // 5
    } else {
      return value.toString(); // 5.5
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // 1. The Display
          Expanded(
            child: Container(
              width: double.infinity, // Ensure it takes the full width
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // The Operator Text
                  Text(
                    "${_formatDisplayNum(_firstNumber) ?? ''} ${_operator ?? ''} ${_formatDisplayNum(_secondNumber) ?? ''}", // Show nothing if operator is null
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.orange[400],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  // The Main Display Text
                  Text(
                    _formatDisplay(_display),
                    maxLines: 1,
                    style: const TextStyle(
                      fontSize: 60,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // 2. The Buttons
          Expanded(
            flex: 2, // Takes up twice as much space as the display
            child: GridView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: _buttons.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4, // 4 buttons per row
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemBuilder: (context, index) {
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[850],
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () => _onPressed(_buttons[index]),
                  child: Text(
                    _buttons[index],
                    style: const TextStyle(fontSize: 20, color: Colors.white),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}