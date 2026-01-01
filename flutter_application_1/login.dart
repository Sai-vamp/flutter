import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
// The following imports caused "Import type not supported".
// This usually means the files do not exist at the specified path,
// or their content is not a valid Dart library.
// Please ensure 'signup.dart' and 'form.dart' exist in the same directory
// as this file, or provide the correct relative path.
// Once confirmed, uncomment these lines and remove the placeholder classes below.
// import './signup.dart';
// import './form.dart';

// Placeholder classes to allow the rest of LoginPage to compile.
// Remove these once you uncomment the actual imports from 'signup.dart' and 'form.dart'.
class SignupPage extends StatelessWidget {
  const SignupPage({super.key}); // Added key
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Signup (Placeholder)")),
      body: const Center(child: Text("This is a placeholder Signup Page.")),
    );
  }
}

class FormPage extends StatelessWidget {
  const FormPage({super.key}); // Added key
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Form (Placeholder)")),
      body: const Center(child: Text("This is a placeholder Form Page.")),
    );
  }
}

// LoginPage needs to be a StatefulWidget to properly manage TextEditingControllers
// and their lifecycle (initialization and disposal).
class LoginPage extends StatefulWidget {
  const LoginPage({super.key}); // Added key
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // TextEditingControllers should be declared here within the State class
  // to be managed by the widget's lifecycle.
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Controllers are initialized when the state is created.
    // No explicit initialization needed beyond their constructor for this case.
  }

  @override
  void dispose() {
    // Dispose the controllers when the widget is removed from the widget tree
    // to prevent memory leaks.
    email.dispose();
    password.dispose();
    super.dispose();
  }

  Future<void> loginUser(BuildContext context) async {
    try {
      var res = await http.post(
        Uri.parse("https://fake-data-detection.onrender.com/login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email.text, "password": password.text}),
      );

      if (res.statusCode == 200) {
        // Assuming FormPage is correctly defined and imported from 'form.dart'
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const FormPage()), // Added const
        );
      } else {
        // Handle login failure, e.g., show a snackbar
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Login failed: ${res.statusCode} - ${res.body}"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      // Handle network errors or other exceptions
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("An error occurred: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: email,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16.0),
            TextField(
              controller: password,
              decoration: const InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
              obscureText: true, // Hide password input
            ),
            const SizedBox(height: 24.0),
            SizedBox(
              width: double.infinity, // Make button fill width
              child: ElevatedButton(
                onPressed: () => loginUser(context),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12.0),
                ),
                child: const Text("Login", style: TextStyle(fontSize: 18)),
              ),
            ),
            const SizedBox(height: 16.0),
            TextButton(
              onPressed: () => Navigator.push(
                context,
                // Assuming SignupPage is correctly defined and imported from 'signup.dart'
                MaterialPageRoute(
                  builder: (_) => const SignupPage(),
                ), // Added const
              ),
              child: const Text(
                "New User? Signup",
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// The error "Method not found: 'main'" indicates that the main entry point
// for the Flutter application is missing. A Flutter app needs a `main` function
// that calls `runApp` with its root widget.

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fake Data Detection App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const LoginPage(), // Set LoginPage as the initial screen
    );
  }
}
