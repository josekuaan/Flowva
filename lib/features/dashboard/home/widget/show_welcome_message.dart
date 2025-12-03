import 'dart:ui';

import 'package:flowva/features/common/flowva_button.dart';
import 'package:flowva/features/dashboard/nav_bar.dart';
import 'package:flowva/session/session_manager.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';

class ShowAdMessage extends StatelessWidget {
  const ShowAdMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
          child: Container(color: Colors.black.withOpacity(0.2)),
        ),
        Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/images/welcome_m.png"),
              Container(
                height: 36,
                width: 36,
                margin: EdgeInsets.only(top: 60),

                decoration: BoxDecoration(
                  // color: Color(0xFFF1F1F1),
                  borderRadius: BorderRadius.circular(120),
                  border: Border.all(width: 2, color: Colors.white),
                ),
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: HugeIcon(
                    icon: HugeIcons.strokeRoundedCancel01,
                    color: Colors.white,
                    strokeWidth: 2.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class ShowWelcomeMessage extends StatelessWidget {
  const ShowWelcomeMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
          child: Container(color: Colors.black.withOpacity(0.6)),
        ),
        Center(
          child: Material(
            color: Colors.transparent,
            child: Container(
              width: MediaQuery.of(context).size.width * 0.85,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset("assets/images/welcome.png"),

                  Text(
                    "We’ve missed you! 🥺",
                    style: GoogleFonts.manrope(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                      color: Color(0xFF191919),
                      height: 2,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  Text(
                    "Others earned rewards while you were away, but guess what? We saved yours. 😉 🎁",
                    style: GoogleFonts.manrope(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: Color(0xFF5F5F5F),
                      height: 2,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),

                  SizedBox(
                    width: 200,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _rewardBox("assets/images/ear_pod.png"),
                        _rewardBox("assets/images/blue_cards.png"),
                        _rewardBox("assets/images/one_50.png"),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  FlowvaButton.blueButton(
                    apply: () {
                      SessionManager().firstTimeUserVal="No";
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BottomNavBar(index: 1),
                        ),
                      );
                    },
                    name: "Claim your rewards now",
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
  Widget _rewardBox(String path) {
    return Container(
      height: 60,
      width: 60,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Color(0xFFF1F1F1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(width: 2, color: Colors.white),
      ),
      child: Image.asset(path),
    );
  }

}
