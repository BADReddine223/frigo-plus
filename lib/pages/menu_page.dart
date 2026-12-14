import 'package:flutter/material.dart';
import '../services/frigo_service.dart';
import 'accueil_page.dart';
import 'courses_page.dart';
import 'favoris_page.dart';
import 'mon_frigo_page.dart';
import 'profil_page.dart';
import 'recettes_page.dart';

// Navigation principale entre les écrans de l'application.
class MenuPage extends StatefulWidget {
  final FrigoService service;
  const MenuPage({super.key, required this.service});
  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  int indexPage = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      AccueilPage(service: widget.service),
      MonFrigoPage(service: widget.service),
      RecettesPage(service: widget.service),
      CoursesPage(service: widget.service),
      FavorisPage(service: widget.service),
      ProfilPage(service: widget.service),
    ];
    return Scaffold(
      body: pages[indexPage],
      bottomNavigationBar: NavigationBar(
        selectedIndex: indexPage,
        onDestinationSelected: (index) => setState(() => indexPage = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Accueil'),
          NavigationDestination(icon: Icon(Icons.kitchen), label: 'Frigo'),
          NavigationDestination(icon: Icon(Icons.restaurant), label: 'Recettes'),
          NavigationDestination(icon: Icon(Icons.shopping_cart), label: 'Courses'),
          NavigationDestination(icon: Icon(Icons.favorite), label: 'Favoris'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
