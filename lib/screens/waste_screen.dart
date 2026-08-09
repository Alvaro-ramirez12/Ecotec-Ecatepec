import 'package:flutter/material.dart';
 
class WasteScreen extends StatelessWidget {
  const WasteScreen({super.key});
 
  @override
  Widget build(BuildContext context) {
    final List<String> residuos = [
      "Celulares",
      "Computadoras",
      "Monitores",
      "Pilas",
      "Cables",
      "Cartuchos",
      "Impresoras",
      "Bocinas",
    ];
 
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tipos de residuos"),
      ),
      body: ListView.builder(
        itemCount: residuos.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 5,
            ),
            child: ListTile(
              leading: const Icon(
                Icons.recycling,
                color: Colors.green,
              ),
              title: Text(residuos[index]),
              trailing: const Icon(Icons.arrow_forward_ios),
 
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) {
                    return AlertDialog(
                      title: Text(residuos[index]),
                      content: Text(
                        "Los ${residuos[index]} contienen materiales que pueden reciclarse y reutilizarse para disminuir la contaminación ambiental.",
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text("Cerrar"),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
