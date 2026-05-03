import 'package:flutter/material.dart';
import '../models/empleado.dart';
import '../services/firebase_service.dart';

class EmpleadoFormScreen extends StatefulWidget {
  final Empleado? empleado;

  const EmpleadoFormScreen({Key? key, this.empleado}) : super(key: key);

  @override
  State<EmpleadoFormScreen> createState() => _EmpleadoFormScreenState();
}

class _EmpleadoFormScreenState extends State<EmpleadoFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final FirebaseService _firebaseService = FirebaseService();
  
  late TextEditingController _nombreController;
  late TextEditingController _puestoController;
  late TextEditingController _salarioController;
  late TextEditingController _telefonoController;
  
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nombreController = TextEditingController(text: widget.empleado?.nombre ?? '');
    _puestoController = TextEditingController(text: widget.empleado?.puesto ?? '');
    _salarioController = TextEditingController(text: widget.empleado?.salario.toString() ?? '');
    _telefonoController = TextEditingController(text: widget.empleado?.telefono ?? '');
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _puestoController.dispose();
    _salarioController.dispose();
    _telefonoController.dispose();
    super.dispose();
  }

  void _guardarEmpleado() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      final nombre = _nombreController.text.trim();
      final puesto = _puestoController.text.trim();
      final salario = double.tryParse(_salarioController.text.trim()) ?? 0.0;
      final telefono = _telefonoController.text.trim();

      try {
        if (widget.empleado == null) {
          // Crear nuevo
          final nuevoEmpleado = Empleado(
            id: '', // Firestore genera el ID
            nombre: nombre,
            puesto: puesto,
            salario: salario,
            telefono: telefono,
          );
          await _firebaseService.addEmpleado(nuevoEmpleado);
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Empleado agregado correctamente.')),
            );
          }
        } else {
          // Actualizar existente
          final empleadoActualizado = Empleado(
            id: widget.empleado!.id,
            nombre: nombre,
            puesto: puesto,
            salario: salario,
            telefono: telefono,
          );
          await _firebaseService.updateEmpleado(empleadoActualizado);
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Empleado actualizado correctamente.')),
            );
          }
        }
        if (mounted) {
          Navigator.pop(context);
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error al guardar: $e')),
          );
        }
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final esEdicion = widget.empleado != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(esEdicion ? 'Editar Empleado' : 'Nuevo Empleado'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: _nombreController,
                  decoration: const InputDecoration(labelText: 'Nombre Completo', border: OutlineInputBorder()),
                  validator: (value) => value == null || value.isEmpty ? 'Requerido' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _puestoController,
                  decoration: const InputDecoration(labelText: 'Puesto', border: OutlineInputBorder()),
                  validator: (value) => value == null || value.isEmpty ? 'Requerido' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _salarioController,
                  decoration: const InputDecoration(labelText: 'Salario', border: OutlineInputBorder()),
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Requerido';
                    if (double.tryParse(value) == null) return 'Ingrese un número válido';
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _telefonoController,
                  decoration: const InputDecoration(labelText: 'Teléfono', border: OutlineInputBorder()),
                  keyboardType: TextInputType.phone,
                  validator: (value) => value == null || value.isEmpty ? 'Requerido' : null,
                ),
                const SizedBox(height: 32),
                _isLoading
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                        onPressed: _guardarEmpleado,
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 50),
                        ),
                        child: Text(esEdicion ? 'ACTUALIZAR' : 'GUARDAR'),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
