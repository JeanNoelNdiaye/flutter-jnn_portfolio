import 'package:flutter/material.dart';
import '../components/competence_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portfolio Flutter',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: Colors.white,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.black87),
        ),
        fontFamily: 'Montserrat', // police personnalisée
      ),
      home: const ProfilPage(),
    );
  }
}

class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  // --- Données des compétences ---
  final List<Map<String, dynamic>> competences = [
    {'icone': Icons.code, 'titre': 'Flutter'},
    {'icone': Icons.storage, 'titre': 'Firebase'},
    {'icone': Icons.phone_android, 'titre': 'UI Mobile'},
    {'icone': Icons.bug_report, 'titre': 'Debugging'},
    {'icone': Icons.lightbulb_outline, 'titre': 'Résolution de problèmes'},
  ];
  // --- Données des projets ---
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

  Widget _buildProjetCard(Map<String, String> projet) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.teal),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              projet['image'] ?? '',
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  projet['titre'] ?? '',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
                const SizedBox(height: 8),
                Text(projet['description'] ?? ''),
              ],
            ),
          ),
        ],
      ),
    );
  }


  @override
  void initState() {
    super.initState();

    // Animation d’apparition
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _fadeAnimation =
        Tween<double>(begin: 0.0, end: 1.0).animate(_controller);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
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
        //BODY AVANT LE MODULE 3
        /* body: Container(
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
                // --- Photo et présentation ---
                const CircleAvatar(
                  radius: 70.0,
                  backgroundImage: AssetImage('assets/photo_profil.jpg'),
                ),
                const SizedBox(height: 20.0),
                const Text(
                  'Ousseynou DIOP',
                  style: TextStyle(
                    fontSize: 28.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.5,
                  ),
                ),
                const Text(
                  'Développeur Flutter',
                  style: TextStyle(
                    fontSize: 18.0,
                    fontStyle: FontStyle.italic,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 30.0),

                // --- Bouton ---
                ElevatedButton(
                  onPressed: () {},
                  style: ButtonStyle(
                    backgroundColor:
                    MaterialStatePropertyAll<Color>(Colors.white),
                    foregroundColor:
                    MaterialStatePropertyAll<Color>(Colors.blueAccent),
                    padding: MaterialStatePropertyAll<EdgeInsets>(
                      const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                    ),
                    shape: MaterialStatePropertyAll<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                  child: const Text(
                    'Voir le portfolio',
                    style: TextStyle(
                        fontSize: 16.0, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 40.0),

                // --- Section Compétences responsive avec Wrap ---
                // --- Section Compétences avec CompetenceCard ---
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
                          color: Colors.white,
                        ),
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

                // --- Section Projets ---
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
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Column(
                        children: projets.map((projet) {
                          return Container(
                            margin:
                            const EdgeInsets.symmetric(vertical: 8.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.teal),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(12)),
                                  child: Image.asset(
                                    projet['image'] ?? '',
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        projet['titre'] ?? '',
                                        style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.teal),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(projet['description'] ?? ''),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ), */
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1565C0), Color(0xFF64B5F6)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              // Détection : mobile ou tablette/web
              bool isLargeScreen = constraints.maxWidth > 600;

              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // --- Photo et présentation ---
                    const CircleAvatar(
                      radius: 70.0,
                      backgroundImage: AssetImage('assets/photo_profil.jpg'),
                    ),
                    const SizedBox(height: 20.0),
                    const Text(
                      'Ousseynou DIOP',
                      style: TextStyle(
                        fontSize: 28.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const Text(
                      'Développeur Flutter',
                      style: TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 30.0),

                    ElevatedButton(
                      onPressed: () {},
                      style: ButtonStyle(
                        backgroundColor: MaterialStatePropertyAll<Color>(Colors.white),
                        foregroundColor: MaterialStatePropertyAll<Color>(Colors.blueAccent),
                        padding: MaterialStatePropertyAll<EdgeInsets>(
                          const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                        ),
                        shape: MaterialStatePropertyAll<RoundedRectangleBorder>(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                      ),
                      child: const Text(
                        'Voir le portfolio',
                        style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
                      ),
                    ),

                    const SizedBox(height: 40.0),

                    // --- Compétences ---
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
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 10),
                          isLargeScreen
                              ? Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: competences.map((comp) {
                              return CompetenceCard(
                                icone: comp['icone'],
                                titre: comp['titre'],
                              );
                            }).toList(),
                          )
                              : Column(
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

                    // --- Section Projets ---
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
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 10),
                          isLargeScreen
                              ? Wrap(
                            spacing: 20,
                            runSpacing: 20,
                            alignment: WrapAlignment.center,
                            children: projets.map((projet) {
                              return SizedBox(
                                width: 250,
                                child: _buildProjetCard(projet),
                              );
                            }).toList(),
                          )
                              : Column(
                            children: projets.map((projet) {
                              return _buildProjetCard(projet);
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),

      ),
    );
  }
}
