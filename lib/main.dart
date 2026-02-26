import 'package:flutter/material.dart';
import 'pantallas/iniciosesion.dart';
import 'pantallas/registro.dart';
import 'pantallas/inicio.dart';

void main() {
  runApp(const MiAppAilin());
}

class MiAppAilin extends StatelessWidget {
  const MiAppAilin({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tinta & Hojas - Ailin',
      initialRoute: '/',
      routes: {
        '/': (context) => const PantallaLogin(),
        '/registro': (context) => const PantallaRegistro(),
        '/home': (context) => const PantallaInicio(),
      },
    );
  }
}