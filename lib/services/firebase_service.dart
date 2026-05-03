import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/empleado.dart';

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'empleados';

  // --- Autenticación ---

  // Obtener usuario actual
  User? get currentUser => _auth.currentUser;

  // Stream de estado de autenticación
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Iniciar sesión
  Future<UserCredential?> signInWithEmailPassword(String email, String password) async {
    try {
      return await _auth.signInWithEmailAndPassword(email: email, password: password);
    } catch (e) {
      throw Exception('Error al iniciar sesión: $e');
    }
  }

  // Cerrar sesión
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // --- CRUD Empleados ---

  // Crear
  Future<void> addEmpleado(Empleado empleado) async {
    try {
      await _firestore.collection(_collection).add(empleado.toMap());
    } catch (e) {
      throw Exception('Error al agregar empleado: $e');
    }
  }

  // Leer (Obtener un stream de empleados)
  Stream<List<Empleado>> getEmpleados() {
    return _firestore.collection(_collection).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Empleado.fromMap(doc.data(), doc.id);
      }).toList();
    });
  }

  // Actualizar
  Future<void> updateEmpleado(Empleado empleado) async {
    try {
      await _firestore.collection(_collection).doc(empleado.id).update(empleado.toMap());
    } catch (e) {
      throw Exception('Error al actualizar empleado: $e');
    }
  }

  // Eliminar
  Future<void> deleteEmpleado(String id) async {
    try {
      await _firestore.collection(_collection).doc(id).delete();
    } catch (e) {
      throw Exception('Error al eliminar empleado: $e');
    }
  }
}
