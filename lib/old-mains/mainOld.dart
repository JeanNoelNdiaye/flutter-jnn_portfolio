import 'package:flutter/material.dart';
import '../theme/app_theme.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  //CODE DE LA Leçon 5 FLUTTER SUR XARALA
  /*
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mon Portfolio',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Mon Portfolio',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.teal[700],
          elevation: 4,
          centerTitle: true,
        ),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 70.0,
                backgroundImage: AssetImage('assets/photo_profil.jpg'),
              ),
              SizedBox(height: 20.0),
              Text(
                'Ousseynou DIOP',
                style: TextStyle(
                  fontSize: 26.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Développeur Flutter',
                style: TextStyle(
                  fontSize: 18.0,
                  fontStyle: FontStyle.italic,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  } */

  //CODE DE LA Leçon 5 FLUTTER SUR XARALA PERFECTIONNER
/*
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mon Portfolio',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: Scaffold(
        // 🔹 Couleur de fond avec un dégradé
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1565C0), Color(0xFF64B5F6)], // bleu foncé → bleu clair
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 🔸 Photo de profil
                CircleAvatar(
                  radius: 70.0,
                  backgroundImage: AssetImage('assets/photo_profil.jpg'),
                ),
                SizedBox(height: 20.0),

                // 🔸 Nom
                Text(
                  'Ousseynou DIOP',
                  style: TextStyle(
                    fontSize: 28.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.5,
                  ),
                ),

                // 🔸 Titre ou métier
                Text(
                  'Développeur Flutter',
                  style: TextStyle(
                    fontSize: 18.0,
                    fontStyle: FontStyle.italic,
                    color: Colors.white70,
                  ),
                ),

                SizedBox(height: 30.0),

                // 🔸 Bouton stylé
                ElevatedButton(
                  onPressed: null, // à remplacer par une fonction plus tard
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll<Color>(Colors.white),
                    foregroundColor: WidgetStatePropertyAll<Color>(Colors.blueAccent),
                    padding: WidgetStatePropertyAll<EdgeInsets>(
                      EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                    ),
                    shape: WidgetStatePropertyAll<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(30)),
                      ),
                    ),
                  ),
                  child: Text(
                    'Voir le portfolio',
                    style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }  */

  //CODE DE LA Leçon 5 FLUTTER SUR XARALA DERNIERE
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mon Portfolio',
      debugShowCheckedModeBanner: false,
     // theme: const AppTheme(),
      home: const ProfilPage(),
    );
  }
}

//CODE DE LA Leçon 5 FLUTTER SUR XARALA DERNIERE

class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;

  // 🧱 Liste des compétences
  final List<Map<String, dynamic>> competences = [
    {'icone': Icons.code, 'titre': 'Flutter'},
    {'icone': Icons.storage, 'titre': 'Firebase'},
    {'icone': Icons.phone_android, 'titre': 'UI Mobile'},
    {'icone': Icons.bug_report, 'titre': 'Debugging'},
    {'icone': Icons.lightbulb_outline, 'titre': 'Résolution de problèmes'},
  ];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeOut),
        );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1565C0), Color(0xFF64B5F6)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Column(
              children: [
                const SizedBox(height: 80),

                // Partie Profil
                const CircleAvatar(
                  radius: 70.0,
                  backgroundImage: AssetImage('assets/photo_profil.jpg'),
                ),
                const SizedBox(height: 20.0),

                SlideTransition(
                  position: _slideAnimation,
                  child: Column(
                    children: const [
                      Text(
                        'Ousseynou DIOP',
                        style: TextStyle(
                          fontSize: 28.0,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 1.5,
                        ),
                      ),
                      Text(
                        'Développeur Flutter',
                        style: TextStyle(
                          fontSize: 18.0,
                          fontStyle: FontStyle.italic,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20.0),

                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.blueAccent,
                    padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Voir le portfolio',
                    style:
                    TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 30.0),

                // 🛠️ Section Compétences
                Expanded(
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.vertical(top: Radius.circular(30)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.all(16),
                          child: Text(
                            '🛠️ Compétences',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                        Expanded(
                          child: ListView.builder(
                            itemCount: competences.length,
                            itemBuilder: (context, index) {
                              return Card(
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                elevation: 3,
                                child: ListTile(
                                  leading: Icon(
                                    competences[index]['icone'],
                                    color: Colors.teal,
                                  ),
                                  title: Text(
                                    competences[index]['titre'],
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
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
