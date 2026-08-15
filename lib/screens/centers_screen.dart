import 'package:flutter/material.dart';
 
import '../models/center.dart';

import '../services/center_service.dart';

import 'details_screen.dart';
 
class CentersScreen extends StatefulWidget {

  const CentersScreen({super.key});
 
  @override

  State<CentersScreen> createState() => _CentersScreenState();

}
 
class _CentersScreenState extends State<CentersScreen> {

  final CenterService _centerService = const CenterService();
 
  late List<RecyclingCenter> _centers;
 
  @override

  void initState() {

    super.initState();

    _centers = _centerService.getAllCenters();

  }
 
  void _search(String value) {

    setState(() {

      _centers = _centerService.searchCenters(value);

    });

  }
 
  String _getType(CenterType type) {

    switch (type) {

      case CenterType.metals:

        return 'Compra de metales';
 
      case CenterType.recycling:

        return 'Centro de reciclaje';
 
      case CenterType.cardboard:

        return 'Reciclaje de cartón';
 
      case CenterType.electronicWaste:

        return 'Residuos tecnológicos';
 
      case CenterType.collectionPoint:

        return 'Punto de acopio';

    }

  }
 
  @override

  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text('Centros investigados'),

      ),

      body: Column(

        children: [

          Padding(

            padding: const EdgeInsets.all(16),

            child: TextField(

              onChanged: _search,

              decoration: InputDecoration(

                hintText: 'Buscar centro...',

                prefixIcon: const Icon(Icons.search),

                border: OutlineInputBorder(

                  borderRadius: BorderRadius.circular(15),

                ),

              ),

            ),

          ),
 
          Padding(

            padding: const EdgeInsets.symmetric(horizontal: 16),

            child: Card(

              color: Colors.amber.shade50,

              child: const Padding(

                padding: EdgeInsets.all(14),

                child: Row(

                  children: [

                    Icon(

                      Icons.info_outline,

                      color: Colors.orange,

                    ),

                    SizedBox(width: 12),

                    Expanded(

                      child: Text(

                        'Estos establecimientos forman parte de la '

                        'investigación de campo. La recepción de residuos '

                        'tecnológicos todavía requiere verificación.',

                      ),

                    ),

                  ],

                ),

              ),

            ),

          ),
 
          const SizedBox(height: 8),
 
          Expanded(

            child: _centers.isEmpty

                ? const Center(

                    child: Text(

                      'No se encontraron establecimientos.',

                    ),

                  )

                : ListView.builder(

                    padding: const EdgeInsets.all(12),

                    itemCount: _centers.length,

                    itemBuilder: (context, index) {

                      final RecyclingCenter center =

                          _centers[index];
 
                      return Card(

                        margin: const EdgeInsets.only(bottom: 12),

                        child: ListTile(

                          contentPadding: const EdgeInsets.all(14),
 
                          leading: const CircleAvatar(

                            child: Icon(Icons.recycling),

                          ),
 
                          title: Text(

                            center.name,

                            style: const TextStyle(

                              fontWeight: FontWeight.bold,

                            ),

                          ),
 
                          subtitle: Padding(

                            padding: const EdgeInsets.only(top: 8),

                            child: Column(

                              crossAxisAlignment:

                                  CrossAxisAlignment.start,

                              children: [

                                Text(center.area),
 
                                const SizedBox(height: 5),
 
                                Text(_getType(center.type)),
 
                                const SizedBox(height: 7),
 
                                Row(

                                  children: [

                                    Icon(

                                      center.electronicWasteVerified

                                          ? Icons.verified

                                          : Icons.warning_amber,

                                      size: 18,

                                      color:

                                          center.electronicWasteVerified

                                              ? Colors.green

                                              : Colors.orange,

                                    ),
 
                                    const SizedBox(width: 5),
 
                                    Expanded(

                                      child: Text(

                                        center

                                                .electronicWasteVerified

                                            ? 'Recepción de electrónicos verificada'

                                            : 'Electrónicos pendientes de verificar',

                                      ),

                                    ),

                                  ],

                                ),

                              ],

                            ),

                          ),
 
                          trailing: const Icon(

                            Icons.arrow_forward_ios,

                            size: 18,

                          ),
 
                          onTap: () {

                            Navigator.push(

                              context,

                              MaterialPageRoute(

                                builder: (context) =>

                                    DetailsScreen(

                                  center: center,

                                ),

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
 