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
      home: RankingScreen(),
    );
  }
}

class RankingScreen extends StatelessWidget {
  const RankingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ranking de Participantes"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: const Icon(Icons.emoji_events, color: Colors.amber),
                  title: const Text("1. Laura"),
                  subtitle: const Text("95 puntos - Excelente participación"),
                ),
              ),
              Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: const Icon(Icons.military_tech, color: Colors.grey),
                  title: const Text("2. Camilo"),
                  subtitle: const Text("90 puntos - Muy buen trabajo"),
                ),
              ),
              Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: const Icon(
                    Icons.military_tech,
                    color: Colors.orange,
                  ),
                  title: const Text("3. Sofía"),
                  subtitle: const Text("86 puntos - Buen desempeño"),
                ),
              ),
              Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: const Icon(Icons.person, color: Colors.blue),
                  title: const Text("4. Juan"),
                  subtitle: const Text("80 puntos - Buen trabajo"),
                ),
              ),
              Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: const Icon(Icons.person, color: Colors.blue),
                  title: const Text("5. Ana"),
                  subtitle: const Text("78 puntos - Desempeño aceptable"),
                ),
              ),
              Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: const Icon(Icons.person, color: Colors.blue),
                  title: const Text("6. Luis"),
                  subtitle: const Text("75 puntos - Desempeño aceptable"),
                ),
              ),
              Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: const Icon(Icons.person, color: Colors.blue),
                  title: const Text("7. Carlos"),
                  subtitle: const Text("70 puntos - Necesita mejorar"),
                ),
              ),
              Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: const Icon(Icons.person, color: Colors.blue),
                  title: const Text("8. Marta"),
                  subtitle: const Text("68 puntos - Necesita mejorar"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
