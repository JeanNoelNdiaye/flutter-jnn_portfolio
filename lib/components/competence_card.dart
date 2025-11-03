/* import 'package:flutter/material.dart';

class CompetenceCard extends StatelessWidget {
  final IconData icone;
  final String titre;

  const CompetenceCard({
    super.key,
    required this.icone,
    required this.titre,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      elevation: 3,
      child: ListTile(
        leading: Icon(icone, color: Colors.teal),
        title: Text(
          titre,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.teal,
          ),
        ),
      ),
    );
  }
}
 */

import 'package:flutter/material.dart';

class CompetenceCard extends StatefulWidget {
  final IconData icone;
  final String titre;

  const CompetenceCard({
    super.key,
    required this.icone,
    required this.titre,
  });

  @override
  State<CompetenceCard> createState() => _CompetenceCardState();
}

class _CompetenceCardState extends State<CompetenceCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(-1, 0), end: Offset.zero).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeOut),
        );

    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: Card(
        color: Colors.white,
        elevation: 3,
        margin: const EdgeInsets.symmetric(vertical: 6.0),
        child: ListTile(
          leading: Icon(widget.icone, color: Colors.teal),
          title: Text(
            widget.titre,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }
}
