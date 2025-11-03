import 'package:flutter/material.dart';
import '../components/header.dart';
import '../components/competence_card.dart';
import '../components/project_card.dart';
import 'package:url_launcher/url_launcher.dart';


class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  final List<Map<String, dynamic>> competences = [
    {'icone': Icons.code, 'titre': 'Flutter'},
    {'icone': Icons.storage, 'titre': 'Firebase'},
    {'icone': Icons.phone_android, 'titre': 'UI Mobile'},
    {'icone': Icons.bug_report, 'titre': 'Debugging'},
    {'icone': Icons.lightbulb_outline, 'titre': 'Résolution de problèmes'},
  ];

  final List<Map<String, String>> projets = [
    {
      'titre': 'App météo',
      'description': 'Application Flutter pour consulter la météo en temps réel.',
      'image': 'assets/projet_meteo.jpg'
    },
    {
      'titre': 'To-Do List',
      'description': 'Gestionnaire de tâches avec interface épurée.',
      'image': 'assets/projet_todo.jpg'
    },
    {
      'titre': 'Portfolio Web',
      'description': 'Site web personnel développé avec Flutter Web.',
      'image': 'assets/projet_portfolio.jpg'
    },
  ];

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void envoyerEmail() async {
    final Uri emailUri = Uri(
      scheme: 'EMAIL',
      path: 'ndiaye23inf@gmail.com', // à personnaliser avec ton adresse
      query: 'subject=Contact via Portfolio Flutter',
    );

    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    } else {
      throw 'Impossible d’ouvrir le client mail.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Mon Portfolio'),
          backgroundColor: Colors.teal[700],
          centerTitle: true,
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1565C0), Color(0xFF64B5F6)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Header(
                  name: 'Ousseynou DIOP',
                  subtitle: 'Développeur Flutter',
                  assetImagePath: 'assets/photo_profil.jpg',
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.blueAccent,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Voir le portfolio',
                    style: TextStyle(
                        fontSize: 16.0, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 40.0),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '💼 Compétences',
                        style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                      const SizedBox(height: 10),
                      Column(
                        children: competences.map((comp) {
                          return CompetenceCard(
                            icone: comp['icone'],
                            titre: comp['titre'],
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '📦 Projets réalisés',
                        style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                      const SizedBox(height: 10),
                      Column(
                        children: projets.map((projet) {
                          return ProjectCard(
                            titre: projet['titre']!,
                            description: projet['description']!,
                            image: projet['image']!,
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                // --- Section Contact ---
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Text(
                        '💬 Un projet en tête ? Discutons-en !',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton.icon(
                        onPressed: envoyerEmail,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.teal[700],
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        icon: const Icon(Icons.email),
                        label: const Text(
                          'Me contacter',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton.icon(
                        onPressed: () async {
                          final Uri whatsappUri = Uri.parse('https://wa.me/221771234567'); // ton numéro
                          if (await canLaunchUrl(whatsappUri)) {
                            await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
                          } else {
                            throw 'Impossible d’ouvrir WhatsApp.';
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal[700],
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        icon: const Icon(Icons.chat),
                        label: const Text(
                          'Discuter sur WhatsApp',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
