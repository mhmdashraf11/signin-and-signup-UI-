import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'widgets/logo.dart';
import 'sign_in_page.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 4), () {
      Get.off(() => SignInPage(), transition: Transition.leftToRight);
    });
    return Stack(
      children: [
        Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 120),
                Logo(),
                SizedBox(height: 380),
                Text(
                  'Lorem Ipsum',
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  'Lorem Ipsum is a dummy text \n used as placeholder',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w500,
                    fontSize: 18,
                    color: Color(0xff515151),
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          left: 10,
          bottom: 250,
          child: SvgPicture.asset("assets/images/girl.svg"),
        ),
      ],
    );
  }
}
