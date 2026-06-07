class Usuario {
  int? id;

  String nombre;

  int edad;

  String fechaNacimiento;

  Usuario({
    this.id,
    required this.nombre,
    required this.edad,
    required this.fechaNacimiento,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'edad': edad,
      'fecha_nacimiento': fechaNacimiento,
    };
  }

  factory Usuario.fromMap(
    Map<String, dynamic> json,
  ) {
    return Usuario(
      id: json['id'],
      nombre: json['nombre'],
      edad: json['edad'],
      fechaNacimiento: json['fecha_nacimiento'],
    );
  }
}