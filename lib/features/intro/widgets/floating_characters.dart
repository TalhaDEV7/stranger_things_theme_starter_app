import 'package:flutter/material.dart';


class FloatingCharacter extends StatefulWidget {
const FloatingCharacter({super.key});


@override
State<FloatingCharacter> createState() => _FloatingCharacterState();
}


class _FloatingCharacterState extends State<FloatingCharacter>
with SingleTickerProviderStateMixin {
late AnimationController controller;


@override
void initState() {
controller = AnimationController(
vsync: this,
duration: const Duration(seconds: 6),
)..repeat(reverse: true);
super.initState();
}


@override
Widget build(BuildContext context) {
return AnimatedBuilder(
animation: controller,
builder: (_, child) {
return Transform.translate(
offset: Offset(0, controller.value * -20),
child: child,
);
},
child: Icon(Icons.person, size: 120, color: Colors.redAccent),
);
}
}