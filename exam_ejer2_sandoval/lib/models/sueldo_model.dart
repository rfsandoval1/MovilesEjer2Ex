class SueldoModel {
  final double antiguedad;
  final double sueldoActual;

  SueldoModel({required this.antiguedad, required this.sueldoActual});

  double calcularReajuste() {
    double porcentajeAumento;

    if (antiguedad <= 10) {
      if (sueldoActual <= 300) {
        porcentajeAumento = 0.12; // 12% para sueldos hasta 300,000
      } else if (sueldoActual <= 500) {
        porcentajeAumento = 0.10; // 10% para sueldos hasta 500,000
      } else {
        porcentajeAumento = 0.08; // 8% para sueldos mayores a 500,000
      }
    } else if (antiguedad <= 20) {
      if (sueldoActual <= 300) {
        porcentajeAumento = 0.14; // 14% para sueldos hasta 300,000
      } else if (sueldoActual <= 500) {
        porcentajeAumento = 0.12; // 12% para sueldos hasta 500,000
      } else {
        porcentajeAumento = 0.10; // 10% para sueldos mayores a 500,000
      }
    } else {
      porcentajeAumento = 0.15; // 15% para todos con antigüedad > 20 años
    }

    // Calculando el nuevo sueldo
    return sueldoActual + (sueldoActual * porcentajeAumento);
  }
}
