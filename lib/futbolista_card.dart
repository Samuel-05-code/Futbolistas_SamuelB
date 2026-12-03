import 'package:futbolistas/futbolista_model.dart';
import 'futbolista_detail_page.dart';
import 'package:flutter/material.dart';


class FutbolistaCard extends StatefulWidget {
  final Futbolista futbolista;

  const FutbolistaCard(this.futbolista, {super.key});

  @override
  // ignore: library_private_types_in_public_api, no_logic_in_create_state
  _FutbolistaCardState createState() => _FutbolistaCardState(futbolista);
}

class _FutbolistaCardState extends State<FutbolistaCard> {
  Futbolista futbolista;

  _FutbolistaCardState(this.futbolista);

  Widget get futbolistaImage {
    var futbolistaAvatar = Hero(
      tag: futbolista,
      child: ClipOval(
        child: Image.network(
          futbolista.imageUrl ?? '',
          width: 100.0,
          height: 100.0,
          fit: BoxFit.cover,
          // Si la imagen no carga, se muestra un balón en su lugar
          errorBuilder: (context, error, stackTrace) {
            return Container(
              width: 100.0,
              height: 100.0,
              color: Colors.black54,
              alignment: Alignment.center,
              child: const Icon(Icons.sports_soccer, size: 50, color: Colors.white),
            );
          },
        ),
      ),
    );

    return futbolistaAvatar;
  }


  Widget get futbolistaCard {
    return Positioned(
      left: 50.0,
      right: 0.0,
      child: SizedBox(
        height: 115,
        child: Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
          color: const Color(0xFFF8F8F8),
          child: Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 8, left: 64),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                // FittedBox hace la letra más pequeña si el nombre no cabe en una línea
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    widget.futbolista.name,
                    maxLines: 1,
                    style: const TextStyle(color: Color(0xFF000600), fontSize: 24.0),
                  ),
                ),
                Row(
                  children: <Widget>[
                    const Icon(Icons.star, color: Color(0xFF000600)),
                    Text(': ${widget.futbolista.rating}/10', style: const TextStyle(color: Color(0xFF000600), fontSize: 14.0))
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  showFutbolistaDetailPage() async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (context) {
      return FutbolistaDetailPage(futbolista);
    }));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => showFutbolistaDetailPage(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: SizedBox(
          height: 115.0,
          child: Stack(
            children: <Widget>[
              futbolistaCard,
              Positioned(top: 7.5, child: futbolistaImage),
            ],
          ),
        ),
      ),
    );
  }
}
