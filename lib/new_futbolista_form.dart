import 'package:futbolistas/futbolista_model.dart';
import 'package:flutter/material.dart';

class AddFutbolistaFormPage extends StatefulWidget {
  const AddFutbolistaFormPage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _AddFutbolistaFormPageState createState() => _AddFutbolistaFormPageState();
}

class _AddFutbolistaFormPageState extends State<AddFutbolistaFormPage> {
  TextEditingController nameController = TextEditingController();
  String posicion = 'Delantero';

  void submitPup(BuildContext context) {
    if (nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: Colors.redAccent,
        content: Text('Escribe el nombre del futbolista'),
      ));
    } else {
      // Creamos un futbolista NUEVO con los datos del formulario
      var nuevoFutbolista = Futbolista(nameController.text);
      nuevoFutbolista.posicion = posicion;
      // Avatar con sus iniciales. Como ya tiene imagen, no se busca nada en la API.
      nuevoFutbolista.imageUrl =
      'https://ui-avatars.com/api/?name=${Uri.encodeComponent(nameController.text)}&background=1B5E20&color=ffffff&size=256';
      Navigator.of(context).pop(nuevoFutbolista);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Añadir futbolista'),
        backgroundColor: const Color(0xFF1B5E20),
      ),
      body: Container(
        color: const Color(0xFFC8E6C9),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 32.0),
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: TextField(
                controller: nameController,
                style: const TextStyle(color: Colors.black),
                decoration: const InputDecoration(
                  labelText: 'Nombre del futbolista',
                  labelStyle: TextStyle(color: Colors.black),
                ),
              ),
            ),
            DropdownButton<String>(
              value: posicion,
              isExpanded: true,
              dropdownColor: Colors.white,
              style: const TextStyle(color: Colors.black, fontSize: 16),
              items: const [
                DropdownMenuItem(value: 'Portero', child: Text('Portero')),
                DropdownMenuItem(value: 'Defensa', child: Text('Defensa')),
                DropdownMenuItem(value: 'Centrocampista', child: Text('Centrocampista')),
                DropdownMenuItem(value: 'Delantero', child: Text('Delantero')),
              ],
              onChanged: (valor) {
                setState(() {
                  posicion = valor!;
                });
              },
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Builder(
                builder: (context) {
                  return ElevatedButton(
                    onPressed: () => submitPup(context),
                    child: const Text('Añadir'),
                  );
                },
              ),
            )
          ]),
        ),
      ),
    );
  }
}