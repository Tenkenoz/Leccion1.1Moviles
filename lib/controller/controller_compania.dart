import '../model/model_compania.dart';

class SueldoEmpleado_controller {
  String calcular(String edad, String antiguedad) {
    int? edadInt = int.tryParse(edad);
    int? antiguedadInt = int.tryParse(antiguedad);

    if (edadInt == null || antiguedadInt == null) {
      return 'Error: Ingrese valores numéricos válidos.';
    }

    final int edadMinima = 18;
    final int edadMaxima = 65;
    final int antiguedadMinima = 0;

    if (edadInt < edadMinima || edadInt > edadMaxima) {
      return 'Error: La edad debe estar entre $edadMinima y $edadMaxima años.';
    }
    
    if (antiguedadInt < antiguedadMinima || antiguedadInt >= edadInt) {
      return 'Error: La antigüedad no es válida para la edad ingresada.';
    }

    final r = SueldoEmpleado_model.calcularSueldo(edadInt, antiguedadInt);
    
    return 'El sueldo para $edadInt años de edad y $antiguedadInt de antigüedad es \$${r.sueldo.toStringAsFixed(2)}';
  }
}
