import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../theme/app_theme.dart';
import '../../providers/app_providers.dart';
import '../../models/child_model.dart';

class ParentDashboardScreen extends StatefulWidget {
  const ParentDashboardScreen({super.key});

  @override
  State<ParentDashboardScreen> createState() => _ParentDashboardScreenState();
}

class _ParentDashboardScreenState extends State<ParentDashboardScreen> {
  final DateFormat _dateFormat = DateFormat('dd/MM/yyyy HH:mm');

  Future<void> _cerrarSesion() async {
    await Provider.of<AuthProvider>(context, listen: false).logout();
    if (!mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HappyBeeColors.cremaSuave,
      appBar: AppBar(
        title: const Text('Panel del Apoderado'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _cerrarSesion,
          ),
        ],
      ),
      body: Consumer<AuthProvider>(
        builder: (context, auth, child) {
          if (auth.user == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return StreamBuilder<List<ChildModel>>(
            stream: Provider.of<ChildProvider>(context, listen: false)
                .children
                .isNotEmpty
                ? null
                : null,
            builder: (context, snapshot) {
              return _buildDashboard(auth.user!);
            },
          );
        },
      ),
    );
  }

  Widget _buildDashboard(dynamic currentUser) {
    return Column(
      children: [
        // Estadísticas rápidas
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: HappyBeeColors.azulPrincipal,
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
          ),
          child: Column(
            children: [
              Text(
                'Hola, Apoderado',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'Seguimiento de higiene bucal de tus hijos',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: HappyBeeColors.amarilloHappyBee,
                    ),
              ),
            ],
          ),
        ),

        Expanded(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: HappyBeeColors.amarilloHappyBee,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: const Icon(
                    Icons.dashboard,
                    size: 50,
                    color: HappyBeeColors.negroFranjas,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Panel de Seguimiento',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  'Aquí podrás ver los perfiles de tus hijos y el historial de cepillados.',
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: () =>
                        Navigator.pushNamed(context, '/child-profile'),
                    icon: const Icon(Icons.person_add),
                    label: const Text('Agregar perfil infantil'),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.logout),
                    label: const Text('Cerrar sesión'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
