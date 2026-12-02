import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../providers/app_providers.dart';
import '../../models/child_model.dart';
import '../../services/firebase_service.dart';

class ParentDashboardScreen extends StatefulWidget {
  const ParentDashboardScreen({super.key});

  @override
  State<ParentDashboardScreen> createState() => _ParentDashboardScreenState();
}

class _ParentDashboardScreenState extends State<ParentDashboardScreen> {
  final FirestoreService _firestoreService = FirestoreService();

  Future<void> _cerrarSesion() async {
    await Provider.of<AuthProvider>(context, listen: false).logout();
    if (!mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
  }

  void _mostrarOpciones(ChildModel child) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${child.nombre} · ${child.edad} años',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: HappyBeeColors.azulPrincipal,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(
                      context,
                      '/brushing-start',
                      arguments: child,
                    );
                  },
                  icon: const Icon(Icons.brush),
                  label: const Text('Iniciar cepillado'),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(
                      context,
                      '/brushing-history',
                      arguments: child,
                    );
                  },
                  icon: const Icon(Icons.calendar_month),
                  label: const Text('Ver Seguimiento del cepillado'),
                ),
              ),
            ],
          ),
        );
      },
    );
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

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Cabecera azul
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  color: HappyBeeColors.azulPrincipal,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: const Column(
                  children: [
                    Text(
                      'Hola, Apoderado',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Seguimiento de higiene bucal de tus hijos',
                      style: TextStyle(
                        fontSize: 14,
                        color: HappyBeeColors.amarilloHappyBee,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              // Título y descripción justo debajo del cuadro azul
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
                child: Column(
                  children: [
                    Text(
                      'Panel de Seguimiento',
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Aquí podrás ver los perfiles de tus hijos y el historial de cepillados.',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              // Perfiles infantiles asociados al apoderado
              Expanded(
                child: StreamBuilder<List<ChildModel>>(
                  stream: _firestoreService
                      .getChildrenByApoderado(auth.user!.uid),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                    if (snapshot.hasError) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            'No se pudieron cargar los perfiles: ${snapshot.error}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: HappyBeeColors.azulPrincipal,
                            ),
                          ),
                        ),
                      );
                    }

                    final children = snapshot.data ?? [];

                    return SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 16),
                          if (children.isEmpty)
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              child: Text(
                                'Aún no hay perfiles infantiles registrados.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: HappyBeeColors.azulPrincipal,
                                ),
                              ),
                            )
                          else
                            ...children.map(_buildChildCard),
                          const SizedBox(height: 24),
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
                        ],
                      ),
                    );
                  },
                ),
              ),

              // Cerrar sesión al final de la pantalla
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: OutlinedButton.icon(
                    onPressed: _cerrarSesion,
                    icon: const Icon(Icons.logout),
                    label: const Text('Cerrar sesión'),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildChildCard(ChildModel child) {
    final bool tieneAvatar =
        child.avatarUrl != null && child.avatarUrl!.isNotEmpty;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        onTap: () => _mostrarOpciones(child),
        leading: CircleAvatar(
          radius: 28,
          backgroundColor: HappyBeeColors.amarilloHappyBee,
          backgroundImage:
              tieneAvatar ? NetworkImage(child.avatarUrl!) : null,
          child: tieneAvatar
              ? null
              : const Icon(
                  Icons.child_care,
                  size: 30,
                  color: HappyBeeColors.negroFranjas,
                ),
        ),
        title: Text(
          child.nombre,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: HappyBeeColors.azulPrincipal,
          ),
        ),
        subtitle: Text(
          '${child.edad} años',
          style: const TextStyle(color: HappyBeeColors.azulMedio),
        ),
      ),
    );
  }
}
