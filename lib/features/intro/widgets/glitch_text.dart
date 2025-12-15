import 'package:flutter/material.dart';

class GlitchText extends StatelessWidget {
final String text;


const GlitchText(this.text, {super.key});


@override
Widget build(BuildContext context) {
return Stack(
children: [
Text(text, style: TextStyle(color: Colors.redAccent, fontSize: 40)),
Positioned(
left: 2,
child: Text(text,
style: TextStyle(color: Colors.blueAccent.withOpacity(0.6))),
),
Positioned(
right: 2,
child: Text(text,
style: TextStyle(color: Colors.greenAccent.withOpacity(0.6))),
),
],
);
}
}