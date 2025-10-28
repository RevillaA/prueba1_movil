import 'package:flutter/material.dart';
import '../controller/numero_controller.dart';

class ResultadoView extends StatelessWidget {
  const ResultadoView({super.key});

  @override
  Widget build(BuildContext context) {
    //Recupero el controlador para mostrar resultados
    final controlador = ModalRoute.of(context)!.settings.arguments as NumeroController;

    var resultados = controlador.obtenerResultados();

    return Scaffold(
      appBar: AppBar(title: const Text('Resultados')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Números ingresados: ${controlador.modelo.numeros.join(', ')}'),
            Text('Suma: ${resultados['suma']}'),
            Text('Suma de Cuadrados: ${resultados['sumaCuadrados']}'),
            Text('Promedio: ${resultados['promedio']}'),
            Text('Máximo: ${resultados['maximo']}'),
            Text('Mínimo: ${resultados['minimo']}'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Volver'),
            ),
          ],
        ),
      ),
    );
  }
}
