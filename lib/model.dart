import 'dart:io';

//Clase usuario: Para tener mas interaccion con el usuario al poder ingresar su nombre y se muestre junto con su matricula.
class Usuario {
  String nombre;
  String matricula;
  Usuario(this.nombre, this.matricula);

  void mostrarInfo() {
    stdout.write(
      "Bienvenido a la biblioteca $nombre. Tu matricula es: [$matricula]\n",
    );
  }

  void disponible() {
    print("\nBienvenido $nombre su matricula es $matricula");
  }
}

//clase Libro: Esta clase no tiene metodos, ya que se uso solo como una plantilla para usarlo en la clase biblioteca
class Libro {
  String titulo;
  String autor;

  Libro(this.titulo, this.autor);
}
