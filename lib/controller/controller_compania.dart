import '../model/model_compania.dart';

class SueldoEmpleado_controller {
  String calcular(String edad, String antiguedad) {
    if (edad.trim().isEmpty || antiguedad.trim().isEmpty) {
      return 'Error: Por favor, complete todos los campos.';
    }

    int? edadInt = int.tryParse(edad);
    int? antiguedadInt = int.tryParse(antiguedad);

    if (edadInt == null || antiguedadInt == null) {
      return 'Error: Ingrese únicamente números enteros.';
    }

    const int edadMinima = 18;
    const int edadMaxima = 80;
    const int antiguedadMinima = 0;

    if (edadInt < edadMinima || edadInt > edadMaxima) {
      return 'Error: La edad debe estar entre $edadMinima y $edadMaxima años.';
    }
    
    if (antiguedadInt < antiguedadMinima) {
      return 'Error: La antigüedad no puede ser negativa.';
    }

    int maxAntiguedadPosible = edadInt - edadMinima;
    if (antiguedadInt > maxAntiguedadPosible) {
      return 'Error: Con $edadInt años, la antigüedad máxima lógica es de $maxAntiguedadPosible años.';
    }

    final r = SueldoEmpleado_model.calcularSueldo(edadInt, antiguedadInt);
    
    int sumatoria = 0;
    for (int i = 1; i <= antiguedadInt; i++) sumatoria += i;
    int bonoAntiguedad = 100 * sumatoria;

    return '--- COMPAÑÍA XYZ: RECIBO DE PAGO ---\n'
           'Sueldo Base: \$35.000\n'
           'Bono por Edad ($edadInt años): \$$edadInt\n'
           'Bono Antigüedad ($antiguedadInt años): \$$bonoAntiguedad\n'
           '------------------------------------\n'
           'TOTAL SEMANAL: \$${r.sueldo.toInt()}';
  }
}
