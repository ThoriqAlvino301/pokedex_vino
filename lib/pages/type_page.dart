import 'package:flutter/material.dart';
import '../models/pokemon.dart';
import 'detail_page.dart';

class TypePage extends StatelessWidget {
  final String type;
  final List<Pokemon> list;

  const TypePage({required this.type, required this.list});

  Color getTypeColor(String type) {
    if (type.contains("Fire")) return Colors.red;
    if (type.contains("Water")) return Colors.blue;
    if (type.contains("Grass")) return Colors.green;
    if (type.contains("Electric")) return Colors.amber;
    if (type.contains("Psychic")) return Colors.purple;
    if (type.contains("Dragon")) return Colors.indigo;
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    final color = getTypeColor(type);

    return Scaffold(
      appBar: AppBar(
        title: Text(type),
        backgroundColor: color,
      ),
      body: ListView.builder(
        itemCount: list.length,
        itemBuilder: (context, index) {
          final p = list[index];

          return ListTile(
            leading: Image.asset(p.image, width: 50),
            title: Text(p.name),
            subtitle: Text(p.type),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailPage(pokemon: p),
                ),
              );
            },
          );
        },
      ),
    );
  }
}