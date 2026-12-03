import 'package:flutter/material.dart';
import 'futbolista_model.dart';
import 'futbolista_list.dart';
import 'new_futbolista_form.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mis Futbolistas',
      theme: ThemeData(brightness: Brightness.dark),
      home: const MyHomePage(
        title: 'Mis Futbolistas',
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;
  const MyHomePage({super.key, required this.title});

  @override
  // ignore: library_private_types_in_public_api
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Futbolista> futbolistas = [];
  // Posición elegida en el filtro
  String filtro = 'Todos';

  // Devuelve solo los futbolistas de la posición elegida
  List<Futbolista> get futbolistasFiltrados {
    if (filtro == 'Todos') {
      return futbolistas;
    }
    return futbolistas.where((f) => f.posicion == filtro).toList();
  }

  // Crea un botón del filtro
  Widget botonFiltro(String texto) {
    return Padding(
      padding: const EdgeInsets.all(4),
      child: ChoiceChip(
        label: Text(texto),
        selected: filtro == texto,
        onSelected: (_) {
          setState(() {
            filtro = texto;
          });
        },
      ),
    );
  }
  @override
  void initState() {
    super.initState();
    cargarFutbolistas();
  }

  Future cargarFutbolistas() async {
    var lista = await Futbolista.cargarTodos();
    setState(() {
      futbolistas = lista;
    });
  }
  Future _showNewFutbolistaForm() async {
    Futbolista nuevoFutbolista = await Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
      return const AddFutbolistaFormPage();
    }));
    futbolistas.add(nuevoFutbolista);
      setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title, style: const TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color(0xFF1B5E20),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _showNewFutbolistaForm,
          ),
        ],
      ),
      body: Container(
        color: const Color(0xFF2E7D32),
        child: Column(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  botonFiltro('Todos'),
                  botonFiltro('Portero'),
                  botonFiltro('Defensa'),
                  botonFiltro('Centrocampista'),
                  botonFiltro('Delantero'),
                ],
              ),
            ),
            Expanded(child: FutbolistaList(futbolistasFiltrados)),
          ],
        ),
      ),
    );
  }
}
