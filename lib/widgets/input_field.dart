import 'package:flutter/material.dart';

class InputField extends StatelessWidget {
  final TextEditingController controladorTexto;

  const InputField({super.key, required this.controladorTexto});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controladorTexto,
      keyboardType: TextInputType.number,
      decoration: const InputDecoration(
        labelText: 'Ingrese un número',
        border: OutlineInputBorder(),
      ),
    );
  }
}