import 'dart:io';
import 'model.dart';

//clase biblioteca: En esta clase esta toda la logica, lo que te permite o no dependiendo las condiciones.
class Biblioteca {
  List<Libro> inventario = [];
  List<Usuario> usuarios = [];

  void agregarUsuarios() {
    print("ingrese una nueva matricula\n");
    String matricula = stdin.readLineSync()!;
    for (var mostrar in usuarios) {
      if (mostrar.matricula == matricula) {
        print("matricula ya existente");
        return;
      }
    }
    print("ingrese el nombre: ");
    String nombre = stdin.readLineSync()!;
    Usuario usuario = Usuario(nombre, matricula);

    usuarios.add(usuario);
    usuario.disponible();
  }

  void mostrarUsuarios() {
    if (usuarios.isEmpty) {
      print("No hay usuarios");
    }
     print("\nUSUARIOS:\n");
    for (var mostrar in usuarios) {
     
      print("Nombre: ${mostrar.nombre} Matricula: ${mostrar.matricula}\n ");
    }
  }

  void agregarLibro() {
    int cantidad = int.parse(stdin.readLineSync()!);
    //Se uso un if para que no permita agregar un numero negativo o 0, ya que no tendria coherencia y podria hacer que lo demas falle
    if (cantidad > 0) {
      //Se uso un for para que dependiendo el numero que se le ingrese en la variable cantidad te permita ingresar un titulo y el autor
      for (int i = 0; i < cantidad; i++) {
        stdout.write("\nEscribe el titulo: ");
        String titulo = stdin.readLineSync()!;

        stdout.write("\nEscribe el nombre del autor: ");
        String autor = stdin.readLineSync()!;

        stdout.write(
          "\nSe añadio el libro escrito por: $autor | titulado: $titulo\n",
        );
        //Los datos que metamos en las variables titulo y autor que son de tipo de la clase Libro se guardaran en la lista inventario
        inventario.add(Libro(titulo, autor));
      }
      //si cantidad es menor o igual a 0 no hara nada, solo te mostrara que ingreses una cantidad valida.
    } else if (cantidad <= 0) {
      stdout.write("\nIngrese una cantidad valida...\n");
    } else {
      stdout.write("\nIngrese un numero...\n");
    }
  }

  void retirarLibro() {
    //si la lista llamada inventario esta vacia mostrara el mensaje
    if (inventario.isEmpty) {
      stdout.write("\nNo hay libros para retirar...\n");
      return;
    } else {
      //si hay datos en la lista te permitira ingresar el titulo
      stdout.write("\nEscribe el titulo del libro que va a retirar: ");
      String retirarLibro = stdin.readLineSync()!;
      //se va a remover el dato de la lista si la variable retirarLibro es igual a el titulo de algun libro que hayas agregado
      inventario.removeWhere((libro) => libro.titulo == retirarLibro);
      stdout.write(
        "\nLibro titulado $retirarLibro se ha retirado con exito...",
      );
    }
  }

  void verInventario() {
    stdout.write("\nLibros:\n");
    if (inventario.isEmpty) {
      stdout.write("\nInventario vacio...\n");
    } else {
      int i = 0;
      //En este metodo se mostrara todo lo que hayas guardado en la lista inventario usando un for para recorrer la lista
      for (var mostrar in inventario) {
        stdout.write(
          "\nlibro: ${i += 1} Titulo: ${mostrar.titulo} Autor: ${mostrar.autor}\n",
        );
      }
    }
  }
}
