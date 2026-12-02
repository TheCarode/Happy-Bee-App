import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/child_model.dart';

/// Pantalla de inicio del cepillado.
/// La racha superior es solo visual por ahora: se conectará al sistema de sesiones.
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
            // Contador de racha (solo visual, sin lógica aún)
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                decoration: BoxDecoration(
                  color: HappyBeeColors.azulPrincipal,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.local_fire_department,
                      color: HappyBeeColors.amarilloHappyBee,
                      size: 40,
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '0 días',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Racha de cepillados',
                            style: TextStyle(
                              color: HappyBeeColors.amarilloHappyBee,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const Spacer(),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                '¿Listo para cepillarte, ${child?.nombre ?? 'niño'}?',
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 24),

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

            const SizedBox(height: 16),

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
