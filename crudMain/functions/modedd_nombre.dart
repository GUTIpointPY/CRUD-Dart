import 'dart:io';

void modificarNombre(List<String> nombres) {
  if (nombres.isEmpty) {
    print("No hay nombres para modificar.");
    return;
  }

  print("Lista de nombres: $nombres");
  print("Ingresa el nombre que deseas modificar: ");
  String nombreViejo = stdin.readLineSync()!;

  if (!nombres.contains(nombreViejo)) {
    print("El nombre $nombreViejo no existe en la lista.");
    return;
  }

  print("Ingresa el nuevo nombre: ");
  String nombreNuevo = stdin.readLineSync()!;
  int index = nombres.indexOf(nombreViejo);
  nombres[index] = nombreNuevo;
  print("El nombre ha sido modificado correctamente.");
  print("Lista actual: $nombres");
}
