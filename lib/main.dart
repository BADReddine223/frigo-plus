import 'package:flutter/material.dart';
import 'pages/menu_page.dart';
import 'services/frigo_service.dart';

// Point de départ de l'application Frigo+.
void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final FrigoService service = FrigoService();

  @override
  void initState() {
    super.initState();
    service.charger();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Frigo+',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: MenuPage(service: service),
    );
  }
}
