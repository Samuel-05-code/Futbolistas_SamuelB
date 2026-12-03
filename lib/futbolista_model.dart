import 'dart:convert';
import 'dart:io';

class Futbolista {
  final String name;
  String? imageUrl;
  String? posicion;

  int rating = 10;

  Futbolista(this.name);

  // Descarga TODOS los futbolistas de la API y los devuelve en una lista.
  static Future<List<Futbolista>> cargarTodos() async {
    HttpClient http = HttpClient();
    var uri = Uri.https('6b08524258419b87a4397dc8.mockapi.io', '/api/fut/v1/futbolistas');
    var request = await http.getUrl(uri);
    var response = await request.close();
    var responseBody = await response.transform(utf8.decoder).join();

    List data = json.decode(responseBody);

    List<Futbolista> lista = [];
    for (var item in data) {
      Futbolista f = Futbolista(item["nombre"]);
      f.imageUrl = item["imagen"];
      f.posicion = item["posicion"];
      lista.add(f);
    }
    return lista;
  }
}
