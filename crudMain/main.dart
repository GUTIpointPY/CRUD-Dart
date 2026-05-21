import 'dart:io';
// import 'functions/funciones.dart';
import 'functions/add_nombre.dart';
import 'functions/modedd_nombre.dart';
import 'functions/delete_nombre.dart';
import 'functions/salir_exit.dart';
import 'functions/show_menu.dart';

void main() {

  List<String> nombres = [];
  String opcion = "";

  while (opcion != "4") {
    mostrarMenu();
    opcion = stdin.readLineSync()!;

    switch (opcion) {
      case "1":
        agregarNombre(nombres);
        break;
      case "2":
        modificarNombre(nombres);
        break;
      case "3":
        eliminarNombre(nombres);
        break;
      case "4":
        bool salir = confirmarSalida();
        if (salir) {
          opcion = "4";
        } else {
          opcion = "";
        }
        break;
      default:
        print("Opción no válida fuera de rango. Elige una opción entre 1 y 4.");
    }
  }


}
