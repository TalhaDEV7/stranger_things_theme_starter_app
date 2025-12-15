import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stranger_things/features/intro/widgets/floating_characters.dart';
import '../widgets/fog_particles.dart';
import '../widgets/glitch_text.dart';


class IntroScreen extends ConsumerWidget {
const IntroScreen({super.key});


@override
Widget build(BuildContext context, WidgetRef ref) {
return Scaffold(
body: Stack(
alignment: Alignment.center,
children: const [
FogParticles(),
FloatingCharacter(),
GlitchText('STRANGER THINGS'),
],
),
);
}
}