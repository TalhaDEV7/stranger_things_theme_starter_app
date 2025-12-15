import 'package:flutter/material.dart';


class FogParticles extends StatefulWidget {
const FogParticles({super.key});


@override
State<FogParticles> createState() => _FogParticlesState();
}


class _FogParticlesState extends State<FogParticles>
with SingleTickerProviderStateMixin {
late AnimationController controller;


@override
void initState() {
controller = AnimationController(
vsync: this,
duration: const Duration(seconds: 25),
)..repeat();
super.initState();
}


@override
Widget build(BuildContext context) {
return AnimatedBuilder(
animation: controller,
builder: (_, __) {
return Opacity(
opacity: 0.2,
child: Container(
decoration: const BoxDecoration(
gradient: LinearGradient(
colors: [Colors.transparent, Colors.white10],
begin: Alignment.topCenter,
end: Alignment.bottomCenter,
),
),
),
);
},
);
}
}