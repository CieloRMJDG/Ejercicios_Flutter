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

      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(), // 👈 TODA LA APP CON POPPINS
      ),

      home: const CompraScreen(),
    );
  }
}

class CompraScreen extends StatelessWidget {
  const CompraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Resumen de compra",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 63, 81, 181),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  "Tienda Virtual",
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "Productos",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Card(
                elevation: 2,
                color: const Color.fromARGB(255, 255, 251, 229),
                child: ListTile(
                  title: const Text("Camiseta"),
                  trailing: const Text("\$45.000"),
                ),
              ),
              Card(
                elevation: 2,
                color: const Color.fromARGB(255, 255, 251, 229),
                child: ListTile(
                  title: const Text("Gorra"),
                  trailing: const Text("\$30.000"),
                ),
              ),
              Card(
                elevation: 2,
                color: const Color.fromARGB(255, 255, 251, 229),
                child: ListTile(
                  title: const Text("Zapatos"),
                  trailing: const Text("\$120.000"),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "Resumen",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Card(
                elevation: 2,
                color: const Color.fromARGB(255, 255, 251, 229),
                child: ListTile(
                  title: const Text("Subtotal:"),
                  trailing: const Text("\$195.000"),
                ),
              ),
              Card(
                elevation: 2,
                color: const Color.fromARGB(255, 255, 251, 229),
                child: ListTile(
                  title: const Text("Envío:"),
                  trailing: const Text("\$10.000"),
                ),
              ),
              const SizedBox(height: 10),
              Card(
                elevation: 4,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        const Color.fromARGB(255, 63, 81, 181),
                        const Color.fromARGB(255, 99, 125, 234),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total a pagar:",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        "\$205.000",
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Card(
                elevation: 4,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 76, 175, 80),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.check_circle,
                        color: Colors.white,
                        size: 28,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        "Compra lista para confirmar",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
