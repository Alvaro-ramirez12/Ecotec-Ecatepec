import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  final Map<String, String> center;

  const DetailsScreen({
    super.key,
    required this.center,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(center['name'] ?? 'Detalles'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                center['name'] ?? 'Centro de reciclaje',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.location_on, color: Colors.green),
                title: Text(center['address'] ?? 'Dirección no disponible'),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.schedule, color: Colors.green),
                title: Text(center['schedule'] ?? 'Horario no disponible'),
              ),
              const ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.phone, color: Colors.green),
                title: Text('(55) 5555-5555'),
              ),
              const Divider(),
              const Text(
                'Materiales aceptados',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              const Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(label: Text('Celulares')),
                  Chip(label: Text('Computadoras')),
                  Chip(label: Text('Monitores')),
                  Chip(label: Text('Pilas')),
                  Chip(label: Text('Cables')),
                ],
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.navigation),
                  label: const Text('Cómo llegar'),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'En la versión final se abrirá Google Maps.',
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
