import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HappyBeeColors.cremaSuave,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cabecera con fondo azul: icono, nombre y eslogan conservan sus colores
          Container(
            width: double.infinity,
            color: HappyBeeColors.azulPrincipal,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.only(
                  top: 16,
                  left: 20,
                  right: 20,
                  bottom: 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Image.asset(
                          'assets/icon/happybee.png',
                          width: 72,
                          height: 72,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(width: 14),
                        const Text(
                          'HappyBee',
                          style: TextStyle(
                            color: HappyBeeColors.amarilloHappyBee,
                            fontSize: 34,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Sonrisas saludables, niños felices',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: HappyBeeColors.amarilloHappyBee,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Resto de la pantalla con fondo crema y botones centrados
          Expanded(
            child: SafeArea(
              top: false,
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton.icon(
                          onPressed: () => Navigator.pushNamed(context, '/login'),
                          icon: const Icon(Icons.login),
                          label: const Text('Iniciar sesión'),
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: OutlinedButton.icon(
                          onPressed: () => Navigator.pushNamed(context, '/register'),
                          icon: const Icon(Icons.person_add),
                          label: const Text('Crear cuenta'),
                        ),
                      ),
                      const SizedBox(height: 32),
                      const Text(
                        'App para ayudar a niños de 7 a 12 años a crear hábitos de higiene bucal, '
                        'con seguimiento para sus apoderados.',
                        style: TextStyle(
                          fontSize: 14,
                          color: HappyBeeColors.azulPrincipal,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
