import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_list_app/utils/color_constants.dart';
import 'package:todo_list_app/view/home_screen/home_screen.dart';
import 'package:todo_list_app/view/widgets/reusable_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFF8FBFF),
              Color(0xFFFDF7FF),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            child: Column(
              children: [
                Image.asset(
                  'assets/1b7a57668ed43466a8609149bb2a70367dccb4dc.png',
                  height: 260,
                  fit: BoxFit.contain,
                ),
                const Spacer(),
                Text('Task Management &\nTo-Do List',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.lexendDeca(
                        fontSize: 24, fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                Text(
                    'This productive tool is designed to help you better manage your task project-wise conveniently!',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.lexendDeca(
                        fontSize: 14, fontWeight: FontWeight.w400)),
                const SizedBox(height: 10),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 24),
                  child: ReusableButton(
                    title: "Let’s Start",
                    textStyle: GoogleFonts.lexendDeca(
                        fontSize: 19,
                        fontWeight: FontWeight.w600,
                        color: ColorConstants.whiteColor),
                    icon: Icons.arrow_forward_rounded,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomeScreen(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
