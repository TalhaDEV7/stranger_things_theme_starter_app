

import 'package:flutter/material.dart';

class IntroTextAnimation extends StatefulWidget {
const IntroTextAnimation({super.key});


@override
State<IntroTextAnimation> createState() => _IntroTextAnimationState();
}


class _IntroTextAnimationState extends State<IntroTextAnimation>
with SingleTickerProviderStateMixin {
late AnimationController controller;
late Animation<double> opacity;


@override
void initState() {
controller = AnimationController(
vsync: this,
duration: const Duration(seconds: 4),
);


opacity = Tween(begin: 0.0, end: 1.0).animate(
CurvedAnimation(parent: controller, curve: Curves.easeIn),
);


controller.forward();
super.initState();
}


@override
Widget build(BuildContext context) {
return FadeTransition(
opacity: opacity,
child: const Text('STRANGER THINGS'),
);
}
}