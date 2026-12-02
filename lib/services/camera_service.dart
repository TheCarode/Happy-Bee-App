import 'package:camera/camera.dart';

class CameraService {
  CameraController? _controller;
  List<CameraDescription> _cameras = [];
  bool _isInitialized = false;

  // Obtener cámaras disponibles
  Future<List<CameraDescription>> getAvailableCameras() async {
    _cameras = await availableCameras();
    return _cameras;
  }

  // Inicializar cámara frontal (selfie) para la sesión de cepillado.
  // Devuelve el mensaje de error si falla, o null si todo salió bien.
  Future<String?> initializeSelfieCamera() async {
    try {
      if (_cameras.isEmpty) {
        await getAvailableCameras();
      }
      if (_cameras.isEmpty) return 'No hay cámaras disponibles en el dispositivo.';

      final front = _cameras.firstWhere(
        (camera) => camera.lensDirection == CameraLensDirection.front,
        orElse: () => _cameras.first,
      );

      _controller = CameraController(
        front,
        ResolutionPreset.medium,
        enableAudio: false,
      );
      await _controller!.initialize();
      _isInitialized = true;
      return null;
    } on CameraException catch (e) {
      _controller = null;
      _isInitialized = false;
      return e.description ?? e.code;
    } catch (e) {
      return e.toString();
    }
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
    if (_controller == null || !_isInitialized) return null;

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
