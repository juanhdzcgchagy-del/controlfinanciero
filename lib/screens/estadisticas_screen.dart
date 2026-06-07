import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class EstadisticasScreen extends StatefulWidget {
  const EstadisticasScreen({super.key});

  @override
  State<EstadisticasScreen> createState() => _EstadisticasScreenState();
}

class _EstadisticasScreenState extends State<EstadisticasScreen> {

  final db = DatabaseHelper.instance;

  double totalIngresos = 0;
  double totalGastos = 0;

  bool loading = true;

  @override
  void initState() {
    super.initState();
    cargarDatos();
  }

  void cargarDatos() async {

    final ingresos = await db.getIngresos();
    final gastos = await db.getGastos();

    double ing = 0;
    double gas = 0;

    for (var i in ingresos) {
      ing += (i["monto"] as double);
    }

    for (var g in gastos) {
      gas += (g["monto"] as double);
    }

    setState(() {
      totalIngresos = ing;
      totalGastos = gas;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    double balance = totalIngresos - totalGastos;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Estadísticas"),
      ),

      body: loading
          ? const Center(child: CircularProgressIndicator())

          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [

                  const Icon(
                    Icons.bar_chart,
                    size: 100,
                    color: Colors.blue,
                  ),

                  const SizedBox(height: 20),

                  _card("Ingresos Totales", totalIngresos, Colors.green),
                  _card("Gastos Totales", totalGastos, Colors.red),
                  _card("Balance", balance,
                      balance >= 0 ? Colors.blue : Colors.orange),
                ],
              ),
            ),
    );
  }

  Widget _card(String title, double value, Color color) {
    return Card(
      child: ListTile(
        leading: Icon(Icons.monetization_on, color: color),
        title: Text(title),
        trailing: Text(
          "\$${value.toStringAsFixed(2)}",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ),
    );
  }
}