import 'package:flutter/material.dart';

class MetaCard
    extends StatelessWidget {

  final String nombre;
  final double objetivo;
  final double ahorrado;

  const MetaCard({
    super.key,
    required this.nombre,
    required this.objetivo,
    required this.ahorrado,
  });

  @override
  Widget build(BuildContext context) {

    double progreso =
        ahorrado / objetivo;

    return Card(
      child: Padding(
        padding:
            const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            Text(
              nombre,
              style:
                  const TextStyle(
                fontSize: 18,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 10,
            ),

            LinearProgressIndicator(
              value: progreso,
            ),

            const SizedBox(
              height: 10,
            ),

            Text(
              '\$${ahorrado.toStringAsFixed(2)} / \$${objetivo.toStringAsFixed(2)}',
            ),
          ],
        ),
      ),
    );
  }
}