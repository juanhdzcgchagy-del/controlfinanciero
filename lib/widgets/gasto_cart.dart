import 'package:flutter/material.dart';

class GastoCard
    extends StatelessWidget {

  final String descripcion;
  final double monto;

  const GastoCard({
    super.key,
    required this.descripcion,
    required this.monto,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(
          Icons.money_off,
          color: Colors.red,
        ),
        title: Text(descripcion),
        trailing: Text(
          '\$${monto.toStringAsFixed(2)}',
        ),
      ),
    );
  }
}