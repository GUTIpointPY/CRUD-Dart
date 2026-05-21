import 'dart:io';

void eliminarNombre(List<String> nombres) {
  if (nombres.isEmpty) {
    print("No hay nombres para eliminar.");
    return;
  }

  print("Lista actual: $nombres");
  print("Ingresa el nombre que deseas eliminar: ");
  String nombreEliminar = stdin.readLineSync()!;

  if (!nombres.contains(nombreEliminar)) {
    print("El nombre $nombreEliminar no existe en la lista.");
    return;
  }

  print("¿Estás seguro de que deseas eliminar $nombreEliminar? (si/no): ");
  String confirmacion = stdin.readLineSync()!.toLowerCase();

  if (confirmacion == "si") {
    nombres.remove(nombreEliminar);
    print("Nombre '$nombreEliminar' eliminado.");
    print("Lista actual: $nombres");
  } else if (confirmacion == "no") {
    print("Eliminación cancelada.");
  } else {
    print("Respuesta no válida. Escribe 'si' o 'no'.");
  }
}
