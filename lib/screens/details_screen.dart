import 'package:flutter/material.dart';

import 'package:url_launcher/url_launcher.dart';
 
import '../models/center.dart';
 
class DetailsScreen extends StatelessWidget {

  final RecyclingCenter center;
 
  const DetailsScreen({

    super.key,

    required this.center,

  });
 
  Future<void> _openMaps(BuildContext context) async {

    final Uri uri = Uri.parse(center.mapsUrl);
 
    final bool opened = await launchUrl(

      uri,

      mode: LaunchMode.externalApplication,

    );
 
    if (!opened && context.mounted) {

      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(

          content: Text(

            'No fue posible abrir la ubicación.',

          ),

        ),

      );

    }

  }
 
  @override

  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text('Información del punto'),

      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Text(

              center.name,

              style: const TextStyle(

                fontSize: 24,

                fontWeight: FontWeight.bold,

              ),

            ),
 
            const SizedBox(height: 20),
 
            ListTile(

              contentPadding: EdgeInsets.zero,

              leading: const Icon(Icons.location_on),

              title: const Text('Zona'),

              subtitle: Text(center.area),

            ),
 
            ListTile(

              contentPadding: EdgeInsets.zero,

              leading: const Icon(Icons.schedule),

              title: const Text('Horario'),

              subtitle: Text(center.schedule),

            ),
 
            ListTile(

              contentPadding: EdgeInsets.zero,

              leading: const Icon(Icons.phone),

              title: const Text('Contacto'),

              subtitle: Text(center.phone),

            ),
 
            const Divider(),
 
            const SizedBox(height: 10),
 
            const Text(

              'Residuos tecnológicos',

              style: TextStyle(

                fontSize: 20,

                fontWeight: FontWeight.bold,

              ),

            ),
 
            const SizedBox(height: 10),
 
            Card(

              color: center.electronicWasteVerified

                  ? Colors.green.shade50

                  : Colors.amber.shade50,

              child: Padding(

                padding: const EdgeInsets.all(15),

                child: Row(

                  children: [

                    Icon(

                      center.electronicWasteVerified

                          ? Icons.verified

                          : Icons.warning_amber,

                      color: center.electronicWasteVerified

                          ? Colors.green

                          : Colors.orange,

                    ),
 
                    const SizedBox(width: 12),
 
                    Expanded(

                      child: Text(

                        center.electronicWasteVerified

                            ? 'La recepción de residuos tecnológicos '

                                'ha sido verificada.'

                            : 'Todavía no se ha confirmado que este '

                                'establecimiento reciba residuos tecnológicos.',

                      ),

                    ),

                  ],

                ),

              ),

            ),
 
            const SizedBox(height: 20),
 
            if (center.acceptedWaste.isNotEmpty) ...[

              const Text(

                'Materiales confirmados',

                style: TextStyle(

                  fontWeight: FontWeight.bold,

                ),

              ),
 
              const SizedBox(height: 10),
 
              Wrap(

                spacing: 8,

                runSpacing: 8,

                children: center.acceptedWaste

                    .map(

                      (waste) => Chip(

                        label: Text(waste),

                      ),

                    )

                    .toList(),

              ),
 
              const SizedBox(height: 20),

            ],
 
            const Divider(),
 
            ListTile(

              contentPadding: EdgeInsets.zero,

              leading: const Icon(Icons.fact_check),

              title: const Text(

                'Método de investigación',

              ),

              subtitle: Text(center.verificationMethod),

            ),
 
            const SizedBox(height: 10),
 
            Text(

              center.notes,

              style: const TextStyle(

                color: Colors.grey,

              ),

            ),
 
            const SizedBox(height: 30),
 
            SizedBox(

              width: double.infinity,

              child: ElevatedButton.icon(

                onPressed: () {

                  _openMaps(context);

                },

                icon: const Icon(Icons.map),

                label: const Text('Ver ubicación'),

              ),

            ),

          ],

        ),

      ),

    );

  }

}
 