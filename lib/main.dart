import 'package:flutter/material.dart';
import 'screens/gallery_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Galería de Componentes Flutter',
      theme: ThemeData(
        useMaterial3:
            false, // Deshabilitamos Material3 para usar colores personalizados
        fontFamily: 'Roboto',
        // Removemos el ColorScheme.fromSeed para evitar sobreescritura
      ),
      home: const GalleryScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
