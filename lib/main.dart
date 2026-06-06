import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //quita el banner de debug en la esquina
      debugShowCheckedModeBanner: false,
      //titulo de la aplicacion
      title: 'Mi portafolio',
      //tema de collores de la app
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 173, 170, 218)),
        useMaterial3: true,
      ), //themeData // themedata
      //Pantalla inicial
      home: const HomeScreen(),
    );
  }
}
