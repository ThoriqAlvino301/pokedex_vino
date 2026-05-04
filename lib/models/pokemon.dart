class Pokemon {
  final String name;
  final String type;
  final String description;
  final String role;
  final String weakness;
  final String partner;
  final String image;

  final int hp;
  final int attack;
  final int defense;
  final int spAttack;
  final int spDefense;
  final int speed;

  const Pokemon({
    required this.name,
    required this.type,
    required this.description,
    required this.role,
    required this.weakness,
    required this.partner,
    required this.image,
    required this.hp,
    required this.attack,
    required this.defense,
    required this.spAttack,
    required this.spDefense,
    required this.speed,
  });
}