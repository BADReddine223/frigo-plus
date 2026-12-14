import 'package:flutter/material.dart';
import '../services/frigo_service.dart';
import 'ajouter_ingredient_page.dart';
import 'modifier_ingredient_page.dart';
import 'recettes_page.dart';

// Liste des ingrédients du frigo, avec + / - et suppression.
class MonFrigoPage extends StatelessWidget {
  final FrigoService service;
  const MonFrigoPage({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mon frigo')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => AjouterIngredientPage(service: service))),
        icon: const Icon(Icons.add),
        label: const Text('Ajouter'),
      ),
      body: ListenableBuilder(
        listenable: service,
        builder: (context, _) {
          if (service.ingredients.isEmpty) {
            return const Center(child: Text('Le frigo est vide'));
          }
          return Column(children: [
            Expanded(
              child: ListView.builder(
                itemCount: service.ingredients.length,
                itemBuilder: (context, index) {
                  final ingredient = service.ingredients[index];
                  return Card(
                    margin: const EdgeInsets.all(10),
                    child: ListTile(
                      leading: const Icon(Icons.kitchen, color: Colors.green),
                      title: Text(ingredient.nom,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text('${ingredient.quantite} ${ingredient.unite}'),
                      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                        IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: () => service.changerQuantite(ingredient, -1)),
                        Text('${ingredient.quantite}'),
                        IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: () => service.changerQuantite(ingredient, 1)),
                        IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => ModifierIngredientPage(
                                        service: service, ingredient: ingredient)))),
                        IconButton(
                            icon: const Icon(Icons.close, color: Colors.red),
                            onPressed: () => service.supprimerIngredient(ingredient.id)),
                      ]),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: ElevatedButton(
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => RecettesPage(service: service))),
                child: const Text('Trouver des recettes →'),
              ),
            ),
          ]);
        },
      ),
    );
  }
}
