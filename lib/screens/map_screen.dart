import 'package:flutter/material.dart';
 
class MapScreen extends StatelessWidget {

  const MapScreen({super.key});
 
  @override

  Widget build(BuildContext context) {
 
    return Scaffold(
 
      appBar: AppBar(

        title: const Text("Mapa"),

      ),
 
      body: Padding(
 
        padding: const EdgeInsets.all(20),
 
        child: Column(
 
          children: [
 
            const Icon(

              Icons.map,

              size:120,

              color: Colors.green,

            ),
 
            const SizedBox(height:20),
 
            const Text(

              "Mapa de Centros",

              style: TextStyle(

                fontSize:24,

                fontWeight: FontWeight.bold,

              ),

            ),
 
            const SizedBox(height:20),
 
            const Text(

              "En futuras versiones aquí se mostrará la ubicación de los centros de reciclaje mediante Google Maps.",

              textAlign: TextAlign.center,

            ),
 
            const SizedBox(height:40),
 
            ElevatedButton.icon(
 
              icon: const Icon(Icons.location_searching),
 
              label: const Text("Simular ubicación"),
 
              onPressed: () {
 
                ScaffoldMessenger.of(context).showSnackBar(
 
                  const SnackBar(
 
                    content: Text("Ubicación simulada correctamente"),
 
                  ),
 
                );
 
              },
 
            )
 
          ],
 
        ),
 
      ),
 
    );
 
  }
 
}
 