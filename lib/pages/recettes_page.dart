import 'package:flutter/material.dart';
import '../data/recettes_data.dart';
import '../services/frigo_service.dart';
import 'details_recette_page.dart';

// Liste des recettes avec filtres Temps / Budget / Régime.
class RecettesPage extends StatefulWidget {
  final FrigoService service;
  const RecettesPage({super.key, required this.service});
  @override
  State<RecettesPage> createState() => _RecettesPageState();
}

class _RecettesPageState extends State<RecettesPage> {
  String filtre = 'Toutes';

  @override
  Widget build(BuildContext context) {
    final liste = recettes.where((r) {
      if (filtre == 'Temps') return r.dureeMinutes <= 15;
      if (filtre == 'Budget') return r.budget == 'Petit budget';
      if (filtre == 'Régime') return r.regime == 'Végétarien';
      return true;
    }).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Recettes')),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(10),
          child: Wrap(spacing: 8, children: [
            for (final f in ['Toutes', 'Temps', 'Budget', 'Régime'])
              ChoiceChip(
                label: Text(f),
                selected: filtre == f,
                onSelected: (_) => setState(() => filtre = f),
              ),
          ]),
        ),
        Expanded(
          child: ListenableBuilder(
            listenable: widget.service,
            builder: (context, _) => ListView.builder(
              itemCount: liste.length,
              itemBuilder: (context, index) {
                final recette = liste[index];
                final manquants = widget.service.ingredientsManquants(recette).length;
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: const Icon(Icons.restaurant, color: Colors.green),
                    title: Text(recette.nom,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(
                        '${recette.dureeMinutes} min • $manquants ingrédient(s) manquant(s)'),
                    trailing: IconButton(
                      icon: Icon(widget.service.favoris.contains(recette.id)
                          ? Icons.favorite
                          : Icons.favorite_border),
                      onPressed: () => widget.service.basculerFavori(recette.id),
                    ),
                    onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => DetailsRecettePage(
                                service: widget.service, recette: recette))),
                  ),
                );
              },
            ),
          ),
        ),
      ]),
    );
  }
}
