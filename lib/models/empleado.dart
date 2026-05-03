class Empleado {
  String id;
  String nombre;
  String puesto;
  double salario;
  String telefono;

  Empleado({
    required this.id,
    required this.nombre,
    required this.puesto,
    required this.salario,
    required this.telefono,
  });

  factory Empleado.fromMap(Map<String, dynamic> map, String id) {
    return Empleado(
      id: id,
      nombre: map['nombre'] ?? '',
      puesto: map['puesto'] ?? '',
      salario: (map['salario'] ?? 0.0).toDouble(),
      telefono: map['telefono'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nombre': nombre,
      'puesto': puesto,
      'salario': salario,
      'telefono': telefono,
    };
  }
}
