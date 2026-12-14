import 'package:flutter/material.dart';
import '../models/recette.dart';
import '../services/frigo_service.dart';
import 'mode_cuisine_page.dart';

// Détail d'une recette : ingrédients, manquants et cuisson.
class DetailsRecettePage extends StatelessWidget {
  final FrigoService service;
  final Recette recette;
  const DetailsRecettePage({super.key, required this.service, required this.recette});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(recette.nom), actions: [
        ListenableBuilder(
          listenable: service,
          builder: (context, _) => IconButton(
            icon: Icon(service.favoris.contains(recette.id)
                ? Icons.favorite
                : Icons.favorite_border),
            onPressed: () => service.basculerFavori(recette.id),
          ),
        ),
      ]),
      body: ListenableBuilder(
        listenable: service,
        builder: (context, _) {
          final manquants = service.ingredientsManquants(recette);
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(recette.nom,
                  style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('${recette.dureeMinutes} min • ${recette.budget} • ${recette.regime}'),
              const SizedBox(height: 20),
              const Text('Ingrédients',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ...recette.ingredients.map((nom) => ListTile(
                    leading: Icon(
                        service.aIngredient(nom) ? Icons.check_circle : Icons.cancel,
                        color: service.aIngredient(nom) ? Colors.green : Colors.red),
                    title: Text(nom),
                    subtitle: Text(service.aIngredient(nom) ? 'Dans le frigo' : 'Manquant'),
                  )),
              const SizedBox(height: 15),
              if (manquants.isNotEmpty)
                ElevatedButton(
                  onPressed: () {
                    for (final nom in manquants) {
                      service.ajouterCourse(nom);
                    }
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Text('Ingrédients manquants ajoutés aux courses')));
                  },
                  child: const Text('+ Ajouter les manquants'),
                ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => ModeCuisinePage(recette: recette))),
                child: const Text('Commencer à cuisiner'),
              ),
            ]),
          );
        },
      ),
    );
  }
}
