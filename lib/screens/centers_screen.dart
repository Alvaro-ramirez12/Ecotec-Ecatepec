import 'package:flutter/material.dart';
import 'details_screen.dart';

class CentersScreen extends StatelessWidget {
  const CentersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> centers = [
      {
        'name': 'Centro Las Américas',
        'address': 'Av. Central, Ecatepec',
        'schedule': '09:00 - 17:00',
      },
      {
        'name': 'Punto Verde San Cristóbal',
        'address': 'Vía Morelos, Ecatepec',
        'schedule': '08:00 - 16:00',
      },
      {
        'name': 'Ecoparque Ecatepec',
        'address': 'Av. Nacional, Ecatepec',
        'schedule': '09:00 - 18:00',
      },
      {
        'name': 'Centro Jardines',
        'address': 'Jardines de Morelos, Ecatepec',
        'schedule': '09:00 - 15:00',
      },
      {
        'name': 'Punto Aragón',
        'address': 'Av. R1, Ecatepec',
        'schedule': '10:00 - 17:00',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Centros de reciclaje'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Buscar centro...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: centers.length,
              itemBuilder: (context, index) {
                final center = centers[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: const Icon(
                      Icons.location_on,
                      color: Colors.green,
                    ),
                    title: Text(center['name']!),
                    subtitle: Text(
                      '${center['address']}\nHorario: ${center['schedule']}',
                    ),
                    isThreeLine: true,
                    trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailsScreen(center: center),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
