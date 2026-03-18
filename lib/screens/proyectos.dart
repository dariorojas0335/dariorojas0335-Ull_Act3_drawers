import 'package:flutter/material.dart';
import '../widgets/custom_drawer.dart';

class Proyectos extends StatelessWidget {
  final String title;
  final String imageUrl;

  Proyectos({required this.title, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: Colors.green),
      drawer: CustomDrawer(),
      body: Center(
        child: Image.network(
          imageUrl,
          width: 200,
          height: 200,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
