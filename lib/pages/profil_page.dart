import 'package:flutter/material.dart';
import '../services/frigo_service.dart';

// Profil de l'utilisateur et informations sur l'application.
class ProfilPage extends StatelessWidget {
  final FrigoService service;
  const ProfilPage({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListenableBuilder(
        listenable: service,
        builder: (context, _) => Padding(
          padding: const EdgeInsets.all(20),
          child: Column(children: [
            const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
            const SizedBox(height: 15),
            const Text('Badreddine Barragoub',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Text('badreddine.barragoub@monboreal.ca'),
            const SizedBox(height: 25),
            ListTile(
              leading: const Icon(Icons.kitchen),
              title: const Text('Ingrédients dans le frigo'),
              trailing: Text('${service.ingredients.length}'),
            ),
            ListTile(
              leading: const Icon(Icons.shopping_cart),
              title: const Text('Articles à acheter'),
              trailing: Text('${service.courses.length}'),
            ),
            ListTile(
              leading: const Icon(Icons.favorite),
              title: const Text('Recettes favorites'),
              trailing: Text('${service.favoris.length}'),
            ),
            const SizedBox(height: 20),
            const Text('Frigo+ — Version 1.0\nProjet final INF1083, Collège Boréal',
                textAlign: TextAlign.center),
          ]),
        ),
      ),
    );
  }
}
