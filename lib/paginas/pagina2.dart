import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';

// --- PANTALLA 2: INICIAR SESIÓN ---
class PantallaLogin extends StatelessWidget {
  const PantallaLogin({super.key});

  // Helper widget for input fields
  static Widget _buildField(String label, String hint, TextEditingController controller, {bool obscureText = false}) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final LoginViewModel loginViewModel = Provider.of<LoginViewModel>(context);

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          children: <Widget>[
            const SizedBox(height: 60),
            const Icon(Icons.skateboarding, size: 60),
            const SizedBox(height: 20),
            const Text("Iniciar sesión", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const Text("¿Es tu primera vez? "),
                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, '/registro'),
                  child: const Text("Regístrate", style: TextStyle(decoration: TextDecoration.underline, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 40),
            _buildField("Email*", "Email", loginViewModel.emailController),
            const SizedBox(height: 20),
            _buildField("Contraseña*", "Contraseña", loginViewModel.passwordController, obscureText: true),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(onPressed: () {}, child: const Text("¿Olvidaste tu contraseña?", style: TextStyle(color: Colors.black))),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[400], foregroundColor: Colors.black),
                onPressed: () {
                  // Simulate login attempt
                  debugPrint('Login Email: ${loginViewModel.emailController.text}');
                  debugPrint('Login Password: ${loginViewModel.passwordController.text}');
                  // In a real app, you would validate credentials and navigate
                  // For now, let's navigate to the welcome screen for demonstration
                  Navigator.pushNamed(context, '/'); // Example navigation after login
                },
                child: const Text("Iniciar sesión"),
              ),
            ),
            // "o conéctate con" removed as there are no social login buttons
          ],
        ),
      ),
    );
  }
}
