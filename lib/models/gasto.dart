class Gasto {
  int? id;

  String categoria;

  String descripcion;

  double monto;

  String fecha;

  Gasto({
    this.id,
    required this.categoria,
    required this.descripcion,
    required this.monto,
    required this.fecha,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'categoria': categoria,
      'descripcion': descripcion,
      'monto': monto,
      'fecha': fecha,
    };
  }
}