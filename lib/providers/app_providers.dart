import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';
import '../models/child_model.dart';
import '../models/brushing_session_model.dart';
import '../services/firebase_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  final FirestoreService _firestoreService = FirestoreService();

  UserModel? _user;
  bool _isLoading = false;
  String? _error;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _user != null;
  String? get error => _error;

  // Escuchar cambios de autenticación
  Stream<UserModel?> get authStream =>
      FirebaseAuth.instance.authStateChanges().asyncMap((firebaseUser) async {
        if (firebaseUser == null) {
          _user = null;
          notifyListeners();
          return null;
        }
        final userModel = await _firestoreService.getUser(firebaseUser.uid);
        _user = userModel;
        notifyListeners();
        return userModel;
      });

  // Restaurar la sesión guardada por Firebase al volver a abrir la app
  Future<void> restoreSession() async {
    final firebaseUser = _authService.currentUser;
    if (firebaseUser == null) {
      _user = null;
      notifyListeners();
      return;
    }
    _user = await _firestoreService.getUser(firebaseUser.uid) ??
        UserModel(
          uid: firebaseUser.uid,
          email: firebaseUser.email ?? '',
          nombre: '',
          rol: 'apoderado',
        );
    notifyListeners();
  }

  Future<void> register({
    required String email,
    required String password,
    required String nombre,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _user = await _authService.register(
        email: email,
        password: password,
        nombre: nombre,
      );
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _user = await _authService.login(
        email: email,
        password: password,
      );
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();

    try {
      await _authService.logout();
      _user = null;
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}

class ChildProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  List<ChildModel> _children = [];
  ChildModel? _selectedChild;
  bool _isLoading = false;
  String? _error;

  List<ChildModel> get children => _children;
  ChildModel? get selectedChild => _selectedChild;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> createChild({
    required String childId,
    required String apoderadoUid,
    required String nombre,
    required int edad,
    String? avatarUrl,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final child = ChildModel(
        childId: childId,
        apoderadoUid: apoderadoUid,
        nombre: nombre,
        edad: edad,
        avatarUrl: avatarUrl,
      );
      await _firestoreService.createChild(child);
      _children.add(child);
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateChild(ChildModel child) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _firestoreService.updateChild(child);
      final index = _children.indexWhere((c) => c.childId == child.childId);
      if (index != -1) {
        _children[index] = child;
      }
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void selectChild(ChildModel? child) {
    _selectedChild = child;
    notifyListeners();
  }

  void setChildren(List<ChildModel> children) {
    _children = children;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}

class BrushingSessionProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  List<BrushingSessionModel> _sessions = [];
  bool _isLoading = false;
  String? _error;

  List<BrushingSessionModel> get sessions => _sessions;
  bool get isLoading => _isLoading;
  String? get error => _error;

  void setSessions(List<BrushingSessionModel> sessions) {
    _sessions = sessions;
    notifyListeners();
  }

  Future<void> createSession({
    required String sessionId,
    required String childId,
    required String apoderadoUid,
    required int duracion,
    required String estado,
    String? evidenciaUrl,
    required String estadoEvidencia,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final session = BrushingSessionModel(
        sessionId: sessionId,
        childId: childId,
        apoderadoUid: apoderadoUid,
        fecha: DateTime.now(),
        duracion: duracion,
        estado: estado,
        evidenciaUrl: evidenciaUrl,
        estadoEvidencia: estadoEvidencia,
      );
      await _firestoreService.createSession(session);
      _sessions.insert(0, session);
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateSession(BrushingSessionModel session) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _firestoreService.updateSession(session);
      final index = _sessions.indexWhere((s) => s.sessionId == session.sessionId);
      if (index != -1) {
        _sessions[index] = session;
      }
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
