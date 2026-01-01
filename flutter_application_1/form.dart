import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class FormPage extends StatefulWidget {
  @override
  _FormPageState createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final name = TextEditingController();
  DateTime startTime = DateTime.now();

  submitForm() async {
    int totalTime = DateTime.now().difference(startTime).inSeconds;

    await http.post(
      Uri.parse("https://fake-data-detection.onrender.com/submit"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"name": name.text, "time": totalTime}),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Online Form")),
      body: Column(
        children: [
          TextField(
            controller: name,
            decoration: InputDecoration(labelText: "Enter Data"),
          ),
          ElevatedButton(onPressed: submitForm, child: Text("Submit")),
        ],
      ),
    );
  }
}
