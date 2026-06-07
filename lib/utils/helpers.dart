int calcularEdad(DateTime nacimiento) {
  final hoy = DateTime.now();

  int edad = hoy.year - nacimiento.year;

  if (hoy.month < nacimiento.month ||
      (hoy.month == nacimiento.month && hoy.day < nacimiento.day)) {
    edad--;
  }

  return edad;
}