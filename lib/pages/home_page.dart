import 'package:flutter/material.dart';
import '../components/competence_card.dart';
import 'about_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mon Portfolio')),
      body: SingleChildScrollView(
        child: Column(
          children: const [
            CompetenceCard(icone: Icons.code, titre: 'Flutter'),
            CompetenceCard(icone: Icons.bug_report, titre: 'Debugging'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AboutPage()),
          );
        },
        child: const Icon(Icons.info_outline),
      ),
    );
  }
}
