import '../models/recette.dart';

// Les recettes proposées par l'application.
const List<Recette> recettes = [
  Recette(id: 1, nom: 'Omelette', dureeMinutes: 15, budget: 'Petit budget', regime: 'Végétarien',
      ingredients: ['Œufs', 'Riz', 'Tomates'],
      etapes: ['Préparer les ingrédients', 'Mélanger les œufs', 'Couper les tomates', 'Cuire à feu moyen', 'Ajouter le riz', 'Servir chaud']),
  Recette(id: 2, nom: 'Salade', dureeMinutes: 10, budget: 'Petit budget', regime: 'Végétarien',
      ingredients: ['Tomates', 'Fromage'],
      etapes: ['Laver les tomates', 'Couper les tomates', 'Ajouter le fromage', 'Mélanger et servir']),
  Recette(id: 3, nom: 'Riz sauté', dureeMinutes: 20, budget: 'Petit budget', regime: 'Sans gluten',
      ingredients: ['Riz', 'Œufs', 'Tomates'],
      etapes: ['Cuire le riz', 'Battre les œufs', 'Faire revenir les tomates', 'Mélanger tout dans la poêle', 'Servir']),
  Recette(id: 4, nom: 'Pâtes au fromage', dureeMinutes: 25, budget: 'Moyen', regime: 'Végétarien',
      ingredients: ['Pâtes', 'Fromage', 'Lait'],
      etapes: ['Cuire les pâtes', 'Chauffer le lait', 'Ajouter le fromage', 'Mélanger avec les pâtes', 'Servir']),
  Recette(id: 5, nom: 'Soupe de tomates', dureeMinutes: 30, budget: 'Petit budget', regime: 'Végétarien',
      ingredients: ['Tomates', 'Lait'],
      etapes: ['Couper les tomates', 'Cuire 20 minutes', 'Mixer la soupe', 'Ajouter le lait', 'Servir chaude']),
];
