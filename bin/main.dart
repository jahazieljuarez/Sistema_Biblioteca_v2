import 'dart:io';
import "package:biblioteca_v2/sistema_biblioteca.dart";
import "package:biblioteca_v2/model.dart";

void main() {
  stdout.write(
    "                                                       BIBLIOTECA\n",
  );

  stdout.write("\nEscriba su nombre: ");
  String nombre = stdin.readLineSync()!;

  stdout.write("\nIngrese su matricula: ");
  String matricula = stdin.readLineSync()!;

  //Se instancia el objeto llamado biblioteca de la clase Biblioteca para poder acceder a todo lo que tenga esa clase
  Biblioteca biblioteca = Biblioteca();
  Usuario usuario = Usuario(nombre, matricula);
  //agregar la matricula y nombre desde el inicio
  biblioteca.usuarios.add(usuario);
  usuario.mostrarInfo();

  //Se uso una variable de tipo bool para que entre al ciclo while
  bool salir = false;
  //ciclo que te permite interactuar con el sistema sin que te saque
  while (!salir) {
    stdout.write(
      "\nOpciones:\n1: Añadir libro | 2: Retirar libro | 3: Ver inventario | 4: Agregar usuario | 5: Mostrar usuarios | 6: Salir ",
    );
    stdout.write("\nIngrese una opcion: ");
    String opcion = stdin.readLineSync()!;
    //Se uso un swith para que dependiendo la opcion del 1-4 para que interactue con el programa
    switch (opcion) {
      //case 1: En este caso se añaden libros
      case "1":
        stdout.write("\nIngrese cuantos libros va a añadir: ");
        biblioteca.agregarLibro();
        break;
      case "2":
        //case 2: En este caso se retiran libros (si esta vacio no te dejara)
        biblioteca.retirarLibro();
        break;
      case "3":
        //case 3: En este caso se ve el inventario (estara vacio al inicio)
        biblioteca.verInventario();
        break;
      case "4":
        biblioteca.agregarUsuarios();
        break;
      case "5":
        biblioteca.mostrarUsuarios();
      case "6":
        //case 5: En este ultimo caso es solo para salir, la variable salir sera igual a true para que se salga del ciclo
        stdout.write("\nSaliendo...");
        salir = true;
        break;
      default:
        //si no se cumple ninguna de las anteriores se mostrara este mensaje
        stdout.write("\nIngrese una opcion valida...\n");
    }
  }
}
