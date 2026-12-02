import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../../models/child_model.dart';
import '../../providers/app_providers.dart';
import '../../services/camera_service.dart';
import '../../services/storage_service.dart';
import '../../theme/app_theme.dart';

class BrushingSessionScreen extends StatefulWidget {
  final ChildModel? child;

  const BrushingSessionScreen({super.key, this.child});

  @override
  State<BrushingSessionScreen> createState() => _BrushingSessionScreenState();
}

class _BrushingSessionScreenState extends State<BrushingSessionScreen>
    with SingleTickerProviderStateMixin {
  final CameraService _cameraService = CameraService();
  final StorageService _storageService = StorageService();

  static const int _duracionTotal = 120; // 2 minutos (RF-06)

  int _secondsRemaining = _duracionTotal;
  bool _isSessionActive = false;
  bool _isFinalizing = false;
  bool _cameraInitialized = false;
  bool _permissionDenied = false;
  String? _cameraError;
  bool _evidenceCaptured = false;
  String? _evidenceImagePath;
  String? _evidenceUrl;
  String _estadoEvidencia = 'pendiente';

  Timer? _timer;
  Timer? _captureTimer;
  late final AnimationController _sweepController;

  // RF-07: orientación por zonas + movimiento de barrido
  final List<Map<String, String>> _zonas = [
    {
      'nombre': 'Zona superior derecha',
      'instruccion': 'Cepilla los dientes de arriba a la derecha con movimientos suaves de barrido.',
    },
    {
      'nombre': 'Zona superior izquierda',
      'instruccion': 'Ahora los dientes de arriba a la izquierda. Barrido suave, sin frotar fuerte.',
    },
    {
      'nombre': 'Zona inferior derecha',
      'instruccion': 'Cepilla los dientes de abajo a la derecha con pequeños movimientos de barrido.',
    },
    {
      'nombre': 'Zona inferior izquierda',
      'instruccion': 'Termina con los dientes de abajo a la izquierda. ¡Muy bien!',
    },
  ];

  @override
  void initState() {
    super.initState();
    _sweepController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    WidgetsBinding.instance.addPostFrameCallback((_) => _mostrarDialogoPermiso());
  }

  @override
  void dispose() {
    _timer?.cancel();
    _captureTimer?.cancel();
    _sweepController.dispose();
    _cameraService.dispose();
    super.dispose();
  }

  Future<void> _mostrarDialogoPermiso() async {
    if (!mounted) return;
    final aceptar = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Cepillado con cámara'),
        content: const Text(
          'Usaremos la cámara frontal para acompañarte durante el cepillado. '
          'Se tomará una foto sorpresa como evidencia. Si no das permiso, '
          'podrás cepillarte igual y la sesión se guardará sin foto.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Permitir'),
          ),
        ],
      ),
    );
    if (!mounted) return;
    if (aceptar != true) {
      Navigator.pop(context);
      return;
    }
    await _prepararCamara();
  }

  Future<void> _prepararCamara() async {
    final status = await Permission.camera.request();
    bool inicializada = false;
    String? error;

    if (status.isGranted) {
      error = await _cameraService.initializeSelfieCamera();
      inicializada = error == null;
    } else {
      error = 'Permiso de cámara denegado.';
    }

    if (!mounted) return;
    setState(() {
      _cameraInitialized = inicializada;
      _permissionDenied = !status.isGranted;
      _cameraError = error;
      _estadoEvidencia = status.isGranted ? 'pendiente' : 'denegado';
    });

    // RF-08: si la cámara falla o el permiso se niega, la sesión continúa sin evidencia
    _iniciarSesion();

    // Si se reintentó durante una sesión activa, programamos la foto aleatoria
    if (_cameraInitialized && _isSessionActive && _captureTimer == null) {
      final segundosAleatorios = 15 + Random().nextInt(80);
      _captureTimer = Timer(
        Duration(seconds: segundosAleatorios),
        _capturarEvidencia,
      );
    }
  }

  void _iniciarSesion() {
    if (_isSessionActive || _isFinalizing) return;
    setState(() {
      _isSessionActive = true;
      _secondsRemaining = _duracionTotal;
      _evidenceCaptured = false;
      _evidenceImagePath = null;
      _evidenceUrl = null;
      if (!_permissionDenied) _estadoEvidencia = 'pendiente';
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_isFinalizing) return;
      if (_secondsRemaining <= 1) {
        _secondsRemaining = 0;
        _finalizarSesion();
      } else {
        setState(() => _secondsRemaining--);
      }
    });

    // RF-08: captura aleatoria, solo durante una sesión activa
    if (_cameraInitialized) {
      final segundosAleatorios = 15 + Random().nextInt(80);
      _captureTimer = Timer(
        Duration(seconds: segundosAleatorios),
        _capturarEvidencia,
      );
    }
  }

  Future<void> _capturarEvidencia() async {
    if (!_isSessionActive || _isFinalizing || !_cameraInitialized) return;
    if (_evidenceCaptured) return;

    final photo = await _cameraService.takePicture();
    if (!mounted || photo == null) return;

    setState(() {
      _evidenceImagePath = photo.path;
      _evidenceCaptured = true;
      _estadoEvidencia = 'capturada';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('¡Foto sorpresa capturada! 🐝'),
        backgroundColor: HappyBeeColors.azulMedio,
      ),
    );
  }

  int get _zonaActual {
    final transcurrido = _duracionTotal - _secondsRemaining;
    return (transcurrido / 30).floor().clamp(0, _zonas.length - 1);
  }

  Future<void> _finalizarSesion() async {
    if (_isFinalizing) return; // evitar duplicar la sesión
    _isFinalizing = true;
    _timer?.cancel();
    _captureTimer?.cancel();
    if (mounted) setState(() => _isSessionActive = false);

    final childId = widget.child?.childId ?? '';
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final sessionProvider =
        Provider.of<BrushingSessionProvider>(context, listen: false);
    final apoderadoUid = authProvider.user?.uid ?? '';
    final sessionId = const Uuid().v4();

    if (_evidenceImagePath != null) {
      final url = await _storageService.uploadEvidence(
        sessionId: sessionId,
        childId: childId,
        imageFile: File(_evidenceImagePath!),
      );
      _evidenceUrl = url;
      _estadoEvidencia = url != null ? 'capturada' : 'no_disponible';
    } else if (_estadoEvidencia == 'pendiente') {
      _estadoEvidencia = 'no_disponible';
    }

    // RF-05: guardar fecha, hora, duración, estado y perfil asociado
    await sessionProvider.createSession(
      sessionId: sessionId,
      childId: childId,
      apoderadoUid: apoderadoUid,
      duracion: _duracionTotal,
      estado: 'completada',
      evidenciaUrl: _evidenceUrl,
      estadoEvidencia: _estadoEvidencia,
    );

    if (!mounted) return;
    await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('¡Sesión completada!'),
        content: Text(
          _estadoEvidencia == 'capturada'
              ? 'Terminaste tu cepillado y se guardó la evidencia. ¡Sigue así!'
              : 'Terminaste tu cepillado. La sesión se guardó sin evidencia fotográfica.',
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Listo'),
          ),
        ],
      ),
    );
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final zona = _zonas[_zonaActual];

    return Scaffold(
      backgroundColor: HappyBeeColors.cremaSuave,
      appBar: AppBar(
        title: Text('Cepillado - ${widget.child?.nombre ?? 'niño'}'),
        automaticallyImplyLeading: false,
      ),
      body: Stack(
        children: [
          // Cámara frontal activa durante la sesión (vista espejo)
          Positioned.fill(
            child: Container(
              color: Colors.black,
              child: _cameraInitialized && _cameraService.controller != null
                  ? Transform.scale(
                      scaleX: -1,
                      child: CameraPreview(_cameraService.controller!),
                    )
                  : const Center(
                      child: Icon(Icons.face, size: 120, color: Colors.white54),
                    ),
            ),
          ),

          // Etiqueta para identificar el área de vista previa
          Positioned(
            top: 16,
            left: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: HappyBeeColors.cremaSuave,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                'Vista previa · cámara frontal',
                style: TextStyle(
                  color: HappyBeeColors.azulPrincipal,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // Contador pequeño con el color de fondo de la app
          Positioned(
            top: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: HappyBeeColors.cremaSuave,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${(_secondsRemaining ~/ 60).toString().padLeft(2, '0')}:'
                '${(_secondsRemaining % 60).toString().padLeft(2, '0')}',
                style: const TextStyle(
                  color: HappyBeeColors.azulPrincipal,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          if (!_cameraInitialized)
            Positioned(
              top: 62,
              left: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: HappyBeeColors.cremaSuave,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      _cameraError ??
                          'No se pudo iniciar la cámara. La sesión se guardará sin evidencia.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: HappyBeeColors.azulPrincipal,
                        fontSize: 13,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: _prepararCamara,
                      icon: const Icon(Icons.refresh, size: 18),
                      label: const Text('Reintentar cámara'),
                    ),
                  ],
                ),
              ),
            ),

          // Guía visual para niños (RF-06 / RF-07)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: HappyBeeColors.azulPrincipal.withValues(alpha: 0.92),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    zona['nombre']!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    zona['instruccion']!,
                    style: const TextStyle(color: Colors.white, fontSize: 15),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 56,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            6,
                            (_) => Container(
                              width: 26,
                              height: 42,
                              margin: const EdgeInsets.symmetric(horizontal: 2),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(10),
                                  bottom: Radius.circular(14),
                                ),
                              ),
                            ),
                          ),
                        ),
                        SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(-1.3, 0),
                            end: const Offset(1.3, 0),
                          ).animate(_sweepController),
                          child: const Icon(
                            Icons.brush,
                            color: HappyBeeColors.amarilloHappyBee,
                            size: 34,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Movimiento de barrido suave',
                    style: TextStyle(
                      color: HappyBeeColors.amarilloHappyBee,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
