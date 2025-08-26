import 'package:favorite_team_app/routes.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Meu time Favorito"),
        centerTitle: true),
      body: Center(
        child: ElevatedButton.icon(
          icon: Image.asset('assets/escudo time preto.jpeg'),
          onPressed: () {
            Navigator.pushReplacementNamed(context, Routes.select);
          },
          label: Text(""),
        ),
      ),
    );
  }
}
