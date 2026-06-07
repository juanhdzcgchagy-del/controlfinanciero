import 'package:flutter/material.dart';

class IngresoCard
    extends StatelessWidget {

  final String concepto;
  final double monto;

  const IngresoCard({
    super.key,
    required this.concepto,
    required this.monto,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(
          Icons.attach_money,
          color: Colors.green,
        ),
        title: Text(concepto),
        trailing: Text(
          '\$${monto.toStringAsFixed(2)}',
        ),
      ),
    );
  }
}