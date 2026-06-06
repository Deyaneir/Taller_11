import 'package:flutter/material.dart';

class ProyectoCard extends StatelessWidget {
  final String titulo;
  final String descripcion;
  final List<String> tecnologias;
  final String estado;
  final String fecha;
  final double progreso;

  const ProyectoCard({
    super.key,
    required this.titulo,
    required this.descripcion,
    required this.tecnologias,
    required this.estado,
    required this.fecha,
    required this.progreso,
  });

  // 🎨 Paleta otoño
  static const Color avellana = Color(0xFF8B5E3C);
  static const Color crema = Color(0xFFFFF4E6);
  static const Color oliva = Color(0xFF6B8E23);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🖼 Imagen
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              'https://picsum.photos/400/200',
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 16),

          // Título
          Text(
            titulo,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: avellana,
            ),
          ),

          const SizedBox(height: 8),

          // Descripción
          Text(
            descripcion,
            style: TextStyle(
              fontSize: 14,
              color: Colors.brown.shade600,
              height: 1.4,
            ),
          ),

          const SizedBox(height: 12),

          // 🏷 Chips de tecnologías
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: tecnologias.map((tech) {
              return Chip(
                label: Text(
                  tech,
                  style: TextStyle(
                    fontSize: 12,
                    color: avellana,
                  ),
                ),
                backgroundColor: crema,
              );
            }).toList(),
          ),

          const SizedBox(height: 12),

          // 📊 Progreso
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Progreso: ${(progreso * 100).toInt()}%',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 4),
              LinearProgressIndicator(
                value: progreso,
                backgroundColor: Colors.brown.shade100,
                valueColor: const AlwaysStoppedAnimation<Color>(oliva),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Estado
          Text(
            'Estado: $estado',
            style: TextStyle(
              fontSize: 12,
              color: oliva,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 8),

          // Fecha
          Row(
            children: [
              Icon(Icons.calendar_today,
                  size: 14, color: Colors.grey[500]),
              const SizedBox(width: 4),
              Text(
                fecha,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}