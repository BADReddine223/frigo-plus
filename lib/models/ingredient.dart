// Un ingrédient dans le frigo.
class Ingredient {
  final int id;
  String nom;
  int quantite;
  String unite;

  Ingredient({required this.id, required this.nom, required this.quantite, required this.unite});

  Map<String, dynamic> toJson() => {'id': id, 'nom': nom, 'quantite': quantite, 'unite': unite};

  factory Ingredient.fromJson(Map<String, dynamic> json) => Ingredient(
        id: json['id'] as int,
        nom: json['nom'] as String,
        quantite: json['quantite'] as int,
        unite: json['unite'] as String,
      );
}
