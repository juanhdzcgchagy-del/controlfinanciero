import 'package:flutter/material.dart';
import '../utils/helpers.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final TextEditingController nombreController = TextEditingController();
  DateTime? fechaNacimiento;

  void pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2005),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        fechaNacimiento = picked;
      });
    }
  }

  void login() {
    if (nombreController.text.isEmpty || fechaNacimiento == null) return;

    int edad = calcularEdad(fechaNacimiento!);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => HomeScreen(
          nombre: nombreController.text,
          edad: edad,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ControlFinanciero")),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const SizedBox(height: 20),

            // LOGO
            const Icon(
              Icons.account_balance_wallet,
              size: 100,
              color: Colors.blue,
            ),

            const SizedBox(height: 20),

            TextField(
              controller: nombreController,
              decoration: const InputDecoration(
                labelText: "Nombre",
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: pickDate,
              child: const Text("Seleccionar fecha de nacimiento"),
            ),

            const SizedBox(height: 10),

            if (fechaNacimiento != null)
              Text(
                "Fecha: ${fechaNacimiento!.day}/${fechaNacimiento!.month}/${fechaNacimiento!.year}",
              ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: login,
              child: const Text("Iniciar sesión"),
            ),
          ],
        ),
      ),
    );
  }
}