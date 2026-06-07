import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'ingreso_screen.dart';
import 'gastos_screen.dart';
import 'metas_screen.dart';
import 'estadisticas_screen.dart';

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
          )
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          const Icon(
            Icons.account_balance_wallet,
            size: 90,
            color: Colors.blue,
          ),

          const SizedBox(height: 10),

          Text(
            "Bienvenido $nombre",
            style: const TextStyle(fontSize: 20),
          ),

          Text("Edad: $edad años"),

          const SizedBox(height: 20),

          _item(context, "Ingresos", Icons.arrow_upward, const IngresosScreen()),
          _item(context, "Gastos", Icons.arrow_downward, const GastosScreen()),
          _item(context, "Metas", Icons.flag, const MetasScreen()),
          _item(context, "Estadísticas", Icons.bar_chart, const EstadisticasScreen()),
        ],
      ),
    );
  }

  Widget _item(BuildContext context, String title, IconData icon, Widget page) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => page),
          );
        },
      ),
    );
  }
}