class NumeroModel {
  //Lista para los numeros
  List<double> numeros = [];

  //Agregar un numero en la lista un valor delante
  void agregarNumero(double valor) {
    numeros.add(valor);
  }

  // Suma de numeros
  double obtenerSuma() {
    double suma = 0;
    for (var n in numeros) {
      suma = suma + n;
    }
    return suma;
  }

  // Suma del mismo numero multiplicado
  double obtenerSumaCuadrados() {
    double suma = 0;
    for (var n in numeros) {
      suma = suma + (n * n);
    }
    return suma;
  }

  // Suma de los numeros divido para cantidad de numeros
  double obtenerPromedio() {
    if (numeros.isEmpty) return 0;
    return obtenerSuma() / numeros.length;
  }

  // Valor mas alto recorriendo la lista
  double obtenerMaximo() {
    double max = numeros[0];
    for (var n in numeros) {
      if (n > max) {
        max = n;
      }
    }
    return max;
  }

  //Valor minimo ingresado recorriendo la lista
  double obtenerMinimo() {
    double min = numeros[0];
    for (var n in numeros) {
      if (n < min) {
        min = n;
      }
    }
    return min;
  }
}
