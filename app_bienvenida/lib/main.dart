import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Aprende Fácil",

      // 👇 Aplicamos Poppins desde Google Fonts
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),

      home: const BienvenidaScreen(),
    );
  }
}

class BienvenidaScreen extends StatelessWidget {
  const BienvenidaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 245, 248, 255),
      appBar: AppBar(
        title: Text(
          "Aprende Fácil",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            const Icon(
              Icons.school,
              size: 100,
              color: Colors.blue,
            ),

            const SizedBox(height: 15),

            Text(
              "¡Bienvenido a Aprende Fácil!",
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "Explora diferentes áreas de conocimiento y aprende de forma sencilla e interactiva.",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(fontSize: 16),
            ),

            const SizedBox(height: 25),

            Row(
              children: const [
                AreaCard(
                  icono: Icons.code,
                  titulo: "Programación",
                  color: Colors.green,
                ),
                AreaCard(
                  icono: Icons.calculate,
                  titulo: "Matemáticas",
                  color: Colors.orange,
                ),
                AreaCard(
                  icono: Icons.brush,
                  titulo: "Diseño",
                  color: Colors.purple,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class AreaCard extends StatelessWidget {
  final IconData icono;
  final String titulo;
  final Color color;

  const AreaCard({
    super.key,
    required this.icono,
    required this.titulo,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        color: color.withOpacity(0.2),
        elevation: 4,
        margin: const EdgeInsets.symmetric(horizontal: 5),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Icon(icono, size: 40, color: color),
              const SizedBox(height: 10),
              Text(
                titulo,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}