import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/child_model.dart';

/// Pantalla de inicio del cepillado.
class BrushingStartScreen extends StatelessWidget {
  final ChildModel? child;

  const BrushingStartScreen({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HappyBeeColors.cremaSuave,
      appBar: AppBar(
        title: const Text('Cepillado'),
        backgroundColor: HappyBeeColors.azulPrincipal,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Texto de bienvenida arriba
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
              child: Text(
                '¿Listo para cepillarte, ${child?.nombre ?? 'niño'}?',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: HappyBeeColors.azulPrincipal,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 24),

            // Botón para iniciar la sesión
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.pushNamed(
                    context,
                    '/brushing-session',
                    arguments: child,
                  ),
                  icon: Transform.rotate(
                    angle: -0.785398,
                    child: const Icon(Icons.brush),
                  ),
                  label: const Text('Cepillarse'),
                ),
              ),
            ),

            const Spacer(),

            // Imagen de marca con los cepillos
            Image.asset(
              'assets/icon/happybee2.png',
              height: 240,
              width: double.infinity,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}
