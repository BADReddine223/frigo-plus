// Une recette avec ses ingrédients et ses étapes.
class Recette {
  final int id;
  final String nom;
  final int dureeMinutes;
  final String budget;
  final String regime;
  final List<String> ingredients;
  final List<String> etapes;

  const Recette({
    required this.id,
    required this.nom,
    required this.dureeMinutes,
    required this.budget,
    required this.regime,
    required this.ingredients,
    required this.etapes,
  });
}
