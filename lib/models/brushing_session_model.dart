class BrushingSessionModel {
  final String sessionId;
  final String childId;
  final String apoderadoUid;
  final DateTime fecha;
  final int duracion; // en segundos
  final String estado; // "completada", "incompleta", "sin_evidencia"
  final String? evidenciaUrl;
  final String estadoEvidencia; // "capturada", "pendiente", "no_disponible", "denegado"

  BrushingSessionModel({
    required this.sessionId,
    required this.childId,
    required this.apoderadoUid,
    required this.fecha,
    required this.duracion,
    required this.estado,
    this.evidenciaUrl,
    required this.estadoEvidencia,
  });

  factory BrushingSessionModel.fromMap(Map<String, dynamic> map) {
    return BrushingSessionModel(
      sessionId: map['sessionId'] ?? '',
      childId: map['childId'] ?? '',
      apoderadoUid: map['apoderadoUid'] ?? '',
      fecha: map['fecha'] != null
          ? DateTime.parse(map['fecha'])
          : DateTime.now(),
      duracion: map['duracion'] ?? 0,
      estado: map['estado'] ?? 'incompleta',
      evidenciaUrl: map['evidenciaUrl'],
      estadoEvidencia: map['estadoEvidencia'] ?? 'pendiente',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'sessionId': sessionId,
      'childId': childId,
      'apoderadoUid': apoderadoUid,
      'fecha': fecha.toIso8601String(),
      'duracion': duracion,
      'estado': estado,
      'evidenciaUrl': evidenciaUrl,
      'estadoEvidencia': estadoEvidencia,
    };
  }
}
