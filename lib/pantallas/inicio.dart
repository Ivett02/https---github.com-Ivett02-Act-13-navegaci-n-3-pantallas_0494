import 'package:flutter/material.dart';

// --- PALETA DE COLORES ---
const Color colorVino = Color(0xFF670010);
const Color fondoTenue = Color(0xFFF9E4D4); 
const Color appBarVinitoTenue = Color(0xFFE8D5D5);

class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    Widget barraNav = Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: const [
        Icon(Icons.home_outlined, size: 14),
        Text("Libros", style: TextStyle(fontSize: 8)),
        Text("Géneros", style: TextStyle(fontSize: 8)),
        Text("Autores", style: TextStyle(fontSize: 8)),
        Text("Reseñas", style: TextStyle(fontSize: 8)),
        Icon(Icons.person_outline, size: 14),
        Icon(Icons.shopping_cart_outlined, size: 14),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: appBarVinitoTenue,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 18),
          onPressed: () => Navigator.pushReplacementNamed(context, '/'),
        ),
        title: Row(
          children: [
            const Icon(Icons.history_edu, color: Colors.black, size: 20),
            const SizedBox(width: 6),
            const Text(
              'Ailin Gallegos 6J',
              style: TextStyle(color: Colors.black, fontSize: 11, fontWeight: FontWeight.bold),
            ),
            Expanded(child: barraNav),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: const [
                    Text("TINTA", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: colorVino)),
                    Text("&", style: TextStyle(fontSize: 30, color: colorVino)),
                  ],
                ),
                const SizedBox(width: 15),
                const Icon(Icons.history_edu, size: 100, color: Colors.black), 
              ],
            ),
            const Text("HOJAS", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: colorVino)),
            const SizedBox(height: 15),
            const Text("DONDE LAS HISTORIAS\nCOBRAN", textAlign: TextAlign.center, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300)),
            const SizedBox(height: 5),
            const Text("V I D A", style: TextStyle(fontSize: 22, letterSpacing: 10, fontWeight: FontWeight.bold)),
            
            const SizedBox(height: 15),
            
            // --- EL LIBRO CON HOJAS VOLANDO ---
            SizedBox(
              height: 90,
              width: 200,
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  const Icon(Icons.menu_book, size: 55, color: Colors.black),
                  _hoja(bottom: 50, right: 50, angle: 0.3),
                  _hoja(bottom: 70, right: 35, angle: 0.6),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // --- SECCIÓN DE LIBROS REALES ACTUALIZADA ---
            _seccionLibrosReales(),
            
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _hoja({double? bottom, double? right, double angle = 0}) {
    return Positioned(
      bottom: bottom, 
      right: right, 
      child: Transform.rotate(
        angle: angle, 
        child: const Icon(Icons.note_outlined, size: 18, color: Colors.black54)
      )
    );
  }

Widget _seccionLibrosReales() {
    // Portadas de Open Library (Súper estables y no dan error de Not Found)
    final List<String> portadasUrls = [
      'https://raw.githubusercontent.com/Ivett02/imagenes-para-flutter-6J-11-febrero-2026/refs/heads/main/libroo1.jpg', // 1984
      'https://raw.githubusercontent.com/Ivett02/imagenes-para-flutter-6J-11-febrero-2026/refs/heads/main/libroo2.jpg', // El Principito
      'https://raw.githubusercontent.com/Ivett02/imagenes-para-flutter-6J-11-febrero-2026/refs/heads/main/libroo3.jpg', // Alicia en el pais de las maravillas
      'https://covers.openlibrary.org/b/id/12642654-M.jpg', // El Gran Gatsby
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: fondoTenue,
        border: Border.all(color: Colors.black, width: 1.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            children: const [
              Icon(Icons.star, color: Colors.orange, size: 24),
              SizedBox(width: 8),
              Text("Selección del mes.", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: portadasUrls.map((url) => _construirPortadaReal(url)).toList(),
          )
        ],
      ),
    );
  }

  Widget _construirPortadaReal(String url) {
    return Container(
      width: 55,
      height: 80,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.black, width: 0.5),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 2, offset: Offset(1, 1))],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: Image.network(
          url,
          fit: BoxFit.cover,
          // Si la imagen falla de nuevo, aparecerá un icono de libro en color suave
          errorBuilder: (context, error, stackTrace) {
            return const Center(child: Icon(Icons.image_not_supported, size: 20, color: Colors.grey));
          },
        ),
      ),
    );
  }
}
