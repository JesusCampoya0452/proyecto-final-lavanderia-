import 'package:flutter/material.dart';

class InicioScreen extends StatelessWidget {
  const InicioScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Panel de Control - Lavandería")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.people),
              label: const Text("Gestión de Clientes"),
              style: ElevatedButton.styleFrom(padding: EdgeInsets.all(20)),
              onPressed: () => Navigator.pushNamed(context, '/clientes'),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.dry_cleaning),
              label: const Text("Gestión de Servicios"),
              style: ElevatedButton.styleFrom(padding: EdgeInsets.all(20)),
              onPressed: () => Navigator.pushNamed(context, '/servicios'),
            ),
          ],
        ),
      ),
    );
  }
}