import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/ingredient.dart';
import '../models/recette.dart';

// Service central : ingrédients, liste de courses et favoris.
// Les données sont sauvegardées avec SharedPreferences.
class FrigoService extends ChangeNotifier {
  List<Ingredient> ingredients = [
    Ingredient(id: 1, nom: 'Œufs', quantite: 2, unite: 'pièces'),
    Ingredient(id: 2, nom: 'Tomates', quantite: 4, unite: 'pièces'),
    Ingredient(id: 3, nom: 'Riz', quantite: 1, unite: 'kg'),
    Ingredient(id: 4, nom: 'Lait', quantite: 1, unite: 'litre'),
    Ingredient(id: 5, nom: 'Fromage', quantite: 2, unite: 'pièces'),
  ];
  List<String> courses = [];
  Set<int> favoris = {};

  Future<void> charger() async {
    final prefs = await SharedPreferences.getInstance();
    final texte = prefs.getString('ingredients');
    if (texte != null) {
      final liste = jsonDecode(texte) as List;
      ingredients = liste.map((e) => Ingredient.fromJson(e as Map<String, dynamic>)).toList();
    }
    courses = prefs.getStringList('courses') ?? [];
    favoris = (prefs.getStringList('favoris') ?? []).map(int.parse).toSet();
    notifyListeners();
  }

  Future<void> _sauvegarder() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('ingredients', jsonEncode(ingredients.map((e) => e.toJson()).toList()));
    await prefs.setStringList('courses', courses);
    await prefs.setStringList('favoris', favoris.map((e) => e.toString()).toList());
  }

  void ajouterIngredient(Ingredient ingredient) {
    ingredients.add(ingredient);
    _sauvegarder();
    notifyListeners();
  }

  void modifierIngredient(Ingredient ingredient) {
    final i = ingredients.indexWhere((e) => e.id == ingredient.id);
    if (i != -1) ingredients[i] = ingredient;
    _sauvegarder();
    notifyListeners();
  }

  void supprimerIngredient(int id) {
    ingredients.removeWhere((e) => e.id == id);
    _sauvegarder();
    notifyListeners();
  }

  void changerQuantite(Ingredient ingredient, int changement) {
    ingredient.quantite += changement;
    if (ingredient.quantite < 0) ingredient.quantite = 0;
    _sauvegarder();
    notifyListeners();
  }

  int prochainId() => ingredients.isEmpty
      ? 1
      : ingredients.map((e) => e.id).reduce((a, b) => a > b ? a : b) + 1;

  bool aIngredient(String nom) =>
      ingredients.any((e) => e.nom.toLowerCase() == nom.toLowerCase() && e.quantite > 0);

  List<String> ingredientsManquants(Recette recette) =>
      recette.ingredients.where((nom) => !aIngredient(nom)).toList();

  void ajouterCourse(String nom) {
    if (!courses.contains(nom)) courses.add(nom);
    _sauvegarder();
    notifyListeners();
  }

  void supprimerCourse(String nom) {
    courses.remove(nom);
    _sauvegarder();
    notifyListeners();
  }

  void basculerFavori(int recetteId) {
    if (favoris.contains(recetteId)) {
      favoris.remove(recetteId);
    } else {
      favoris.add(recetteId);
    }
    _sauvegarder();
    notifyListeners();
  }
}
