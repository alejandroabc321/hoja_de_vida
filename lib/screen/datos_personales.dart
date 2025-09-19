import 'package:flutter/material.dart';

class DatosPersonalesView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Datos Personales')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 90,
              backgroundImage: AssetImage('assets/foto.jpg'),
            ),
            SizedBox(height: 20),
            Text('Nombres: Alejandro'),
            Text('Apellidos: jIMENEZ'),
            Text('Dirección: CaRRERA 20 # 15D -14 , Popayán'),
            Text('Teléfono: +57 3218774665'),
            Text('Email: alejandro@gamail.com'),
          ],
        ),
      ),
    );
  }
}
