import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/brushing_session_model.dart';
import '../../models/child_model.dart';
import '../../providers/app_providers.dart';
import '../../services/firebase_service.dart';
import '../../theme/app_theme.dart';

/// Calendario de sesiones de cepillado: check si se completó, cruz si no.
class BrushingHistoryScreen extends StatefulWidget {
  final ChildModel? child;

  const BrushingHistoryScreen({super.key, this.child});

  @override
  State<BrushingHistoryScreen> createState() => _BrushingHistoryScreenState();
}

class _BrushingHistoryScreenState extends State<BrushingHistoryScreen> {
  final FirestoreService _firestoreService = FirestoreService();
  final DateTime _hoy = DateTime.now();

  late DateTime _mesActual = DateTime(_hoy.year, _hoy.month);

  static const List<String> _meses = [
    'Enero',
    'Febrero',
    'Marzo',
    'Abril',
    'Mayo',
    'Junio',
    'Julio',
    'Agosto',
    'Septiembre',
    'Octubre',
    'Noviembre',
    'Diciembre',
  ];

  static const List<String> _diasSemana = ['L', 'M', 'M', 'J', 'V', 'S', 'D'];

  void _cambiarMes(int delta) {
    setState(() {
      _mesActual = DateTime(_mesActual.year, _mesActual.month + delta);
    });
  }

  bool _esHoy(DateTime fecha) {
    return fecha.year == _hoy.year &&
        fecha.month == _hoy.month &&
        fecha.day == _hoy.day;
  }

  String _hora(DateTime fecha) {
    return '${fecha.hour.toString().padLeft(2, '0')}:'
        '${fecha.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HappyBeeColors.cremaSuave,
      appBar: AppBar(
        title: Text('Seguimiento - ${widget.child?.nombre ?? 'niño'}'),
        backgroundColor: HappyBeeColors.azulPrincipal,
      ),
      body: Consumer<AuthProvider>(
        builder: (context, auth, child) {
          final uid = auth.user?.uid;
          final childId = widget.child?.childId;
          if (uid == null || childId == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return StreamBuilder<List<BrushingSessionModel>>(
            stream: _firestoreService
                .getSessionsByChildAndApoderado(childId, uid),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      'No se pudo cargar el seguimiento: ${snapshot.error}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: HappyBeeColors.azulPrincipal,
                      ),
                    ),
                  ),
                );
              }

              final sesiones = snapshot.data ?? [];
              final porDia = <DateTime, List<BrushingSessionModel>>{};
              for (final sesion in sesiones) {
                final dia = DateTime(
                  sesion.fecha.year,
                  sesion.fecha.month,
                  sesion.fecha.day,
                );
                porDia.putIfAbsent(dia, () => []).add(sesion);
              }

              return SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Mes y navegación
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () => _cambiarMes(-1),
                          icon: const Icon(Icons.chevron_left),
                          color: HappyBeeColors.azulPrincipal,
                        ),
                        Text(
                          '${_meses[_mesActual.month - 1]} ${_mesActual.year}',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: HappyBeeColors.azulPrincipal,
                          ),
                        ),
                        IconButton(
                          onPressed: () => _cambiarMes(1),
                          icon: const Icon(Icons.chevron_right),
                          color: HappyBeeColors.azulPrincipal,
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Días de la semana
                    Row(
                      children: _diasSemana
                          .map(
                            (dia) => Expanded(
                              child: Text(
                                dia,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: HappyBeeColors.azulPrincipal,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),

                    const SizedBox(height: 8),

                    // Cuadrícula del mes
                    _buildCalendario(porDia),

                    const SizedBox(height: 20),

                    // Leyenda
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.check_circle, color: HappyBeeColors.amarilloHappyBee),
                        SizedBox(width: 6),
                        Text('Cepillado completado', style: TextStyle(fontSize: 13)),
                        SizedBox(width: 16),
                        Icon(Icons.close, color: HappyBeeColors.azulMedio),
                        SizedBox(width: 6),
                        Text('Sin cepillado', style: TextStyle(fontSize: 13)),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildCalendario(
    Map<DateTime, List<BrushingSessionModel>> porDia,
  ) {
    final primerDia = DateTime(_mesActual.year, _mesActual.month, 1);
    final desplazamiento = primerDia.weekday - 1;
    final diasEnMes =
        DateTime(_mesActual.year, _mesActual.month + 1, 0).day;
    final total = desplazamiento + diasEnMes;

    return GridView.count(
      crossAxisCount: 7,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 0.85,
      children: List.generate(total, (index) {
        if (index < desplazamiento) return const SizedBox.shrink();

        final dia = index - desplazamiento + 1;
        final fecha = DateTime(_mesActual.year, _mesActual.month, dia);
        final completadas = (porDia[fecha] ?? [])
            .where((s) => s.estado == 'completada')
            .toList();
        final hoy = _esHoy(fecha);
        final futuro = fecha.isAfter(
          DateTime(_hoy.year, _hoy.month, _hoy.day),
        );

        return InkWell(
          onTap: completadas.isNotEmpty
              ? () => _mostrarDetalle(fecha, completadas)
              : null,
          child: Container(
            margin: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: hoy
                  ? HappyBeeColors.celesteMuyClaro
                  : HappyBeeColors.azulCasiBlanco,
              borderRadius: BorderRadius.circular(10),
              border: hoy
                  ? Border.all(color: HappyBeeColors.amarilloHappyBee, width: 2)
                  : null,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '$dia',
                  style: const TextStyle(
                    color: HappyBeeColors.azulPrincipal,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                if (completadas.isNotEmpty)
                  CircleAvatar(
                    radius: 10,
                    backgroundColor: HappyBeeColors.amarilloHappyBee,
                    child: const Icon(
                      Icons.check,
                      size: 14,
                      color: HappyBeeColors.azulPrincipal,
                    ),
                  )
                else if (!futuro)
                  const Icon(
                    Icons.close,
                    size: 18,
                    color: HappyBeeColors.azulMedio,
                  )
                else
                  const SizedBox(height: 18),
              ],
            ),
          ),
        );
      }),
    );
  }

  void _mostrarDetalle(
    DateTime fecha,
    List<BrushingSessionModel> sesiones,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: HappyBeeColors.cremaSuave,
          title: Text(
            '${fecha.day}/${fecha.month}/${fecha.year}',
            style: const TextStyle(
              color: HappyBeeColors.azulPrincipal,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: SizedBox(
            width: double.maxFinite,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ...sesiones.map(
                  (sesion) => Card(
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hora: ${_hora(sesion.fecha)}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: HappyBeeColors.azulPrincipal,
                            ),
                          ),
                          Text(
                            'Duración: ${sesion.duracion} s · ${sesion.estado}',
                            style: const TextStyle(fontSize: 13),
                          ),
                          const SizedBox(height: 8),
                          TextButton.icon(
                            onPressed: sesion.evidenciaUrl != null
                                ? () => _verFoto(sesion.evidenciaUrl!)
                                : null,
                            icon: const Icon(Icons.photo),
                            label: Text(
                              sesion.evidenciaUrl != null
                                  ? 'Ver foto'
                                  : 'Ver foto (no disponible)',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cerrar'),
            ),
          ],
        );
      },
    );
  }

  void _verFoto(String url) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.black,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.network(
                url,
                errorBuilder: (_, _, _) => const Padding(
                  padding: EdgeInsets.all(32),
                  child: Icon(
                    Icons.broken_image,
                    color: Colors.white,
                    size: 60,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Cerrar',
                  style: TextStyle(color: HappyBeeColors.amarilloHappyBee),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
