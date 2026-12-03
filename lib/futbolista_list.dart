import 'package:futbolistas/futbolista_card.dart';
import 'package:flutter/material.dart';
import 'futbolista_model.dart';

class FutbolistaList extends StatelessWidget {
  final List<Futbolista> futbolistas;
  const FutbolistaList(this.futbolistas, {super.key});

  @override
  Widget build(BuildContext context) {
    return _buildList(context);
  }

  ListView _buildList(context) {
    return ListView.builder(
      itemCount: futbolistas.length,
      // ignore: avoid_types_as_parameter_names
      itemBuilder: (context, int) {
        return FutbolistaCard(futbolistas[int], key: ObjectKey(futbolistas[int]));      },
    );
  }
}
