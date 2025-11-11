import '../models/sueldo_model.dart';

class SueldoController {
  SueldoModel? modelo;

  // Método para validar los datos y calcular el reajuste
  Map<String, dynamic> procesarSueldo(double antiguedad, double sueldoActual) {
    // Validaciones
    if (antiguedad < 0 || sueldoActual < 0) {
      return {'error': 'La antigüedad y el sueldo no pueden ser negativos.'};
    }
    if (antiguedad == 0 || sueldoActual == 0) {
      return {'error': 'Debe ingresar un valor mayor que 0.'};
    }

    // Instancia el modelo y calcula el nuevo sueldo
    modelo = SueldoModel(antiguedad: antiguedad, sueldoActual: sueldoActual);
    double nuevoSueldo = modelo!.calcularReajuste();

    // Prepara el mensaje
    String mensaje =
        'Nuevo sueldo calculado: \$${nuevoSueldo.toStringAsFixed(2)}';
    return {'mensaje': mensaje};
  }
}
