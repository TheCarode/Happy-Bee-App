import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import '../../theme/app_theme.dart';
import '../../providers/app_providers.dart';
import '../../services/camera_service.dart';
import '../../services/storage_service.dart';
import '../../models/child_model.dart';
import 'package:uuid/uuid.dart';

class BrushingSessionScreen extends StatefulWidget {
  final ChildModel? child;

  const BrushingSessionScreen({super.key, this.child});

  @override
  State<BrushingSessionScreen> createState() => _BrushingSessionScreenState();
}

class _BrushingSessionScreenState extends State<BrushingSessionScreen> {
  final CameraService _cameraService = CameraService();
  final StorageService _storageService = StorageService();

  int _secondsRemaining = 120; // 2 minutos
  bool _isSessionActive = false;
  bool _isPaused = false;
  bool _cameraInitialized = false;
  final bool _showCamera = false;
  bool _evidenceCaptured = false;
  String? _evidenceImagePath;
  String? _evidenceUrl;
  String _estadoEvidencia = 'pendiente';
  final List<String> _zonasCepillado = [
    'Zone superior derecha',
    'Zone superior izquierda',
    'Zone inferior derecha',
    'Zone inferior izquierda',
  ];

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    final success = await _cameraService.initializeCamera();
    if (success && mounted) {
      setState(() => _cameraInitialized = true);
    }
  }

  void _startSession() {
    setState(() {
      _isSessionActive = true;
      _isPaused = false;
      _secondsRemaining = 120;
      _evidenceCaptured = false;
      _evidenceImagePath = null;
      _evidenceUrl = null;
      _estadoEvidencia = 'pendiente';
    });
  }

  void _pauseResumeSession() {
    setState(() {
      _isPaused = !_isPaused;
    });
  }

  void _endSession() {
    setState(() {
      _isSessionActive = false;
    });
    _guardarSesion();
  }

  Future<void> _guardarSesion() async {
    final sessionProvider = Provider.of<BrushingSessionProvider>(context, listen: false);
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    final duracion = 120 - _secondsRemaining;
    final estado = duracion >= 120 ? 'completada' : 'incompleta';

    final sessionId = const Uuid().v4();

    // Subir evidencia si existe
    if (_evidenceImagePath != null) {
      final file = File(_evidenceImagePath!);
      final url = await _storageService.uploadEvidence(
        sessionId: sessionId,
        childId: widget.child?.childId ?? '',
        imageFile: file,
      );
      if (url != null) {
        _evidenceUrl = url;
        _estadoEvidencia = 'capturada';
      } else {
        _estadoEvidencia = 'no_disponible';
      }
    } else {
      _estadoEvidencia = 'no_disponible';
    }

    await sessionProvider.createSession(
      sessionId: sessionId,
      childId: widget.child?.childId ?? '',
      apoderadoUid: authProvider.user?.uid ?? '',
      duracion: duracion,
      estado: estado,
      evidenciaUrl: _evidenceUrl,
      estadoEvidencia: _estadoEvidencia,
    );

    if (mounted) {
      Navigator.pop(context);
    }
  }

  Future<void> _capturarEvidencia() async {
    if (!_cameraInitialized) return;

    final photo = await _cameraService.takePicture();
    if (photo != null && mounted) {
      setState(() {
        _evidenceImagePath = photo.path;
        _evidenceCaptured = true;
        _estadoEvidencia = 'capturada';
      });
    }
  }

  String _getZonaActual() {
    if (!_isSessionActive) return '';
    final tiempoTranscurrido = 120 - _secondsRemaining;
    final zonaIndex = (tiempoTranscurrido / 30).floor();
    return zonaIndex < _zonasCepillado.length
        ? _zonasCepillado[zonaIndex]
        : _zonasCepillado.last;
  }

  @override
  void dispose() {
    _cameraService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HappyBeeColors.cremaSuave,
      appBar: AppBar(
        title: Text('Cepillado - ${widget.child?.nombre ?? 'niño'}'),
        automaticallyImplyLeading: _isSessionActive ? false : true,
      ),
      body: _isSessionActive ? _buildSesionActiva() : _buildInicioSesion(),
    );
  }

  Widget _buildInicioSesion() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: HappyBeeColors.amarilloHappyBee,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Icon(
                Icons.local_florist,
                size: 60,
                color: HappyBeeColors.negroFranjas,
              ),
            ),
            const SizedBox(height: 32),
            Text(
              'Sesión de Cepillado',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              'Hola ${widget.child?.nombre ?? 'niño'}, ¿listo para cepillarte los dientes?',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Text(
              'La sesión durará aproximadamente 2 minutos. '
              'Durante el cepillado se tomará una foto con la cámara como evidencia.',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                onPressed: _cameraInitialized ? _startSession : null,
                icon: const Icon(Icons.play_arrow),
                label: const Text('Iniciar cepillado'),
              ),
            ),
            if (!_cameraInitialized) ...[
              const SizedBox(height: 16),
              const Text(
                'Cargando cámara...',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSesionActiva() {
    final zonaActual = _getZonaActual();

    return Column(
      children: [
        // Temporizador y zona
        Container(
          color: HappyBeeColors.azulPrincipal,
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Tiempo restante',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: _pauseResumeSession,
                    child: Text(
                      _isPaused ? 'Reanudar' : 'Pausar',
                      style: const TextStyle(color: HappyBeeColors.amarilloHappyBee),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                '${(_secondsRemaining ~/ 60).toString().padLeft(2, '0')}:${(_secondsRemaining % 60).toString().padLeft(2, '0')}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 64,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'monospace',
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: HappyBeeColors.amarilloHappyBee,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  zonaActual.isNotEmpty ? 'Zona: $zonaActual' : '',
                  style: const TextStyle(
                    color: HappyBeeColors.negroFranjas,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),

        // Cámara o guía visual
        Expanded(
          child: _showCamera && _cameraInitialized
              ? _buildCamaraPreview()
              : _buildGuiaVisual(),
        ),

        // Botones inferiores
        Container(
          padding: const EdgeInsets.all(24),
          color: HappyBeeColors.cremaSuave,
          child: Column(
            children: [
              if (!_evidenceCaptured && _secondsRemaining < 60)
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: OutlinedButton.icon(
                    onPressed: _capturarEvidencia,
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('Tomar foto de evidencia'),
                  ),
                ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: _endSession,
                  icon: const Icon(Icons.stop),
                  label: const Text('Finalizar sesión'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGuiaVisual() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.local_florist,
            size: 100,
            color: HappyBeeColors.amarilloHappyBee,
          ),
          const SizedBox(height: 24),
          Text(
            'Cepillando...',
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  color: HappyBeeColors.azulPrincipal,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: HappyBeeColors.azulCasiBlanco,
              borderRadius: BorderRadius.circular(100),
              border: Border.all(
                color: HappyBeeColors.azulPrincipal,
                width: 4,
              ),
            ),
            child: Icon(
              Icons.brush,
              size: 80,
              color: HappyBeeColors.azulMedio,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Movimiento de barrido suave de arriba hacia abajo',
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Recuerda cepillar todas las zonas de la boca',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: HappyBeeColors.azulMedio,
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildCamaraPreview() {
    if (_cameraService.controller == null || !_cameraInitialized) {
      return const Center(child: CircularProgressIndicator());
    }

    return CameraPreview(_cameraService.controller!);
  }
}
