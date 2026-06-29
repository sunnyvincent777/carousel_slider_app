import 'package:flutter/material.dart';
import 'sign_up_screen.dart';
import 'main_layout.dart';
import 'models.dart'; // FIXED: Models file import ki taake AppData access ho sake

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // FIXED: Inputs ka data capture karne k liye controllers banaye hain
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    // Memory leak se bachne k liye controllers dispose karna zaroori hai
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'StyleFeed',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                letterSpacing: -1,
              ),
            ),
            const SizedBox(height: 40),
            TextField(
              controller: _usernameController, // FIXED: Controller attach kiya
              decoration: const InputDecoration(hintText: 'Email or Username'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _passwordController, // FIXED: Controller attach kiya
              obscureText: true,
              decoration: const InputDecoration(hintText: 'Password'),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                String input = _usernameController.text.trim();

                // Agar user ne field khali chori toh default naam set ho jayega
                if (input.isEmpty) {
                  input = "Sunny Vincent";
                }

                // Asli Connection: Input data ko global AppData me save kar rahe hain
                AppData.loggedInName = input;

                // Smart Handle Logic:
                // Agar email dali (sunny@gmail.com) toh @sunny banega.
                // Agar naam dala (Sunny Vincent) toh space khatam karke @sunnyvincent banega.
                if (input.contains('@')) {
                  // FIXED: split('@')[0] use kiya taake email ka pehla hissa mile
                  AppData.loggedInHandle =
                      '@${input.split('@')[0].toLowerCase()}';
                } else {
                  AppData.loggedInHandle =
                      '@${input.replaceAll(' ', '').toLowerCase()}';
                }

                // Login hone par Main Layout par le jayen
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MainLayoutScreen(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text(
                'Log In',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SignUpScreen()),
                );
              },
              child: const Text(
                'Don\'t have an account? Sign Up',
                style: TextStyle(color: Colors.white70),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
