import 'package:flutter/material.dart';
import '../services/frigo_service.dart';

// Liste de courses : ajouter, cocher et supprimer.
class CoursesPage extends StatefulWidget {
  final FrigoService service;
  const CoursesPage({super.key, required this.service});
  @override
  State<CoursesPage> createState() => _CoursesPageState();
}

class _CoursesPageState extends State<CoursesPage> {
  final _controleur = TextEditingController();
  final Set<String> _achetes = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Liste de courses')),
      body: ListenableBuilder(
        listenable: widget.service,
        builder: (context, _) => Column(children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: Row(children: [
              Expanded(
                child: TextField(
                  controller: _controleur,
                  decoration: const InputDecoration(labelText: 'Ajouter un article'),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.add_circle, color: Colors.green),
                onPressed: () {
                  if (_controleur.text.trim().isNotEmpty) {
                    widget.service.ajouterCourse(_controleur.text.trim());
                    _controleur.clear();
                  }
                },
              ),
            ]),
          ),
          Expanded(
            child: widget.service.courses.isEmpty
                ? const Center(child: Text('Aucun article à acheter'))
                : ListView.builder(
                    itemCount: widget.service.courses.length,
                    itemBuilder: (context, index) {
                      final article = widget.service.courses[index];
                      return CheckboxListTile(
                        title: Text(article),
                        value: _achetes.contains(article),
                        onChanged: (v) => setState(() {
                          if (v == true) {
                            _achetes.add(article);
                          } else {
                            _achetes.remove(article);
                          }
                        }),
                        secondary: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => widget.service.supprimerCourse(article),
                        ),
                      );
                    },
                  ),
          ),
        ]),
      ),
    );
  }
}
