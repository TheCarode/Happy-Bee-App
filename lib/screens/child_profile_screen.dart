import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../theme/app_theme.dart';
import '../../providers/app_providers.dart';
import '../../models/child_model.dart';

class ChildProfileScreen extends StatefulWidget {
  final ChildModel? childToEdit;

  const ChildProfileScreen({super.key, this.childToEdit});

  @override
  State<ChildProfileScreen> createState() => _ChildProfileScreenState();
}

class _ChildProfileScreenState extends State<ChildProfileScreen> {
  final _nombreController = TextEditingController();
  final _edadController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String? _childId;

  @override
  void initState() {
    super.initState();
    if (widget.childToEdit != null) {
      _childId = widget.childToEdit!.childId;
      _nombreController.text = widget.childToEdit!.nombre;
      _edadController.text = widget.childToEdit!.edad.toString();
    } else {
      _childId = const Uuid().v4();
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _edadController.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    final childProvider = Provider.of<ChildProvider>(context, listen: false);
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    final edad = int.tryParse(_edadController.text) ?? 0;

    await childProvider.createChild(
      childId: _childId!,
      apoderadoUid: authProvider.user?.uid ?? '',
      nombre: _nombreController.text.trim(),
      edad: edad,
    );

    if (!mounted) return;

    if (childProvider.error == null) {
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(childProvider.error ?? 'Error al guardar perfil'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HappyBeeColors.cremaSuave,
      appBar: AppBar(
        title: Text(widget.childToEdit != null ? 'Editar perfil' : 'Nuevo perfil infantil'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: HappyBeeColors.amarilloHappyBee,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: HappyBeeColors.azulPrincipal,
                    width: 3,
                  ),
                ),
                child: const Icon(
                  Icons.child_care,
                  size: 60,
                  color: HappyBeeColors.negroFranjas,
                ),
              ),
              const SizedBox(height: 32),
              Text(
                widget.childToEdit != null ? 'Editar Perfil' : 'Crear Perfil Infantil',
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Completa los datos de tu hijo para comenzar el seguimiento de cepillados',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _nombreController,
                      decoration: const InputDecoration(
                        labelText: 'Nombre del niño',
                        hintText: 'Juanito',
                        prefixIcon: Icon(Icons.child_care),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Ingresa el nombre';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _edadController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Edad',
                        hintText: '7 a 12 años',
                        prefixIcon: Icon(Icons.cake),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Ingresa la edad';
                        }
                        final edad = int.tryParse(value);
                        if (edad == null || edad < 7 || edad > 12) {
                          return 'La edad debe estar entre 7 y 12 años';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),
                    Consumer<ChildProvider>(
                      builder: (context, childProvider, child) {
                        return SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: childProvider.isLoading ? null : _saveProfile,
                            child: childProvider.isLoading
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : Text(widget.childToEdit != null ? 'Guardar cambios' : 'Crear perfil'),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancelar'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
