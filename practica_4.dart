import 'dart:io';


class Ejercicio {
  String nombre;
  int duracionMin;
  String intensidad;

  Ejercicio(this.nombre, this.duracionMin, this.intensidad);

  void mostrar() {
    print("-> Ejercicio: $nombre | Duración: $duracionMin min | Intensidad: $intensidad");
  }
}

class Rutina {
  String nombre;
  List<Ejercicio> ejercicios = [];

  Rutina(this.nombre);

  void agregarEjercicio(Ejercicio ej) {
    ejercicios.add(ej);
  }

  void mostrarRutina() {
    print("\n RUTINA: $nombre");
    if (ejercicios.isEmpty) {
      print("Aún no tiene ejercicios agregados.");
    } else {
      for (var ej in ejercicios) {
        ej.mostrar();
      }
    }
  }

  void calcularDuracionTotal() {
    int total = 0;
    for (var ej in ejercicios) {
      total = total + ej.duracionMin;
    }
    print("Tiempo total de entrenamiento: $total minutos");
  }
}


class SistemaGym {
  List<Ejercicio> listaEjercicios = [];
  List<Rutina> listaRutinas = [];

  void registrarEjercicio() {
    print("\nREGISTRAR EJERCICIO");
    stdout.write("Nombre: ");
    String nombre = stdin.readLineSync()!;
    
    
    if (buscarEjercicio(nombre) != null) {
      print("Este ejercicio ya está registrado.");
      return;
    }

    stdout.write("Duración (min): ");
    int duracion = int.parse(stdin.readLineSync()!);
    
    stdout.write("Intensidad (Baja/Media/Alta): ");
    String intensidad = stdin.readLineSync()!;

    listaEjercicios.add(Ejercicio(nombre, duracion, intensidad));
    print("Ejercicio guardado con éxito");
  }

  void crearRutina() {
    stdout.write("\nNombre de la nueva rutina: ");
    String nombreR = stdin.readLineSync()!;
    listaRutinas.add(Rutina(nombreR));
    print("Rutina:  $nombreR");
  }

  void agregarEjercicioARutina() {
    stdout.write("\n¿A qué rutina lo quieres agregar?: ");
    String nombreR = stdin.readLineSync()!;
    
    Rutina? rutinaEncontrada;
    for (var r in listaRutinas) {
      if (r.nombre == nombreR) {
        rutinaEncontrada = r;
      }
    }

    if (rutinaEncontrada == null) {
      print("La rutina no existe.");
      return;
    }

    stdout.write("¿Qué ejercicio quieres agregar?: ");
    String nombreE = stdin.readLineSync()!;
    
  
    Ejercicio? ejercicioEncontrado = buscarEjercicio(nombreE);

    if (ejercicioEncontrado == null) {
      print("El ejercicio no existe.");
    } else {
      rutinaEncontrada.agregarEjercicio(ejercicioEncontrado);
      print("Ejercicio $nombreE' agregado a $nombreR");
    }
  }


  void mostrarRutinas() {
    print("\nRUTINAS: ");
    if (listaRutinas.isEmpty) {
      print("No hay rutinas creadas.");
    } else {
      for (var r in listaRutinas) {
        r.mostrarRutina();
        r.calcularDuracionTotal(); 
      }
    }
  }

  Ejercicio? buscarEjercicio(String nombreABuscar) {
    for (var ej in listaEjercicios) {
      if (ej.nombre.toLowerCase() == nombreABuscar.toLowerCase()) {
        return ej;
      }
    }
    return null;
  }
}


void main() {
  SistemaGym gym = SistemaGym();
  String opcion = "";

  while (opcion != "6") {
    print("\n             GYM");
    print("1. Registrar ejercicio");
    print("2. Crear rutina");
    print("3. Agregar ejercicio a rutina");
    print("4. Mostrar rutinas");
    print("5. Buscar ejercicio");
    print("6. Salir");
    stdout.write("Selecciona una opción: ");
    
    opcion = stdin.readLineSync()!;

    switch (opcion) {
      case "1":
        gym.registrarEjercicio();
        break;
      case "2":
        gym.crearRutina();
        break;
      case "3":
        gym.agregarEjercicioARutina();
        break;
      case "4":
        gym.mostrarRutinas(); 
        break;
      case "5":
        stdout.write("Nombre del ejercicio: ");
        String busqueda = stdin.readLineSync()!;
        Ejercicio? e = gym.buscarEjercicio(busqueda);
        if (e != null) {
          e.mostrar();
        } else {
          print("No se encontró ese ejercicio.");
        }
        break;
      case "6":
        print("Saliendo...");
        break;
      default:
        print("Opción no valida.");
        break;
    }
  }
}