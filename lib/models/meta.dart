class Meta {
  int? id;

  String nombre;

  double objetivo;

  double ahorrado;

  Meta({
    this.id,
    required this.nombre,
    required this.objetivo,
    required this.ahorrado,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'objetivo': objetivo,
      'ahorrado': ahorrado,
    };
  }
}