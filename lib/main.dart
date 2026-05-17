import 'package:flutter/material.dart';

void main() {
  runApp(const DataEntryApp());
}

class DataEntryApp extends StatelessWidget {
  const DataEntryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Basic Data Entry',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const DataEntryScreen(),
    );
  }
}

class DataEntryScreen extends StatefulWidget {
  const DataEntryScreen({super.key});

  @override
  State<DataEntryScreen> createState() => _DataEntryScreenState();
}

class _DataEntryScreenState extends State<DataEntryScreen> {
  final TextEditingController _textController = TextEditingController();
  String _displayedData = "";

  void _submitData() {
    setState(() {
      _displayedData = _textController.text;
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Basic Data Entry'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),

            TextField(
              controller: _textController,
              decoration: const InputDecoration(
                labelText: 'Enter text data',
                border: OutlineInputBorder(),
                hintText: 'Type something here...',
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              onPressed: _submitData,
              child: const Text('Submit', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 40),

            const Text(
              'Entered Data:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[400]!),
              ),
              constraints: const BoxConstraints(minHeight: 100),
              child: Text(
                _displayedData.isEmpty
                    ? "No data entered yet."
                    : _displayedData,
                style: const TextStyle(fontSize: 18, color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
