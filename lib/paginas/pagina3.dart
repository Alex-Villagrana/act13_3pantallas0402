import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';

// --- PANTALLA 3: REGISTRARSE (Actualizada) ---
class PantallaRegistro extends StatelessWidget {
  const PantallaRegistro({super.key});

  // Helper widget for simple input fields
  static Widget _buildSimpleField(String label, TextEditingController controller, {bool obscureText = false}) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        hintText: label,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final RegistroViewModel registroViewModel = Provider.of<RegistroViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black, size: 30),
          onPressed: () => Navigator.pop(context), // This function returns to the previous screen
        ),
      ),
      extendBodyBehindAppBar: true,
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(30, 100, 30, 30), // More top padding to avoid colliding with the arrow
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text("Registrarse", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            _buildSimpleField("Usuario", registroViewModel.userController),
            const SizedBox(height: 15),
            _buildSimpleField("e-mail", registroViewModel.emailController),
            const SizedBox(height: 15),
            _buildSimpleField("password", registroViewModel.passwordController, obscureText: true),
            const SizedBox(height: 15),
            _buildSimpleField("repeat password", registroViewModel.repeatPasswordController, obscureText: true),
            const SizedBox(height: 10),
            Row(
              children: <Widget>[
                Consumer<RegistroViewModel>(
                  builder: (BuildContext context, RegistroViewModel model, Widget? child) {
                    return Checkbox(
                      value: model.rememberMe,
                      onChanged: (bool? value) {
                        model.rememberMe = value ?? false;
                      },
                    );
                  },
                ),
                const Text("Recordarme"),
              ],
            ),
            const SizedBox(height: 20),
            // "Iniciar sesión con:" removed as there are no social login buttons
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD1C4E9),
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  shape: const StadiumBorder(side: BorderSide(color: Colors.black)),
                ),
                onPressed: () {
                  // Simulate registration logic
                  debugPrint('User: ${registroViewModel.userController.text}');
                  debugPrint('Email: ${registroViewModel.emailController.text}');
                  debugPrint('Password: ${registroViewModel.passwordController.text}');
                  debugPrint('Repeat Password: ${registroViewModel.repeatPasswordController.text}');
                  debugPrint('Remember me: ${registroViewModel.rememberMe}');
                  Navigator.pop(context); // Go back after "registration"
                },
                child: const Text("Registrarse"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
