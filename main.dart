import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Set this to false
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Tender Calculator'),
        ),
        body: NumberAdder(),
      ),
    );
  }
}

class NumberAdder extends StatefulWidget {
  @override
  _NumberAdderState createState() => _NumberAdderState();
}

class _NumberAdderState extends State<NumberAdder> {
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();
  String _result = '0';

  void _addNumbers() {
    setState(() {
      double num1 = double.tryParse(_controller1.text) ?? 0.0;
      double num2 = double.tryParse(_controller2.text) ?? 0.0;
      _result = (num1 * num2 / 100 + num1)
          .toStringAsFixed(2); // Format to 2 decimal places
    });
  }

  void _subNumbers() {
    setState(() {
      double num1 = double.tryParse(_controller1.text) ?? 0.0;
      double num2 = double.tryParse(_controller2.text) ?? 0.0;
      _result = (num1 * num2 / 100 - num1)
          .toStringAsFixed(2); // Format to 2 decimal places
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _controller1,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Enter Amount'),
        ),
        TextField(
          controller: _controller2,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Enter Percentage'),
        ),
        ElevatedButton(
          onPressed: _addNumbers,
          child: const Text('Add'),
        ),
        ElevatedButton(
          onPressed: _subNumbers,
          child: const Text('Sub'),
        ),
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            _controller1.clear();
            _controller2.clear();
          },
        ),
        Text('Result: $_result', style: const TextStyle(fontSize: 24)),
      ],
    );
  }
}
