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
      title: "Agenda del Día",
      home: Agenda(),
    );
  }
}

class Agenda extends StatelessWidget {
  const Agenda({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 254, 241),
      appBar: AppBar(
        title: const Text(
          "Agenda del Día",
          style: TextStyle(
            color: Color.fromARGB(255, 255, 255, 233),
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 71, 2, 2),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Card(
                elevation: 2,
                child: ListTile(
                  leading: Icon(Icons.calendar_today),
                  title: Text(
                    "Lunes 1 de Enero",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text("7 actividades programadas"),
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Actividades del día",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 71, 2, 2),
                ),
              ),

              const SizedBox(height: 15),

              const Actividad(
                "7:00 a.m.",
                "Llegada",
                "Ingreso al ambiente",
                Icons.access_time,
              ),
              const Actividad(
                "8:00 a.m.",
                "Clase",
                "Explicación del tema",
                Icons.school,
              ),
              const Actividad(
                "10:00 a.m.",
                "Práctica",
                "Trabajo práctico",
                Icons.work,
              ),
              const Actividad(
                "12:00 p.m.",
                "Almuerzo",
                "Tiempo de descanso",
                Icons.restaurant,
              ),
              const Actividad(
                "2:00 p.m.",
                "Socialización",
                "Exposición de trabajos",
                Icons.people,
              ),
              const Actividad(
                "4:00 p.m.",
                "Entrega",
                "Entrega de evidencias",
                Icons.assignment,
              ),
              const Actividad(
                "5:00 p.m.",
                "Salida",
                "Fin de la jornada",
                Icons.exit_to_app,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Actividad extends StatelessWidget {
  final String hora;
  final String titulo;
  final String descripcion;
  final IconData icono;

  const Actividad(
    this.hora,
    this.titulo,
    this.descripcion,
    this.icono, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icono),
        title: Text(
          titulo,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text("$hora\n$descripcion"),
      ),
    );
  }
}
