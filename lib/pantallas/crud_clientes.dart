import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ClientesScreen extends StatefulWidget {
  const ClientesScreen({Key? key}) : super(key: key);

  @override
  _ClientesScreenState createState() => _ClientesScreenState();
}

class _ClientesScreenState extends State<ClientesScreen> {
  final CollectionReference _clientes = FirebaseFirestore.instance.collection('clientes');
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _telefonoController = TextEditingController();

  Future<void> _crearOActualizar([DocumentSnapshot? documentSnapshot]) async {
    String action = 'Crear';
    if (documentSnapshot != null) {
      action = 'Actualizar';
      _nombreController.text = documentSnapshot['nombre'];
      _telefonoController.text = documentSnapshot['telefono'];
    }

    await showModalBottomSheet(
        isScrollControlled: true,
        context: context,
        builder: (BuildContext ctx) {
          return Padding(
            padding: EdgeInsets.only(
                top: 20, left: 20, right: 20, bottom: MediaQuery.of(ctx).viewInsets.bottom + 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _nombreController,
                  decoration: const InputDecoration(labelText: 'Nombre del Cliente'),
                ),
                TextField(
                  controller: _telefonoController,
                  decoration: const InputDecoration(labelText: 'Teléfono'),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  child: Text(action == 'Crear' ? 'Guardar' : 'Actualizar'),
                  onPressed: () async {
                    final String nombre = _nombreController.text;
                    final String telefono = _telefonoController.text;
                    if (nombre.isNotEmpty && telefono.isNotEmpty) {
                      if (action == 'Crear') {
                        await _clientes.add({"nombre": nombre, "telefono": telefono});
                      }
                      if (action == 'Actualizar') {
                        await _clientes.doc(documentSnapshot!.id).update({"nombre": nombre, "telefono": telefono});
                      }
                      _nombreController.text = '';
                      _telefonoController.text = '';
                      Navigator.of(context).pop();
                    }
                  },
                )
              ],
            ),
          );
        });
  }

  Future<void> _borrarCliente(String clienteId) async {
    await _clientes.doc(clienteId).delete();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Clientes')),
      body: StreamBuilder(
        stream: _clientes.snapshots(),
        builder: (context, AsyncSnapshot<QuerySnapshot> streamSnapshot) {
          if (streamSnapshot.hasData) {
            return ListView.builder(
              itemCount: streamSnapshot.data!.docs.length,
              itemBuilder: (context, index) {
                final DocumentSnapshot documentSnapshot = streamSnapshot.data!.docs[index];
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(documentSnapshot['nombre']),
                    subtitle: Text(documentSnapshot['telefono']),
                    trailing: SizedBox(
                      width: 100,
                      child: Row(
                        children: [
                          IconButton(icon: const Icon(Icons.edit), onPressed: () => _crearOActualizar(documentSnapshot)),
                          IconButton(icon: const Icon(Icons.delete), onPressed: () => _borrarCliente(documentSnapshot.id)),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _crearOActualizar(),
        child: const Icon(Icons.add),
      ),
    );
  }
}