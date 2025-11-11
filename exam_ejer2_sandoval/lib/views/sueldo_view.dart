import 'package:flutter/material.dart';
import '../controllers/sueldo_controller.dart';
import '../widgets/atoms/number_input.dart';
import '../widgets/atoms/primary_button.dart';

class SueldoView extends StatelessWidget {
  SueldoView({super.key});

  final SueldoController controller = SueldoController();
  final TextEditingController antiguedadController = TextEditingController();
  final TextEditingController sueldoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reajuste Salarial')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NumberInput(
              controller: antiguedadController,
              label: 'Antigüedad (en años)',
            ),
            SizedBox(height: 10),
            NumberInput(
              controller: sueldoController,
              label: 'Sueldo actual (\$)',
            ),
            SizedBox(height: 20),
            PrimaryButton(
              onPressed: () {
                // Recibe los datos del usuario y llama al controlador
                double antiguedad =
                    double.tryParse(antiguedadController.text) ?? 0;
                double sueldo = double.tryParse(sueldoController.text) ?? 0;

                var resultado = controller.procesarSueldo(antiguedad, sueldo);

                // Muestra el resultado o un mensaje de error
                if (resultado['error'] != null) {
                  _mostrarMensaje(context, resultado['error']);
                } else {
                  _mostrarMensaje(context, resultado['mensaje']);
                }
              },
              child: const Text('Calcular Reajuste'),
            ),
          ],
        ),
      ),
    );
  }

  void _mostrarMensaje(BuildContext context, String mensaje) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Resultado'),
          content: Text(mensaje),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cerrar'),
            ),
          ],
        );
      },
    );
  }
}
