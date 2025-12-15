import 'package:flutter/material.dart';
import '../../../widgets/animated_character.dart';

class CharactersScreen extends StatefulWidget {
  const CharactersScreen({super.key});

  @override
  State<CharactersScreen> createState() => _CharactersScreenState();
}

class _CharactersScreenState extends State<CharactersScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  final List<Map<String, dynamic>> characters = [
    {'name': 'Mike', 'icon': Icons.male},
    {'name': 'Eleven', 'icon': Icons.female},
    {'name': 'Dustin', 'icon': Icons.sports_esports},
    {'name': 'Will', 'icon': Icons.videogame_asset},
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Animation<double> _intervalFor(int index) {
    final start = index * 0.1;
    return CurvedAnimation(parent: _controller, curve: Interval(start, start + 0.6, curve: Curves.easeOut));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Characters')),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF140B0B), Color(0xFF0B1020)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12),
          itemCount: characters.length,
          itemBuilder: (context, index) {
            final c = characters[index];
            final anim = _intervalFor(index);
            return AnimatedBuilder(
              animation: anim,
              builder: (context, child) {
                final opacity = anim.value;
                final offset = Offset(0, 20 * (1 - anim.value));
                final scale = 0.9 + 0.1 * anim.value;
                return Opacity(
                  opacity: opacity,
                  child: Transform.translate(
                    offset: offset,
                    child: Transform.scale(
                      scale: scale,
                      child: child,
                    ),
                  ),
                );
              },
              child: Center(
                child: AnimatedCharacter(
                  name: c['name'] as String,
                  child: Icon(c['icon'] as IconData, color: Colors.white, size: 44),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
