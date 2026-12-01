import 'package:camera/camera.dart';
import 'dart:io';

class CameraService {
  CameraController? _controller;
  List<CameraDescription> _cameras = [];
  bool _isInitialized = false;

  // Obtener cámaras disponibles
  Future<List<CameraDescription>> getAvailableCameras() async {
    _cameras = await availableCameras();
    return _cameras;
  }

  // Inicializar cámara (por defecto la trasera)
  Future<bool> initializeCamera({int cameraIndex = 0}) async {
    if (_cameras.isEmpty) {
      await getAvailableCameras();
    }

    if (_cameras.isEmpty) return false;

    _controller = CameraController(
      _cameras[cameraIndex],
      ResolutionPreset.medium,
      enableAudio: false,
    );

    await _controller!.initialize();
    _isInitialized = true;
    return true;
  }

  // Tomar foto
  Future<XFile?> takePicture() async {
    if (_controller == null || !_isInitialized!) return null;

    try {
      final photo = await _controller!.takePicture();
      return photo;
    } catch (e) {
      return null;
    }
  }

  // Disponer cámara
  void dispose() {
    _controller?.dispose();
    _controller = null;
    _isInitialized = false;
  }

  CameraController? get controller => _controller;
  bool get isInitialized => _isInitialized;
}
