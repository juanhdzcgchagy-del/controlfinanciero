import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class GastosScreen extends StatefulWidget {
  const GastosScreen({super.key});

  @override
  State<GastosScreen> createState() => _GastosScreenState();
}

class _GastosScreenState extends State<GastosScreen> {

  final db = DatabaseHelper.instance;

  final TextEditingController conceptoController = TextEditingController();
  final TextEditingController montoController = TextEditingController();

  List<Map<String, dynamic>> gastos = [];

  @override
  void initState() {
    super.initState();
    cargar();
  }

  Future<void> cargar() async {
    gastos = await db.getGastos();
    setState(() {});
  }

  void agregar() async {
    final concepto = conceptoController.text.trim();
    final montoTexto = montoController.text.trim();

    if (concepto.isEmpty || montoTexto.isEmpty) return;

    final monto = double.tryParse(montoTexto);

    if (monto == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Monto inválido")),
      );
      return;
    }

    await db.insertGasto({
      "concepto": concepto,
      "monto": monto,
    });

    conceptoController.clear();
    montoController.clear();

    cargar();
  }

  void eliminar(int id) async {
    await db.deleteGasto(id);
    cargar();
  }

  @override
  Widget build(BuildContext context) {

    double total = 0;

    for (var g in gastos) {
      total += (g["monto"] as double);
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Gastos")),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: conceptoController,
              decoration: const InputDecoration(
                labelText: "Concepto",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: montoController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Monto",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: agregar,
              child: const Text("Guardar Gasto"),
            ),

            const SizedBox(height: 20),

            Text(
              "Total: \$${total.toStringAsFixed(2)}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: gastos.length,
                itemBuilder: (context, index) {

                  final item = gastos[index];

                  return ListTile(
                    title: Text(item["concepto"]),
                    subtitle: Text(
                      "\$${(item["monto"] as double).toStringAsFixed(2)}",
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => eliminar(item["id"]),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}