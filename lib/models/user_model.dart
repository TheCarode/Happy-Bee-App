class UserModel {
  final String uid;
  final String email;
  final String nombre;
  final String rol; // "apoderado"

  UserModel({
    required this.uid,
    required this.email,
    required this.nombre,
    required this.rol,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      nombre: map['nombre'] ?? '',
      rol: map['rol'] ?? 'apoderado',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'nombre': nombre,
      'rol': rol,
    };
  }
}
