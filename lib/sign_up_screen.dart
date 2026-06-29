import 'package:flutter/material.dart';
import 'main_layout.dart';
import 'models.dart'; // FIXED: AppData access karne k liye models import kiya

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  // FIXED: Sign Up ka data capture karne k liye controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    // Memory clean-up
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () =>
              Navigator.pop(context), // Wapas login par jaane k liye
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Join StyleFeed',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                letterSpacing: -1,
              ),
            ),
            const SizedBox(height: 40),
            TextField(
              controller: _nameController, // Name Input
              decoration: const InputDecoration(hintText: 'Full Name'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _emailController, // Email Input
              decoration: const InputDecoration(hintText: 'Email Address'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _passwordController, // Password Input
              obscureText: true,
              decoration: const InputDecoration(hintText: 'Password'),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                String fullName = _nameController.text.trim();
                String email = _emailController.text.trim();

                if (fullName.isEmpty) {
                  fullName = "New User";
                }

                // Asli Connection: Sign up wale user ka naam save ho rha hai
                AppData.loggedInName = fullName;

                // Smart Handle Logic: Email se handle banana
                if (email.isNotEmpty && email.contains('@')) {
                  AppData.loggedInHandle =
                      '@${email.split('@')[0].toLowerCase()}';
                } else {
                  AppData.loggedInHandle =
                      '@${fullName.replaceAll(' ', '').toLowerCase()}';
                }

                // Sign up hone ke baad direct Main Layout (Home) par le jayen
                // aur purani screen history clear kar dein taake back karne par signup dubara na khule
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MainLayoutScreen(),
                  ),
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text(
                'Sign Up',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
