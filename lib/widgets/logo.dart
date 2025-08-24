import 'package:flutter/material.dart';

class Logo extends StatelessWidget {
  const Logo({super.key});

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => const LinearGradient(
        colors: [Color(0xff91DDFF), Color(0xff7A9EAE)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
      child: Text(
        'LOGO',
        style: TextStyle(
          fontSize: 60,
          fontFamily: 'Prime',
          fontWeight: FontWeight.w500,
          color: Colors.white,
        ),
      ),
    );
  }
}
