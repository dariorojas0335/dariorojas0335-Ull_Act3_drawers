import 'package:flutter/material.dart';
import 'package:myapp/screens/proyectos.dart';
import 'package:myapp/screens/materiales.dart';
import 'package:myapp/screens/empleados.dart';
import 'package:myapp/screens/clientes.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Dario's Buildings",
      debugShowCheckedModeBanner: false,
      initialRoute: '/proyectos',
      routes: {
        '/proyectos': (context) => Proyectos(
              title: "Proyectos", 
              imageUrl: 'https://raw.githubusercontent.com/dariorojas0335/Act13_images/refs/heads/main/proy_7.jpeg'
            ),
        '/materiales': (context) => Materiales(
              title: "Materiales", 
              imageUrl: 'https://raw.githubusercontent.com/dariorojas0335/Act13_images/refs/heads/main/proy_6.jpeg'
            ),
        '/empleados': (context) => Empleados(
              title: "Empleados", 
              imageUrl: 'https://raw.githubusercontent.com/dariorojas0335/Act13_images/refs/heads/main/proy_8.jpeg'
            ),
        '/clientes': (context) => Clientes(
              title: "Clientes", 
              imageUrl: 'https://raw.githubusercontent.com/dariorojas0335/Act13_images/refs/heads/main/proy_2.jpeg'
            ),
      },
    );
  }
}
