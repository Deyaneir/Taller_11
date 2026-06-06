import 'package:flutter/material.dart';

class ProyectoExpandible extends StatelessWidget {
  final String titulo;
  final String descripcion;
  final String tecnologias;
  final String detalles;

  const ProyectoExpandible({
    super.key,
    required this.titulo,
    required this.descripcion,
    required this.tecnologias,
    required this.detalles,
  });

  // 🎨 Paleta otoño
  static const Color avellana = Color(0xFF8B5E3C);
  static const Color crema = Color(0xFFFFF4E6);
  static const Color oliva = Color(0xFF6B8E23);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.brown.withOpacity(0.10),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ExpansionTile(
        iconColor: avellana,
        collapsedIconColor: avellana,

        leading: CircleAvatar(
          backgroundColor: crema,
          child: Icon(Icons.folder, color: avellana),
        ),

        title: Text(
          titulo,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: avellana,
          ),
        ),

        subtitle: Text(
          tecnologias,
          style: TextStyle(
            fontSize: 12,
            color: Colors.brown.shade600,
          ),
        ),

        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  descripcion,
                  style: TextStyle(
                    color: Colors.brown.shade700,
                    height: 1.4,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  'Detalles técnicos:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: avellana,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  detalles,
                  style: TextStyle(
                    color: Colors.brown.shade600,
                  ),
                ),

                const SizedBox(height: 10),

                // 🔥 etiqueta visual extra
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: crema,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Proyecto expandible',
                    style: TextStyle(
                      fontSize: 11,
                      color: oliva,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}