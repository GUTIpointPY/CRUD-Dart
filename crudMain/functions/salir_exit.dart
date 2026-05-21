import 'dart:io';

bool confirmarSalida() {
  print("¿Desea salir del programa? (si/no): ");
  String confirmacionSalida = stdin.readLineSync()!.toLowerCase();

  if (confirmacionSalida == "si") {
    print("Saliendo del programa...");
    return true;
  } else if (confirmacionSalida == "no") {
    print("");
    return false;
  } else {
    print("Respuesta no válida. Escribe 'si' o 'no'.");
    return false;
  }
}
