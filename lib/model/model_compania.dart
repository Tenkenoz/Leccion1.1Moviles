class SueldoEmpleado_model {
  final double sueldo;
  final String mensaje;
  final bool esValido;

  SueldoEmpleado_model({
    required this.sueldo,
    required this.mensaje,
    required this.esValido,
  });

  static SueldoEmpleado_model calcularSueldo(int edad, int antiguedad) {
    final double baseMinima = 35000;
    final double factorAntiguedad = 100;


    int sumatoria = 0;
    for (int i = 1; i <= antiguedad; i++) {
      sumatoria += i;
    }

    double sueldo = baseMinima + edad + (factorAntiguedad * sumatoria);

    return SueldoEmpleado_model(
      sueldo: sueldo,
      mensaje: 'Sueldo calculado correctamente.',
      esValido: true,
    );
  }
}