import 'package:flutter/material.dart';

class EstudiosView extends StatelessWidget {
  final List<Map<String, String>> bachiller = [
    {
      'titulo': 'Bachillerato',
      'institucion': 'Liceo Alejandro de Humboldt',
      'año': '2017',
    },
  ];

  final List<Map<String, String>> tecnologo = [
    {
      'titulo': 'Tecnico en Agroindustria',
      'institucion': 'SENA',
      'año': '2017',
    },
    {'titulo': 'tecnico en sistemas ', 'institucion': 'SENA', 'año': '2019'},
    {
      'titulo': 'Tecnólogo en Desarrollo de Software',
      'institucion': 'SENA',
      'año': '2025',
    },
  ];

  final List<Map<String, String>> cursos = [
    {
      'titulo': 'Curso de mantenimiento de equipos',
      'institucion': 'instituto tecnico superar',
      'año': '2016',
    },
  ];

  Widget buildList(String title, List<Map<String, String>> data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 12),
          child: Text(
            title,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: data.length,
          itemBuilder: (context, index) {
            final item = data[index];
            return ListTile(
              title: Text(item['titulo']!),
              subtitle: Text('${item['institucion']} • ${item['año']}'),
            );
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('Estudios')),
    body: SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          buildList('Bachillerato', bachiller),
          buildList('Tecnólogo', tecnologo),
          buildList('Cursos', cursos),
        ],
      ),
    ),
  );
}
