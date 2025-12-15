import 'package:flutter/material.dart';

class AnimatedCharacter extends StatefulWidget {
  final Widget child;
  final String name;

  const AnimatedCharacter({required this.child, required this.name, super.key});

  @override
  State<AnimatedCharacter> createState() => _AnimatedCharacterState();
}

class _AnimatedCharacterState extends State<AnimatedCharacter>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final dy = (_controller.value - 0.5) * -12;
            final scale = 1.0 + (_controller.value - 0.5) * 0.04;
            return Transform.translate(
              offset: Offset(0, dy),
              child: Transform.scale(scale: scale, child: child),
            );
          },
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                colors: [Colors.red.shade900, Colors.black87],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(color: Colors.red.shade900.withOpacity(0.2), blurRadius: 12, spreadRadius: 1),
              ],
            ),
            child: Center(child: widget.child),
          ),
        ),
        const SizedBox(height: 8),
        Text(widget.name, style: const TextStyle(color: Colors.white70)),
      ],
    );
  }
}
