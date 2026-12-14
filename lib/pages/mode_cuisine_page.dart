import 'dart:async';
import 'package:flutter/material.dart';
import '../models/recette.dart';

// Mode cuisine : étapes une par une avec un minuteur.
class ModeCuisinePage extends StatefulWidget {
  final Recette recette;
  const ModeCuisinePage({super.key, required this.recette});
  @override
  State<ModeCuisinePage> createState() => _ModeCuisinePageState();
}

class _ModeCuisinePageState extends State<ModeCuisinePage> {
  int etape = 0;
  int secondes = 300;
  Timer? minuteur;

  String get temps {
    final m = (secondes ~/ 60).toString().padLeft(2, '0');
    final s = (secondes % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  void demarrer() {
    minuteur?.cancel();
    minuteur = Timer.periodic(const Duration(seconds: 1), (_) {
      if (secondes > 0) {
        setState(() => secondes--);
      } else {
        minuteur?.cancel();
      }
    });
  }

  @override
  void dispose() {
    minuteur?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.recette.etapes.length;
    return Scaffold(
      appBar: AppBar(title: Text('Mode cuisine - ${widget.recette.nom}')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          Text('Étape ${etape + 1}/$total',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Text(widget.recette.etapes[etape], style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 40),
          Text(temps, style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ElevatedButton(onPressed: demarrer, child: const Text('Start')),
          const Spacer(),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            ElevatedButton(
              onPressed: etape > 0 ? () => setState(() => etape--) : null,
              child: const Text('Précédent'),
            ),
            ElevatedButton(
              onPressed: etape < total - 1 ? () => setState(() => etape++) : null,
              child: const Text('Suivant'),
            ),
          ]),
        ]),
      ),
    );
  }
}
