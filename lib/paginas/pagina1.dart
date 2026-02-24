import 'package:flutter/material.dart';

// --- PANTALLA 1: BIENVENIDA ---
class PantallaBienvenida extends StatelessWidget {
  const PantallaBienvenida({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Icon(Icons.skateboarding, size: 150, color: Colors.black),
            const Text("ZON", style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold, letterSpacing: 5)),
            const Text("SKATE SHOP", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
            const SizedBox(height: 50),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD1C4E9), // Lavanda del dibujo
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30), side: const BorderSide(color: Colors.black)),
              ),
              onPressed: () => Navigator.pushNamed(context, '/login'),
              child: const Text("COMENZAR —>", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
