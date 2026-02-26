import 'package:flutter/material.dart';

const Color colorVino = Color(0xFF670010);
const Color fondoTenue = Color(0xFFF9E4D4);

class PantallaLogin extends StatelessWidget {
  const PantallaLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFE8D5D5),
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            const Icon(Icons.history_edu, color: Colors.black, size: 20),
            const SizedBox(width: 6),
            const Text(
              'Ailin Gallegos 6J',
              style: TextStyle(color: Colors.black, fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25.0),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: colorVino, width: 3),
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(
                  child: Text("Iniciar Sesión", 
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: colorVino)),
                ),
                const SizedBox(height: 20),
                // --- CAMPOS CON ICONOS ---
                _campoSimple("Nombre de usuario", Icons.person_outline),
                _campoSimple("Contraseña", Icons.lock_open_outlined, obscure: true),
                
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: fondoTenue,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    side: const BorderSide(color: Colors.black26),
                  ),
                  onPressed: () => Navigator.pushNamed(context, '/home'),
                  child: const Text("Entrar", style: TextStyle(color: Colors.black)),
                ),
                const SizedBox(height: 15),
                const Text("¿No tienes cuenta?", style: TextStyle(fontSize: 14, color: Colors.black87)),
                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, '/registro'),
                  child: const Text("Regístrate aquí", 
                    style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 14)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _campoSimple(String label, IconData icono, {bool obscure = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        TextField(
          obscureText: obscure,
          decoration: InputDecoration(
            prefixIcon: Icon(icono, color: colorVino, size: 20), // Icono a la izquierda
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}