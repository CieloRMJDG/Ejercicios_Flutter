import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SeguridadScreen(),
    );
  }
}

class SeguridadScreen extends StatelessWidget {
  const SeguridadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Seguridad Digital"), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.blue.shade100,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: const Icon(
                    Icons.security,
                    size: 80,
                    color: Colors.blue,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Center(
                child: Text(
                  "Protege tu Información",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 10),
              const Center(
                child: Text(
                  "Sigue estas recomendaciones para proteger tu información personal en internet.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                "Recomendaciones:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              const Recomendacion(
                titulo: "Usar contraseñas seguras",
                descripcion:
                    "Crea contraseñas largas con números, letras y símbolos.",
                icono: Icons.vpn_key,
              ),
              const Recomendacion(
                titulo: "No compartir claves",
                descripcion:
                    "Mantén tus contraseñas en secreto, nunca las compartas.",
                icono: Icons.block,
              ),
              const Recomendacion(
                titulo: "Cerrar sesión en equipos públicos",
                descripcion:
                    "Siempre cierra sesión después de usar computadoras compartidas.",
                icono: Icons.logout,
              ),
              const Recomendacion(
                titulo: "Verificar enlaces sospechosos",
                descripcion:
                    "No hagas clic en enlaces desconocidos o sospechosos.",
                icono: Icons.link_off,
              ),
              const Recomendacion(
                titulo: "Activar la verificación en dos pasos",
                descripcion:
                    "Usa autenticación de dos factores en tus cuentas importantes.",
                icono: Icons.verified_user,
              ),
              const Recomendacion(
                titulo: "No descargar archivos desconocidos",
                descripcion:
                    "Evita descargar archivos de fuentes no confiables.",
                icono: Icons.download_for_offline,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class Recomendacion extends StatelessWidget {
  final String titulo;
  final String descripcion;
  final IconData icono;

  const Recomendacion({
    required this.titulo,
    required this.descripcion,
    required this.icono,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icono, color: Colors.blue, size: 32),
        title: Text(
          titulo,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(descripcion),
      ),
    );
  }
}
