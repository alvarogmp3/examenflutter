class Persona {
  // Incluye valores por defecto
  String nombre;
  int edad;

  //Constructor por defecto
  Persona.defecto() : nombre = 'Desconocido', edad = 0;

  //Constructor que pide nombre y edad por parámetros
  Persona({required this.nombre, required this.edad});

  //Constructor de fábrica
  factory Persona.fabrica(String nombre, int edad) {
    if (edad > 0) {
      return Persona(nombre: nombre, edad: edad);
    } else {
      print("Error: debe ser mayor que 0. Se devuelve null.");
      return Persona.defecto();
    }
  }

  // Método que muestra información de Persona
  void mostrarInfo() {
    print("Nombre: $nombre, Edad: $edad");
   }
}

class Empleado extends Persona {
  String puesto;
  double salario;

  // Constructor que recibe nombre, edad, puesto y salario
  Empleado({
    required String nombre, 
    required int edad, 
    required this.puesto, 
    required this.salario
    }) : super(nombre: nombre, edad: edad) {
      if (salario < 0) {
        print("Error: El salario no puede ser negativo");
      }
    }
  
  // Método que muestra detalles de Empleado
  void mostrarDetalles() {
    print("Nombre: $nombre, Edad: $edad, Puesto: $puesto, Salario: $salario");
   }
  
  // Método que en funcion del salario devuelve si es bajo, medio o alto
   String tipoSalario() {
    if (salario < 1200) {
      return "bajo";
    } else if (salario < 1700) {
      return "medio";
    } else {
      return "alto";
    }
  }
}

void main() {
  print("=== Prueba Persona ===");
  var p1 = Persona(nombre: "Juan", edad: 25);
  var p2 = Persona.defecto();
  var p3 = Persona.fabrica("Ana", 30);
  var p4 = Persona.fabrica("Carlos", -5);

  p1.mostrarInfo();
  p2.mostrarInfo();
  p3.mostrarInfo();
  p4.mostrarInfo();

  print("\n=== Prueba Empleado ===");
  var emp1 = Empleado(nombre: "Lucía", edad: 29, puesto: "Programadora", salario: 2500);
  emp1.mostrarDetalles();
  print("Tipo de salario: ${emp1.tipoSalario()}");

  print("\n=== Lista de empleados ===");
  List<Empleado> empleados = [
    Empleado(nombre: "Marcos", edad: 22, puesto: "Diseñador", salario: 1100),
    Empleado(nombre: "Jade", edad: 26, puesto: "Tester", salario: 1500),
    Empleado(nombre: "Sandra", edad: 31, puesto: "Líder de proyecto", salario: 2000),
    Empleado(nombre: "Dafne", edad: 28, puesto: "Desarrolladora", salario: 1700),
    Empleado(nombre: "Álvaro", edad: 24, puesto: "Frontend Dev", salario: 1300),
  ];

  for (var e in empleados) {
    e.mostrarDetalles();
    print("Tipo de salario: ${e.tipoSalario()}\n");
  }

  print("=== Método sobrescrito mostrarInfo() ===");
  emp1.mostrarInfo();
}