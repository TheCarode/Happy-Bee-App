import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import '../models/child_model.dart';
import '../models/brushing_session_model.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Stream de cambios de autenticación
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Usuario actual
  User? get currentUser => _auth.currentUser;

  // Registro con correo y contraseña
  Future<UserModel?> register({
    required String email,
    required String password,
    required String nombre,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;
      if (user != null) {
        // Crear documento de usuario en Firestore
        await _firestore.collection('users').doc(user.uid).set({
          'uid': user.uid,
          'email': email,
          'nombre': nombre,
          'rol': 'apoderado',
          'createdAt': FieldValue.serverTimestamp(),
        });

        return UserModel(
          uid: user.uid,
          email: email,
          nombre: nombre,
          rol: 'apoderado',
        );
      }
      return null;
    } on FirebaseAuthException catch (e) {
      throw _getErrorMessage(e.code);
    }
  }

  // Inicio de sesión
  Future<UserModel?> login({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;
      if (user != null) {
        // Obtener datos del usuario desde Firestore
        final doc = await _firestore.collection('users').doc(user.uid).get();
        if (doc.exists) {
          final data = doc.data()!;
          return UserModel(
            uid: data['uid'] ?? user.uid,
            email: data['email'] ?? email,
            nombre: data['nombre'] ?? '',
            rol: data['rol'] ?? 'apoderado',
          );
        }
        return UserModel(
          uid: user.uid,
          email: email,
          nombre: '',
          rol: 'apoderado',
        );
      }
      return null;
    } on FirebaseAuthException catch (e) {
      throw _getErrorMessage(e.code);
    }
  }

  // Cierre de sesión
  Future<void> logout() async {
    await _auth.signOut();
  }

  // Resetear contraseña
  Future<void> resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  String _getErrorMessage(String code) {
    switch (code) {
      case 'weak-password':
        return 'La contraseña es demasiado débil.';
      case 'email-already-in-use':
        return 'Ya existe una cuenta con este correo.';
      case 'user-not-found':
        return 'No se encontró una cuenta con este correo.';
      case 'wrong-password':
        return 'Contraseña incorrecta.';
      case 'invalid-email':
        return 'Correo electrónico inválido.';
      case 'user-disabled':
        return 'Esta cuenta ha sido deshabilitada.';
      case 'too-many-requests':
        return 'Demasiados intentos. Intenta de nuevo más tarde.';
      case 'operation-not-allowed':
        return 'Este método de inicio de sesión no está habilitado.';
      default:
        return 'Error de autenticación: $code';
    }
  }
}

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ===== USUARIOS =====
  Future<UserModel?> getUser(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    if (doc.exists) {
      return UserModel.fromMap(doc.data()!);
    }
    return null;
  }

  // ===== PERFIL INFANTIL =====
  // Crear perfil infantil
  Future<void> createChild(ChildModel child) async {
    await _firestore
        .collection('children')
        .doc(child.childId)
        .set(child.toMap());
  }

  // Obtener perfiles infantiles de un apoderado
  Stream<List<ChildModel>> getChildrenByApoderado(String apoderadoUid) {
    return _firestore
        .collection('children')
        .where('apoderadoUid', isEqualTo: apoderadoUid)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => ChildModel.fromMap(doc.data()))
              .toList();
        });
  }

  // Obtener un perfil infantil por ID
  Future<ChildModel?> getChild(String childId) async {
    final doc = await _firestore.collection('children').doc(childId).get();
    if (doc.exists) {
      return ChildModel.fromMap(doc.data()!);
    }
    return null;
  }

  // Actualizar perfil infantil
  Future<void> updateChild(ChildModel child) async {
    await _firestore
        .collection('children')
        .doc(child.childId)
        .update(child.toMap());
  }

  // ===== SESIONES DE CEPILLADO =====
  // Crear sesión de cepillado
  Future<void> createSession(BrushingSessionModel session) async {
    await _firestore
        .collection('brushing_sessions')
        .doc(session.sessionId)
        .set(session.toMap());
  }

  // Obtener sesiones de un niño (ordenadas por fecha descendente)
  Stream<List<BrushingSessionModel>> getSessionsByChild(String childId) {
    return _firestore
        .collection('brushing_sessions')
        .where('childId', isEqualTo: childId)
        .orderBy('fecha', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => BrushingSessionModel.fromMap(doc.data()))
              .toList();
        });
  }

  // Sesiones de un niño pertenecientes al apoderado autenticado.
  // Incluir apoderadoUid es necesario para cumplir las Security Rules.
  Stream<List<BrushingSessionModel>> getSessionsByChildAndApoderado(
    String childId,
    String apoderadoUid,
  ) {
    return _firestore
        .collection('brushing_sessions')
        .where('childId', isEqualTo: childId)
        .where('apoderadoUid', isEqualTo: apoderadoUid)
        .snapshots()
        .map((snapshot) {
      final sessions = snapshot.docs
          .map((doc) => BrushingSessionModel.fromMap(doc.data()))
          .toList();
      sessions.sort((a, b) => b.fecha.compareTo(a.fecha));
      return sessions;
    });
  }

  // Actualizar sesión de cepillado
  Future<void> updateSession(BrushingSessionModel session) async {
    await _firestore
        .collection('brushing_sessions')
        .doc(session.sessionId)
        .update(session.toMap());
  }
}
