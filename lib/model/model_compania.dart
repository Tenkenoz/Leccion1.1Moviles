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


    // Cálculo de la sumatoria 1+2+3+...+antigüedad
    int sumatoria = 0;
    for (int i = 1; i <= antiguedad; i++) {
      sumatoria += i;
    }

    // Fórmula: $35.000 + $edad + $100 * sumatoria
    double sueldo = baseMinima + edad + (factorAntiguedad * sumatoria);

    return SueldoEmpleado_model(
      sueldo: sueldo,
      mensaje: 'Sueldo calculado correctamente.',
      esValido: true,
    );
  }
}