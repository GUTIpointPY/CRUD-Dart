import 'dart:io';

void agregarNombre(List<String> nombres) {
  print("Ingresa el nombre a agregar: ");
  String nuevoNombre = stdin.readLineSync()!;
  nombres.add(nuevoNombre);
  print("Nombre agregado: $nuevoNombre");
  print("Lista de nombres: $nombres");
}
