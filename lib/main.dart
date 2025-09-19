import 'package:flutter/material.dart';
import 'screen/datos_personales.dart';
import 'screen/estudios.dart';
import 'screen/empleos.dart';

void main() => runApp(HojaVidaApp());

class HojaVidaApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hoja de Vida',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeView(),
    );
  }
}

class HomeView extends StatelessWidget {
  final List<String> menuItems = ['Datos Personales', 'Estudios', 'Empleos'];
  final List<Widget> views = [
    DatosPersonalesView(),
    EstudiosView(),
    EmpleosView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Menú Principal')),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Panel de Usuario',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(title: Text('Inicio')),
            ListTile(title: Text('Panel de usuario')),
            ListTile(title: Text('Acerca de')),
            ListTile(title: Text('Correo')),
            ListTile(title: Text('Salir')),
          ],
        ),
      ),
      body: ListView.builder(
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(menuItems[index]),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => views[index]),
              );
            },
          );
        },
      ),
    );
  }
}
