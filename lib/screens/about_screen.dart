import 'package:flutter/material.dart';
 
class AboutScreen extends StatelessWidget {

  const AboutScreen({super.key});
 
  @override

  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text("Acerca del proyecto"),

      ),
 
      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),
 
        child: Column(

          children: [
 
            const Icon(

              Icons.recycling,

              size: 100,

              color: Colors.green,

            ),
 
            const SizedBox(height: 15),
 
            const Text(

              "ECOTEC ECATEPEC",

              style: TextStyle(

                fontSize: 28,

                fontWeight: FontWeight.bold,

              ),

            ),
 
            const SizedBox(height: 10),
 
            const Text(

              "Versión 1.0",

              style: TextStyle(

                fontSize: 18,

                color: Colors.grey,

              ),

            ),
 
            const SizedBox(height: 30),
 
            Card(

              elevation: 4,

              shape: RoundedRectangleBorder(

                borderRadius: BorderRadius.circular(15),

              ),

              child: const Padding(

                padding: EdgeInsets.all(20),

                child: Column(

                  children: [
 
                    ListTile(

                      leading: Icon(Icons.school, color: Colors.green),

                      title: Text("Universidad"),

                      subtitle: Text("Universidad del Valle de México"),

                    ),
 
                    Divider(),
 
                    ListTile(

                      leading: Icon(Icons.computer, color: Colors.green),

                      title: Text("Carrera"),

                      subtitle: Text("Ingeniería en Sistemas Computacionales"),

                    ),
 
                    Divider(),
 
                    ListTile(

                      leading: Icon(Icons.eco, color: Colors.green),

                      title: Text("Objetivo ODS"),

                      subtitle: Text(

                        "ODS 12 - Producción y Consumo Responsables",

                      ),

                    ),
 
                  ],

                ),

              ),

            ),
 
            const SizedBox(height: 25),
 
            Card(

              elevation: 4,

              shape: RoundedRectangleBorder(

                borderRadius: BorderRadius.circular(15),

              ),

              child: const Padding(

                padding: EdgeInsets.all(20),
 
                child: Column(

                  children: [
 
                    Text(

                      "Descripción del proyecto",

                      style: TextStyle(

                        fontSize: 20,

                        fontWeight: FontWeight.bold,

                      ),

                    ),
 
                    SizedBox(height: 15),
 
                    Text(

                      "ECOTEC ECATEPEC es un prototipo de aplicación móvil desarrollado para facilitar la localización de centros de reciclaje en el municipio de Ecatepec de Morelos. El proyecto busca fomentar el reciclaje responsable y promover una adecuada gestión de los residuos tecnológicos mediante una plataforma intuitiva y accesible.",

                      textAlign: TextAlign.justify,

                    ),
 
                  ],

                ),

              ),

            ),
 
            const SizedBox(height: 25),
 
            Card(

              elevation: 4,

              shape: RoundedRectangleBorder(

                borderRadius: BorderRadius.circular(15),

              ),

              child: const Padding(

                padding: EdgeInsets.all(20),
 
                child: Column(

                  children: [
 
                    ListTile(

                      leading: Icon(Icons.flutter_dash,

                          color: Colors.blue),

                      title: Text("Tecnología"),

                      subtitle: Text("Flutter y Dart"),

                    ),
 
                    Divider(),
 
                    ListTile(

                      leading: Icon(Icons.android,

                          color: Colors.green),

                      title: Text("Plataforma"),

                      subtitle: Text("Android"),

                    ),
 
                    Divider(),
 
                    ListTile(

                      leading: Icon(Icons.verified,

                          color: Colors.orange),

                      title: Text("Estado"),

                      subtitle: Text("Prototipo funcional"),

                    ),
 
                  ],

                ),

              ),

            ),
 
            const SizedBox(height: 30),
 
            const Text(

              "© 2026 ECOTEC ECATEPEC",

              style: TextStyle(

                color: Colors.grey,

              ),

            ),
 
            const SizedBox(height: 5),
 
            const Text(

              "Desarrollado con Flutter",

              style: TextStyle(

                color: Colors.grey,

              ),

            ),
 
            const SizedBox(height: 20),
 
          ],

        ),

      ),

    );

  }

}
 