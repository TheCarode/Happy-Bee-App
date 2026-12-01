class ChildModel {
  final String childId;
  final String apoderadoUid;
  final String nombre;
  final int edad;
  final String? avatarUrl;

  ChildModel({
    required this.childId,
    required this.apoderadoUid,
    required this.nombre,
    required this.edad,
    this.avatarUrl,
  });

  factory ChildModel.fromMap(Map<String, dynamic> map) {
    return ChildModel(
      childId: map['childId'] ?? '',
      apoderadoUid: map['apoderadoUid'] ?? '',
      nombre: map['nombre'] ?? '',
      edad: map['edad'] ?? 0,
      avatarUrl: map['avatarUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'childId': childId,
      'apoderadoUid': apoderadoUid,
      'nombre': nombre,
      'edad': edad,
      'avatarUrl': avatarUrl,
    };
  }

  ChildModel copyWith({
    String? childId,
    String? apoderadoUid,
    String? nombre,
    int? edad,
    String? avatarUrl,
  }) {
    return ChildModel(
      childId: childId ?? this.childId,
      apoderadoUid: apoderadoUid ?? this.apoderadoUid,
      nombre: nombre ?? this.nombre,
      edad: edad ?? this.edad,
      avatarUrl: avatarUrl ?? this.avatarUrl,
    );
  }
}
