import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String texto;
  final VoidCallback alPresionar;

  const CustomButton({super.key, required this.texto, required this.alPresionar});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: alPresionar,
      child: Text(texto),
    );
  }
}
