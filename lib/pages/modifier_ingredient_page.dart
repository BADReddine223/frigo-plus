import 'package:flutter/material.dart';
import '../models/ingredient.dart';
import '../services/frigo_service.dart';

// Formulaire pour modifier un ingrédient existant.
class ModifierIngredientPage extends StatefulWidget {
  final FrigoService service;
  final Ingredient ingredient;
  const ModifierIngredientPage({super.key, required this.service, required this.ingredient});
  @override
  State<ModifierIngredientPage> createState() => _ModifierIngredientPageState();
}

class _ModifierIngredientPageState extends State<ModifierIngredientPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nom;
  late final TextEditingController _quantite;

  @override
  void initState() {
    super.initState();
    _nom = TextEditingController(text: widget.ingredient.nom);
    _quantite = TextEditingController(text: widget.ingredient.quantite.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Modifier l\'ingrédient')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(
              controller: _nom,
              decoration: const InputDecoration(labelText: 'Nom'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Ce champ est obligatoire' : null,
            ),
            const SizedBox(height: 15),
            TextFormField(
              controller: _quantite,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Quantité'),
              validator: (v) {
                final n = int.tryParse(v ?? '');
                if (n == null || n < 0) return 'Entrez un nombre valide';
                return null;
              },
            ),
            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  widget.service.modifierIngredient(Ingredient(
                    id: widget.ingredient.id,
                    nom: _nom.text.trim(),
                    quantite: int.parse(_quantite.text),
                    unite: widget.ingredient.unite,
                  ));
                  Navigator.pop(context);
                }
              },
              child: const Text('Enregistrer'),
            ),
          ]),
        ),
      ),
    );
  }
}
