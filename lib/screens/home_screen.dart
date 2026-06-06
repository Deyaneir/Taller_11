import 'package:flutter/material.dart';
import '../widgets/proyecto_card_mini.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color fondoVainilla = Color(0xFFFFF4E6);
  static const Color avellana = Color(0xFF8B5E3C);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondoVainilla,
      appBar: AppBar(
        title: const Text('Mi Portafolio'),
        backgroundColor: avellana,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Mis Proyectos',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: avellana,
              ),
            ),

            const SizedBox(height: 16),

            // ✔️ GRID
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.78,
                children: const [
                  ProyectoCardMini(
                    titulo: 'Biblioteca',
                    icono: Icons.menu_book,
                  ),
                  ProyectoCardMini(
                    titulo: 'Tareas',
                    icono: Icons.check_circle,
                  ),
                  ProyectoCardMini(
                    titulo: 'E-commerce',
                    icono: Icons.shopping_cart,
                  ),
                  ProyectoCardMini(
                    titulo: 'Juegos',
                    icono: Icons.games,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}