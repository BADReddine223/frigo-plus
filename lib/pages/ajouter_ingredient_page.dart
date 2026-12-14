import 'package:flutter/material.dart';
import '../models/ingredient.dart';
import '../services/frigo_service.dart';

// Formulaire pour ajouter un ingrédient, avec validation.
class AjouterIngredientPage extends StatefulWidget {
  final FrigoService service;
  const AjouterIngredientPage({super.key, required this.service});
  @override
  State<AjouterIngredientPage> createState() => _AjouterIngredientPageState();
}

class _AjouterIngredientPageState extends State<AjouterIngredientPage> {
  final _formKey = GlobalKey<FormState>();
  final _nom = TextEditingController();
  final _quantite = TextEditingController();
  String _unite = 'pièces';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajouter un ingrédient')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(
              controller: _nom,
              decoration: const InputDecoration(labelText: 'Nom de l\'ingrédient'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Ce champ est obligatoire' : null,
            ),
            const SizedBox(height: 15),
            TextFormField(
              controller: _quantite,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Quantité'),
              validator: (v) {
                final n = int.tryParse(v ?? '');
                if (n == null || n <= 0) return 'Entrez un nombre plus grand que 0';
                return null;
              },
            ),
            const SizedBox(height: 15),
            DropdownButtonFormField<String>(
              initialValue: _unite,
              decoration: const InputDecoration(labelText: 'Unité'),
              items: ['pièces', 'kg', 'litre', 'grammes']
                  .map((u) => DropdownMenuItem(value: u, child: Text(u)))
                  .toList(),
              onChanged: (v) => setState(() => _unite = v ?? 'pièces'),
            ),
            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  widget.service.ajouterIngredient(Ingredient(
                    id: widget.service.prochainId(),
                    nom: _nom.text.trim(),
                    quantite: int.parse(_quantite.text),
                    unite: _unite,
                  ));
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Ingrédient ajouté')));
                }
              },
              child: const Text('Ajouter'),
            ),
          ]),
        ),
      ),
    );
  }
}
