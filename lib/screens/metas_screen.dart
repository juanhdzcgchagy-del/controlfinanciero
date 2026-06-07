import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class MetasScreen extends StatefulWidget {
  const MetasScreen({super.key});

  @override
  State<MetasScreen> createState() =>
      _MetasScreenState();
}

class _MetasScreenState extends State<MetasScreen> {
  final TextEditingController nombreController =
      TextEditingController();

  final TextEditingController objetivoController =
      TextEditingController();

  final TextEditingController ahorradoController =
      TextEditingController();

  List<Map<String, dynamic>> metas = [];

  @override
  void initState() {
    super.initState();
    cargarMetas();
  }

  Future<void> cargarMetas() async {
    final data =
        await DatabaseHelper.instance.getMetas();

    setState(() {
      metas = data;
    });
  }

  Future<void> agregarMeta() async {
    if (nombreController.text.isEmpty ||
        objetivoController.text.isEmpty ||
        ahorradoController.text.isEmpty) {
      return;
    }

    await DatabaseHelper.instance.insertMeta({
      "nombre": nombreController.text,
      "objetivo": double.parse(objetivoController.text),
      "ahorrado": double.parse(ahorradoController.text),
    });

    nombreController.clear();
    objetivoController.clear();
    ahorradoController.clear();

    cargarMetas();
  }

  Future<void> eliminarMeta(int id) async {
    await DatabaseHelper.instance.deleteMeta(id);
    cargarMetas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Metas de Ahorro"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            TextField(
              controller: nombreController,
              decoration: const InputDecoration(
                labelText: "Nombre de la Meta",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: objetivoController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Objetivo",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: ahorradoController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Ahorrado",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: agregarMeta,
              child: const Text("Guardar Meta"),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: metas.length,
                itemBuilder: (context, index) {
                  final meta = metas[index];

                  double progreso =
                      (meta["ahorrado"] / meta["objetivo"]);

                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            meta["nombre"],
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          LinearProgressIndicator(
                            value: progreso > 1 ? 1 : progreso,
                          ),

                          const SizedBox(height: 10),

                          Text(
                            "\$${meta["ahorrado"]} / \$${meta["objetivo"]}",
                          ),

                          Align(
                            alignment: Alignment.centerRight,
                            child: IconButton(
                              icon: const Icon(
                                Icons.delete,
                                color: Colors.red,
                              ),
                              onPressed: () {
                                eliminarMeta(meta["id"]);
                              },
                            ),
                          )
                        ],
                      ),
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