import 'package:flutter/material.dart';
import '../data/recettes_data.dart';
import '../services/frigo_service.dart';
import 'ajouter_ingredient_page.dart';
import 'details_recette_page.dart';
import 'mon_frigo_page.dart';

// Page d'accueil : recherche, recettes du jour et accès au frigo.
class AccueilPage extends StatefulWidget {
  final FrigoService service;
  const AccueilPage({super.key, required this.service});
  @override
  State<AccueilPage> createState() => _AccueilPageState();
}

class _AccueilPageState extends State<AccueilPage> {
  String recherche = '';

  @override
  Widget build(BuildContext context) {
    final liste = recettes
        .where((r) => r.nom.toLowerCase().contains(recherche.toLowerCase()))
        .toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Frigo+')),
      body: ListenableBuilder(
        listenable: widget.service,
        builder: (context, _) => Padding(
          padding: const EdgeInsets.all(15),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            TextField(
              decoration: const InputDecoration(
                  labelText: 'Recherche', prefixIcon: Icon(Icons.search)),
              onChanged: (v) => setState(() => recherche = v),
            ),
            const SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(
                      builder: (_) => AjouterIngredientPage(service: widget.service))),
              icon: const Icon(Icons.add),
              label: const Text('Ajouter un ingrédient'),
            ),
            const SizedBox(height: 20),
            const Text('Recettes du jour',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Expanded(
              child: ListView.builder(
                itemCount: liste.length,
                itemBuilder: (context, index) => Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: const Icon(Icons.restaurant, color: Colors.green),
                    title: Text(liste[index].nom),
                    subtitle: Text('${liste[index].dureeMinutes} min'),
                    onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => DetailsRecettePage(
                                service: widget.service, recette: liste[index]))),
                  ),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => MonFrigoPage(service: widget.service))),
              child: Text('Mon frigo (${widget.service.ingredients.length})'),
            ),
          ]),
        ),
      ),
    );
  }
}
