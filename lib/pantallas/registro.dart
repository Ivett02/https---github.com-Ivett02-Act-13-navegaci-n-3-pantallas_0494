import 'package:flutter/material.dart';

const Color cafeTenueBoton = Color(0xFFD2B48C);
const Color vinoBordeVivo = Color(0xFF8B0000);

class PantallaRegistro extends StatelessWidget {
  const PantallaRegistro({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFE8D5D5),
        elevation: 0,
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
              border: Border.all(color: Colors.black, width: 2),
              borderRadius: BorderRadius.circular(25),
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("REGISTRO", 
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFFD2691E))),
                const SizedBox(height: 20),
                
                // --- CAMPOS DE REGISTRO CON ICONOS ---
                _campoReg("Nombre", Icons.badge_outlined),
                _campoReg("Dirección de correo", Icons.email_outlined),
                _campoReg("Teléfono", Icons.phone_android_outlined),
                _campoReg("Contraseña", Icons.lock_outline, obscure: true),
                
                const SizedBox(height: 25),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: cafeTenueBoton, 
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    side: const BorderSide(color: vinoBordeVivo, width: 2.5),
                  ),
                  onPressed: () => Navigator.pushReplacementNamed(context, '/home'),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                    child: Text("REGISTRARSE", 
                      style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _campoReg(String label, IconData icono, {bool obscure = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        obscureText: obscure,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icono, color: Colors.brown), // Icono identificativo
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        ),
      ),
    );
  }
}