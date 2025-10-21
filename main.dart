import 'dart:io';
import 'dart:math';

//1 Calcular distancia MRU

void CalcularDistancia(){
    stdout.write('Ingrese la velocidad (m/s):');
    double velocidad = double.parse(stdin.readLineSync()!);

    stdout.write('Ingrese el tiempo (s):');
    double tiempo = double.parse(stdin.readLineSync()!);
    
    double distancia = velocidad * tiempo;
    print('La distancia recorrida es: $distancia metros\n');
}
//2 Promedio de notas

void PromedioNotas(){
    stdout.write('Digite la nota 1:');
    double nota1 = double.parse(stdin.readLineSync()!);

    stdout.write('Digite la nota 2:');
    double nota2 = double.parse(stdin.readLineSync()!);

    stdout.write('Digite la nota 3:');
    double nota3 = double.parse(stdin.readLineSync()!);


    double promedio = (nota1 + nota2 + nota3) / 3;
    print('El promedio de notas es: ${promedio.toStringAsFixed(2)}\n');
}

//3 Puntaje equipo de futbol

void calcularPuntosEquipo() {
  stdout.write("Partidos ganados: ");
  int ganados = int.parse(stdin.readLineSync()!);

  stdout.write("Partidos empatados: ");
  int empatados = int.parse(stdin.readLineSync()!);

  stdout.write("Partidos perdidos: ");
  int perdidos = int.parse(stdin.readLineSync()!);

  int puntos = (ganados * 3) + (empatados * 1);
  int totalPartidos = ganados + empatados + perdidos;

  print("\nResumen del equipo:");
  print("Ganados: $ganados");
  print("Empatados: $empatados");
  print("Perdidos: $perdidos");
  print("Total partidos: $totalPartidos");
  print("Puntaje total: $puntos\n");
}


//4 Planilla de empleado
void planillaEmpleado() {
  stdout.write("Ingrese el nombre del empleado: ");
  String nombre = stdin.readLineSync()!;

  stdout.write("Horas trabajadas en el mes: ");
  double horas = double.parse(stdin.readLineSync()!);

  stdout.write("Tarifa por hora: ");
  double tarifa = double.parse(stdin.readLineSync()!);

  double totalDevengado = horas * tarifa;

  print("\nPlanilla del empleado:");
  print("Nombre: $nombre");
  print("Horas trabajadas: $horas");
  print("Tarifa por hora: $tarifa");
  print("Total devengado: \$${totalDevengado.toStringAsFixed(2)}\n");
}

//hipotenusa triangulo rectangulo
void calcularHipotenusa() {
  stdout.write("Ingrese el cateto a: ");
  double a = double.parse(stdin.readLineSync()!);

  stdout.write("Ingrese el cateto b: ");
  double b = double.parse(stdin.readLineSync()!);

  double h = sqrt(pow(a, 2) + pow(b, 2));

  print("La hipotenusa del triángulo es: ${h.toStringAsFixed(2)}\n");
}

//convertir celsius a fahrenheit
void celsiusAFahrenheit() {
  stdout.write("Ingrese temperatura en grados Celsius: ");
  double c = double.parse(stdin.readLineSync()!);

  double f = (c * 1.8) + 32;

  print("$c °C equivalen a ${f.toStringAsFixed(2)} °F\n");
}

// -------------------- FUNCIÓN PRINCIPAL --------------------
void main() {
  bool repetir = true;

  while (repetir) {
    print("========== MENÚ PRINCIPAL ==========");
    print("1. Calcular distancia (MRU)");
    print("2. Promedio de 3 notas");
    print("3. Puntaje de equipo de fútbol");
    print("4. Planilla de empleado");
    print("5. Calcular hipotenusa");
    print("6. Convertir Celsius a Fahrenheit");
    print("7. Salir");
    stdout.write("Seleccione una opción (1-7): ");

    String? opcion = stdin.readLineSync();

    switch (opcion) {
      case '1':
        CalcularDistancia();
        break;
      case '2':
        PromedioNotas();
        break;
      case '3':
        calcularPuntosEquipo();
        break;
      case '4':
        planillaEmpleado();
        break;
      case '5':
        calcularHipotenusa();
        break;
      case '6':
        celsiusAFahrenheit();
        break;
      case '7':
        print("Saliendo del programa... ¡Hasta luego!");
        repetir = false;
        break;
      default:
        print("Opción no válida. Intente nuevamente.\n");
    }
  }
}

