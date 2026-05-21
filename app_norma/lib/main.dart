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
      home: NormasScreen());
    
  }
}

class NormasScreen extends StatelessWidget {
  const NormasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Normas del ambiente", style: TextStyle(fontWeight: FontWeight.bold , color: Color.fromARGB(255, 255, 242, 216))), backgroundColor: const Color.fromARGB(255, 71, 2, 2), centerTitle: true),
      body: SingleChildScrollView(
        
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Normas del ambiente",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                "Estas son las reglas básicas para convivir en el ambiente de formación.",
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),
              _norma(
                "Llegar puntualmente",
                "Inicia cada actividad a tiempo para respetar al grupo.",
                Icons.access_time,
              ),
              _norma(
                "Respetar la palabra",
                "Escucha a tus compañeros y evita interrumpir.",
                Icons.people,
              ),
              _norma(
                "Cuidar los equipos",
                "Usa los dispositivos y materiales con responsabilidad.",
                Icons.computer,
              ),
              _norma(
                "Mantener limpio el ambiente",
                "Deja el espacio ordenado y recoge tus cosas.",
                Icons.cleaning_services,
              ),
              _norma(
                "Participar en clase",
                "Contribuye con preguntas y respuestas activas.",
                Icons.record_voice_over,
              ),
              _norma(
                "Entregar evidencias a tiempo",
                "Cumple las fechas de entrega para avanzar juntos.",
                Icons.assignment,
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 71, 2, 2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  "Compromiso del aprendiz: Me comprometo a respetar estas normas y a trabajar con responsabilidad dentro del ambiente de formación.",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _norma(String titulo, String descripcion, IconData icono) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icono, color: const Color.fromARGB(255, 71, 2, 2)),
        title: Text(
          titulo,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(descripcion),
      ),
    );
  }
}
