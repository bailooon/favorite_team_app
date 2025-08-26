import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SelectScreen extends StatefulWidget {
  const SelectScreen({super.key});

  @override
  State<SelectScreen> createState() => _SelectScreenState();
}

class _SelectScreenState extends State<SelectScreen> {
  List teams = [];

  @override
  void initState() {
    super.initState();
    loadTeams();
  }

Future<void> loadTeams() async {
    final String response = await rootBundle.loadString('assets/teams.json');
    final data = await json.decode(response);
    setState(() {
      teams = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Selecione o seu time"),
        centerTitle: true,),
        body: Center(
          child: ListView.builder(itemCount: teams.length,
            itemBuilder: (BuildContext context, int index){
              return ListTile(
                leading: Image.asset(teams[index]['logo']),
                title: Text(teams[index]['name']),
              );

            }
            ),
        ),
    );
  }
}
