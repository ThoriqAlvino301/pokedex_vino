import 'package:flutter/material.dart';
import '../models/pokemon.dart';

class DetailPage extends StatelessWidget {
  final Pokemon pokemon;

  const DetailPage({super.key, required this.pokemon});

  Color getTypeColor(String type) {
    if (type.contains("Fire")) return Colors.red;
    if (type.contains("Water")) return Colors.blue;
    if (type.contains("Grass")) return Colors.green;
    if (type.contains("Electric")) return Colors.amber;
    if (type.contains("Psychic")) return Colors.purple;
    if (type.contains("Dragon")) return Colors.indigo;
    if (type.contains("Fighting")) return Colors.orange;
    if (type.contains("Ghost")) return Colors.deepPurple;
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    final color = getTypeColor(pokemon.type);

    return Scaffold(
      backgroundColor: color,
      body: SafeArea(
        child: Column(
          children: [
            // BACK BUTTON
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),

            const SizedBox(height: 8),

            // NAME
            Text(
              pokemon.name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            // IMAGE
            Hero(
              tag: pokemon.name,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(26),
                child: Image.asset(
                  pokemon.image,
                  height: 190,
                  width: 250,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // CONTENT
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(34),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // TYPE
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          pokemon.type,
                          style: TextStyle(
                            color: color,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 22),

                      // DESCRIPTION
                      const Text(
                        "Description",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        pokemon.description,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.6,
                        ),
                      ),

                      const SizedBox(height: 24),

                      // BASE STATS
                      const Text(
                        "Base Stats",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),

                      const SizedBox(height: 14),

                      StatBar(label: "HP", value: pokemon.hp),
                      StatBar(label: "Atk", value: pokemon.attack),
                      StatBar(label: "Def", value: pokemon.defense),
                      StatBar(label: "Sp. Atk", value: pokemon.spAttack),
                      StatBar(label: "Sp. Def", value: pokemon.spDefense),
                      StatBar(label: "Speed", value: pokemon.speed),

                      const SizedBox(height: 24),

                      // ROLE
                      const Text(
                        "Role",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(pokemon.role),

                      const SizedBox(height: 16),

                      // WEAKNESS
                      const Text(
                        "Weakness",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(pokemon.weakness),

                      const SizedBox(height: 16),

                      // PARTNER
                      const Text(
                        "Best Partner",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(pokemon.partner),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StatBar extends StatelessWidget {
  final String label;
  final int value;

  const StatBar({
    super.key,
    required this.label,
    required this.value,
  });

  Color getStatColor() {
    switch (label.toLowerCase()) {
      case "hp":
        return Colors.green;
      case "atk":
        return Colors.red;
      case "def":
        return Colors.blue;
      case "sp. atk":
        return Colors.purple;
      case "sp. def":
        return Colors.indigo;
      case "speed":
        return Colors.amber;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final percent = (value / 150).clamp(0.0, 1.0);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          SizedBox(
            width: 65,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ),
          SizedBox(
            width: 36,
            child: Text(
              value.toString(),
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: Container(
                height: 10,
                color: Colors.grey.shade300,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: FractionallySizedBox(
                    widthFactor: percent,
                    child: Container(
                      decoration: BoxDecoration(
                        color: getStatColor(),
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}