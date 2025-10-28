import 'package:flutter/material.dart';
import '../controller/numero_controller.dart';
import '../widgets/custom_button.dart';
import '../widgets/input_field.dart';
import '../widgets/label_text.dart';

//Template entrada de numeros
class EntradaView extends StatefulWidget {
  const EntradaView({super.key});

  @override
  State<EntradaView> createState() => _EntradaViewState();
}

class _EntradaViewState extends State<EntradaView> {
  final NumeroController controlador = NumeroController();
  final TextEditingController campoTexto = TextEditingController();

  //Agregar un numero
  void agregarNumero() {
    if (campoTexto.text.isEmpty) return;
    double valor = double.parse(campoTexto.text);
    controlador.agregarNumero(valor);
    campoTexto.clear();

    // Si se ingresaron 10 numeros se pasa a resultado
    if (controlador.estaCompleto()) {
      Navigator.pushNamed(
        context,
        '/resultado',
        arguments: controlador,
      );
    } else {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ingreso de Números')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Numero ingresado
            LabelText(
              texto: 'Ingrese el número ${controlador.cantidadIngresada() + 1} de 10',
            ),
            const SizedBox(height: 20),
            InputField(controladorTexto: campoTexto),
            const SizedBox(height: 20),
            CustomButton(texto: 'Agregar', alPresionar: agregarNumero),
            const SizedBox(height: 20),
            // Numeros ingresados
          ],
        ),
      ),
    );
  }
}
