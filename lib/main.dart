import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stranger_things/features/intro/views/intro_screen.dart';
import 'package:stranger_things/features/splash/splash_screen.dart';
import 'package:stranger_things/features/home/views/home_screen.dart';
import 'package:stranger_things/features/characters/views/characters_screen.dart';
import 'core/theme/app_theme.dart';


void main() {
runApp(const ProviderScope(child: MyApp()));
}


class MyApp extends StatelessWidget {
	const MyApp({super.key});

	@override
	Widget build(BuildContext context) {
		return MaterialApp(
			debugShowCheckedModeBanner: false,
			theme: appTheme,
			home: const SplashScreen(),
			routes: {
				'/home': (context) => const HomeScreen(),
				'/intro': (context) => const IntroScreen(),
				'/characters': (context) => const CharactersScreen(),
			},
		);
	}
}