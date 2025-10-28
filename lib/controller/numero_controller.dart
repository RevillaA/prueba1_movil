import '../model/numero_model.dart';

class NumeroController {
  final NumeroModel modelo = NumeroModel();

  // Agregar un numero al modelo
  void agregarNumero(double valor) {
    modelo.agregarNumero(valor);
  }

  // Obtiene los resultados de las funciones del modelo
  Map<String, double> obtenerResultados() {
    return {
      'suma': modelo.obtenerSuma(),
      'sumaCuadrados': modelo.obtenerSumaCuadrados(),
      'promedio': modelo.obtenerPromedio(),
      'maximo': modelo.obtenerMaximo(),
      'minimo': modelo.obtenerMinimo(),
    };
  }

  // Numeros intresados el valor en la lista
  int cantidadIngresada() {
    return modelo.numeros.length;
  }

  //Verificacion de 10 numeros
  bool estaCompleto() {
    return modelo.numeros.length == 10;
  }
}
