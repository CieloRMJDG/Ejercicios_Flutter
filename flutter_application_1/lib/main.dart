import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Presentacion Aprendiz",
      home: Mascota(),
    );
  }
}

class presentacion extends StatelessWidget {
  const presentacion({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Presentacion Aprendiz"), centerTitle: true),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(20),
          width: 310,
          decoration: BoxDecoration(
            color: Colors.green,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.green, width: 2),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.person,
                size: 90,
                color: const Color.fromARGB(255, 7, 37, 7),
              ),
              SizedBox(height: 20),
              Text(
                "Nombre Cielo Rodriguez",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              Text(
                "Aprendiz de adso",
                style: TextStyle(fontSize: 20),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.monitor_weight,
                    color: const Color.fromARGB(255, 255, 136, 0),
                  ),
                  SizedBox(width: 8),
                  Text("Sena", style: TextStyle(fontSize: 18)),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.cake, color: Colors.orange),
                  SizedBox(width: 8),
                  Text("Sena", style: TextStyle(fontSize: 18)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Lista extends StatelessWidget {
  const Lista({super.key});
  final List<String> temas = const [
    'Flutter',
    'Dart',
    'Widget',
    'Text',
    'Columns',
    'Rows',
    'Container',
    'Scaffold',
    'AppBar',
    'Center',
    'Flutter',
    'Dart',
    'Widget',
    'Text',
    'Columns',
    'Rows',
    'Container',
    'Scaffold',
    'AppBar',
    'Center',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Lista sencilla",
          style: TextStyle(
            fontSize: 16,
            color: Colors.blueGrey,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: temas.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(Icons.check, color: Colors.pink, size: 15),
            title: Text(temas[index]),
          );
        },
      ),
    );
  }
}

class Cursos extends StatelessWidget {
  const Cursos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Catalogo de cursos",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
        ),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Text(
              "Cursos disponibles",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 20),
            Text(
              "Seleccione un curso de su interes, para fortalecer sus habilidades",
              style: TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),

            Card(
              elevation: 4,
              child: ListTile(
                leading: Icon(Icons.code, color: Colors.lime, size: 40),
                title: Text("Fundamentos de programacion"),
                subtitle: Text("Aprender temas de logica y variables"),
              ),
            ),

            SizedBox(height: 20),

            Card(
              elevation: 4,
              child: ListTile(
                leading: Icon(
                  Icons.health_and_safety,
                  color: Colors.lime,
                  size: 40,
                ),
                title: Text("Fundamentos de enfermeria"),
                subtitle: Text(
                  "Aprender temas de primeros auxilios y cuidados basicos",
                ),
              ),
            ),

            SizedBox(height: 20),

            Card(
              elevation: 4,
              child: ListTile(
                leading: Icon(
                  Icons.design_services,
                  color: Colors.lime,
                  size: 40,
                ),
                title: Text("Fundamentos de Diseño"),
                subtitle: Text("Aprender temas de diseño y maquetación"),
              ),
            ),

            SizedBox(height: 20),

            Card(
              elevation: 4,
              child: ListTile(
                leading: Icon(Icons.build, color: Colors.lime, size: 40),
                title: Text("Fundamentos de arquiterectura"),
                subtitle: Text(
                  "Aprender temas de diseño y construcción de edificios",
                ),
              ),
            ),
            SizedBox(height: 20),

            Card(
              elevation: 4,
              child: ListTile(
                leading: Icon(Icons.castle, color: Colors.lime, size: 40),
                title: Text("Fundamentos de Politica"),
                subtitle: Text("Aprender temas de politica y gobierno"),
              ),
            ),
            SizedBox(height: 20),

            Card(
              elevation: 4,
              child: ListTile(
                leading: Icon(Icons.numbers, color: Colors.lime, size: 40),
                title: Text("Fundamentos de Matematicas"),
                subtitle: Text(
                  "Aprender temas de algebra, geometria y trigonometria",
                ),
              ),
            ),

            SizedBox(height: 20),

            Card(
              elevation: 4,
              child: ListTile(
                leading: Icon(
                  Icons.format_align_justify_outlined,
                  color: Colors.lime,
                  size: 40,
                ),
                title: Text("Fundamentos de Abogacia"),
                subtitle: Text(
                  "Aprender temas de derecho y procedimientos legales",
                ),
              ),
            ),

            SizedBox(height: 20),

            Card(
              elevation: 4,
              child: ListTile(
                leading: Icon(Icons.money, color: Colors.lime, size: 40),
                title: Text("Fundamentos de economia"),
                subtitle: Text("Aprender temas de economia y finanzas"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Mascota extends StatelessWidget {
  const Mascota({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Perfil de mascota"),
        backgroundColor: Colors.orange,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(0),
          child: Column(
            children: [
              CircleAvatar(
                 backgroundImage: NetworkImage("https://tse2.mm.bing.net/th/id/OIP.m5fz0i5f0VHI_54UyeS8CgHaFI?rs=1&pid=ImgDetMain&o=7&rm=3", scale: 50)
              ),
              SizedBox(height: 20),
              Text("Spike", style: TextStyle(fontSize: 18, color: Colors.grey)),
              Text(
                "Raza : Cocker Spaniel",
                style: TextStyle(fontSize: 18, color: Colors.indigo),
              ),
              SizedBox(height: 20),

              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        "Informacion general",
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 15),
                      Row(
                        children: [
                          Icon(
                            Icons.monitor_weight,
                            color: Colors.orange,
                            size: 30,
                          ),
                          SizedBox(width: 10),
                          Text("Peso: 24 kg"),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Icon(Icons.cake, color: Colors.orange, size: 30),
                          SizedBox(width: 10),
                          Text("Edad: 3 años"),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Icon(Icons.favorite, color: Colors.orange, size: 30),
                          SizedBox(width: 10),
                          Text("Estado: saludable"),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20,),
              Card(
                elevation: 4,
                child: Column(
                  children: [
                    Text("Cuidados importantes",style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),),
                    SizedBox(height: 15),
                    ListTile(
                      leading: Icon(Icons.water_drop, color: Colors.blue,),
                      title: Text("Mantener agua limpia y fresca"),
                    ),
                    ListTile(
                      leading: Icon(Icons.restart_alt, color: Colors.green, size: 25,),
                      title: Text("Dar el alimento en los horarios establecidos"),
                    ),
                    ListTile(
                      leading: Icon(Icons.directions_walk, color: Colors.brown, size: 25,),
                      title: Text("Recorrer espacios abiertos y caminatas largas"),
                    ),
                    ListTile(
                      leading: Icon(Icons.health_and_safety, color: Colors.red, size: 25,),
                      title: Text("Asistir a controles regularmente"),
                    ),
                  ],
                ),
                
              )
            ],
          ),
        ),
      ),
    );
  }
}
