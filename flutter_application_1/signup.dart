import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
// import 'login.dart'; // This import caused the "Import type not supported" error.
// It's commented out because the 'login.dart' file itself
// is either missing, empty, or not a valid Dart library.

/// Placeholder for LoginPage.
/// This class is added here so that SignupPage can compile and run,
/// as the original 'login.dart' file could not be imported.
/// You should ensure your actual 'login.dart' file is correctly
/// structured and contains the real LoginPage widget.
class LoginPage extends StatelessWidget {
  // FIX: Added a const constructor to LoginPage.
  // LoginPage has no mutable state, so it can be a const widget.
  // This helps with performance and avoids the "Const class cannot become non-const" error
  // if the class was previously implicitly or explicitly const.
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: const Center(
        child: Text("Welcome to the Login Page (Placeholder)"),
      ),
    );
  }
}

class SignupPage extends StatelessWidget {
  // SignupPage cannot have a const constructor because it holds instances
  // of TextEditingController, which are mutable and cannot be const.
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();

  Future<void> signupUser(BuildContext context) async {
    // You might want to add error handling and show a success message or
    // navigate based on the response status.
    final response = await http.post(
      Uri.parse("https://fake-data-detection.onrender.com/signup"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": name.text,
        "email": email.text,
        "password": password.text,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      // Assuming successful signup, navigate to LoginPage
      // FIX: Changed LoginPage() to const LoginPage() because LoginPage now has a const constructor.
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
    } else {
      // Handle signup failure, e.g., show a SnackBar
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Signup failed: ${response.body}")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Signup")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: "Name"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: email,
              decoration: const InputDecoration(labelText: "Email"),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 10),
            TextField(
              controller: password,
              decoration: const InputDecoration(labelText: "Password"),
              obscureText: true, // Hide password
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => signupUser(context),
              child: const Text("Sign Up"),
            ),
          ],
        ),
      ),
    );
  }
}

// FIX: Added the missing main function, which is the entry point for a Dart application.
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Signup App',
      theme: ThemeData(primarySwatch: Colors.blue),
      // SignupPage is correctly instantiated without 'const' here, as it cannot be const.
      home: SignupPage(), // Set SignupPage as the initial page
    );
  }
}
