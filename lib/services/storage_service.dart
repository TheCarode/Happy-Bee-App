import 'package:firebase_storage/firebase_storage.dart';
import 'dart:io';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // Subir foto de evidencia de cepillado
  Future<String?> uploadEvidence({
    required String sessionId,
    required String childId,
    required File imageFile,
  }) async {
    try {
      final ref = _storage
          .ref()
          .child('evidences')
          .child(childId)
          .child('$sessionId.jpg');

      await ref.putFile(imageFile);
      final downloadUrl = await ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      return null;
    }
  }

  // Subir avatar del niño
  Future<String?> uploadAvatar({
    required String childId,
    required File imageFile,
  }) async {
    try {
      final ref = _storage
          .ref()
          .child('avatars')
          .child('$childId.jpg');

      await ref.putFile(imageFile);
      final downloadUrl = await ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      return null;
    }
  }

  // Eliminar archivo
  Future<void> deleteFile(String url) async {
    try {
      final ref = _storage.refFromURL(url);
      await ref.delete();
    } catch (e) {
      // Ignorar errores de eliminación
    }
  }
}
