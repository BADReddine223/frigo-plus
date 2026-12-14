import 'package:flutter/material.dart';
import '../data/recettes_data.dart';
import '../services/frigo_service.dart';
import 'details_recette_page.dart';

// Recettes marquées comme favorites.
class FavorisPage extends StatelessWidget {
  final FrigoService service;
  const FavorisPage({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favoris')),
      body: ListenableBuilder(
        listenable: service,
        builder: (context, _) {
          final liste = recettes.where((r) => service.favoris.contains(r.id)).toList();
          if (liste.isEmpty) {
            return const Center(child: Text('Aucune recette favorite'));
          }
          return ListView.builder(
            itemCount: liste.length,
            itemBuilder: (context, index) => Card(
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const Icon(Icons.favorite, color: Colors.red),
                title: Text(liste[index].nom),
                subtitle: Text('${liste[index].dureeMinutes} min'),
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            DetailsRecettePage(service: service, recette: liste[index]))),
              ),
            ),
          );
        },
      ),
    );
  }
}
