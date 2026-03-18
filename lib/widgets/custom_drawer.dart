import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.green,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Dario's Buildings",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text("Av. Principal #123", style: TextStyle(color: Colors.white)),
                      Text("Tel: +123 456 789", style: TextStyle(color: Colors.white)),
                      Text("contacto@darios.com", style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
                SizedBox(width: 16),
                CircleAvatar(
                  radius: 35,
                  backgroundImage: NetworkImage('https://github.com/identicons/darios.png'),
                ),
              ],
            ),
          ),
          _createItem(context, Icons.build, "Proyectos", '/proyectos'),
          _createItem(context, Icons.category, "Materiales", '/materiales'),
          _createItem(context, Icons.people, "Empleados", '/empleados'),
          _createItem(context, Icons.assignment_ind, "Clientes", '/clientes'),
        ],
      ),
    );
  }

  Widget _createItem(BuildContext context, IconData icon, String text, String route) {
    return ListTile(
      leading: Icon(icon, color: Colors.green),
      title: Text(text),
      onTap: () {
        Navigator.pop(context);
        Navigator.pushReplacementNamed(context, route);
      },
    );
  }
}
