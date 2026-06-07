import 'package:flutter/material.dart';
import 'login_screen.dart';

class HomeScreen extends StatelessWidget {
  final String nombre;
  final int edad;

  const HomeScreen({
    super.key,
    required this.nombre,
    required this.edad,
  });

  void logout(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ControlFinanciero"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => logout(context),
          ),
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Icon(
              Icons.person,
              size: 90,
              color: Colors.blue,
            ),

            const SizedBox(height: 20),

            Text(
              "Bienvenido $nombre",
              style: const TextStyle(fontSize: 20),
            ),

            Text(
              "Edad: $edad años",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () => logout(context),
              child: const Text("Cerrar sesión"),
            ),
          ],
        ),
      ),
    );
  }
}