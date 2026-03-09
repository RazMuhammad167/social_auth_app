import 'package:flutter/material.dart';
import 'google_auth_service.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final GoogleAuthService authService = GoogleAuthService();

    return Scaffold(
      appBar: AppBar(title: const Text("Google Sign-In")),
      body: Center(
        child: ElevatedButton.icon(
          icon: Image.asset(
            'assets/google_logo.png', // Add this image to assets
            height: 24,
            width: 24,
          ),
          label: const Text("Sign in with Google"),
          onPressed: () async {
            final user = await authService.signInWithGoogle();
            if (user == null) {
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Sign-In Failed")));
            }
          },
        ),
      ),
    );
  }
}
