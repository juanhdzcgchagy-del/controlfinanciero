class Ingreso {
  int? id;

  String concepto;

  double monto;

  String fecha;

  Ingreso({
    this.id,
    required this.concepto,
    required this.monto,
    required this.fecha,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'concepto': concepto,
      'monto': monto,
      'fecha': fecha,
    };
  }
}