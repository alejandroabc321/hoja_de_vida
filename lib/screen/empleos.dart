import 'package:flutter/material.dart';

final empleos = [
  {
    'cargo': 'Taxista',
    'empresa': 'Servitaxi S.A.S.',
    'periodo': '2015 - 2022',
    'descripcion':
        'Conductor responsable del transporte urbano, atención al cliente y manejo de rutas en la ciudad.',
  },
];

class EmpleosView extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('Experiencia Laboral')),
    body: ListView.builder(
      itemCount: empleos.length,
      itemBuilder:
          (context, i) => Card(
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            elevation: 3,
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    empleos[i]['cargo']!,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    empleos[i]['empresa']!,
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                  Text(
                    empleos[i]['periodo']!,
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  SizedBox(height: 8),
                  Text(empleos[i]['descripcion']!),
                ],
              ),
            ),
          ),
    ),
  );
}
