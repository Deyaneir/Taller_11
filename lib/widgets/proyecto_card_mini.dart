import 'package:flutter/material.dart';

class ProyectoCardMini extends StatelessWidget {
  final String titulo;
  final IconData icono;

  const ProyectoCardMini({
    super.key,
    required this.titulo,
    required this.icono,
  });

  // 🎨 Paleta otoño
  static const Color avellana = Color(0xFF8B5E3C);
  static const Color crema = Color(0xFFFFF4E6);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.brown.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: crema,
            child: Icon(
              icono,
              size: 30,
              color: avellana,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            titulo,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: avellana,
            ),
          ),
        ],
      ),
    );
  }
}