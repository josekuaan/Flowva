import 'dart:math';
import 'dart:ui';

import 'package:confetti/confetti.dart';
import 'package:flowva/features/common/flowva_button.dart';
import 'package:flowva/features/onboarding2/progress_step.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RewardWidget extends StatefulWidget {
  const RewardWidget({super.key});

  @override
  State<RewardWidget> createState() => _RewardWidgetState();
}

class _RewardWidgetState extends State<RewardWidget> {
  late ConfettiController _controllerTopCenter;
  late ConfettiController _controllerBottomLeft;
  late ConfettiController _controllerBottomRight;

  @override
  void initState() {
    super.initState();

    _controllerBottomRight = ConfettiController(
      duration: const Duration(seconds: 5),
    );
    _controllerBottomLeft = ConfettiController(
      duration: const Duration(seconds: 5),
    );

    _controllerBottomLeft.play();
    _controllerBottomRight.play();

    _controllerTopCenter = ConfettiController(
      duration: const Duration(seconds: 5),
    );
    // Play only top confetti on dialog open
    Future.delayed(Duration(seconds: 3));
    _controllerTopCenter.play();
  }

  @override
  void dispose() {
    _controllerTopCenter.dispose();
    _controllerBottomRight.dispose();
    _controllerBottomLeft.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Blur Background
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
          child: Container(color: Colors.black.withOpacity(0.2)),
        ),

        // Dialog with Confetti Stack
        Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(10),
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              Container(
                padding: const EdgeInsets.only(left: 10, right: 10, top: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFFFDFBFD), Color(0xFFF5F5F7)],
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Congratulations !!",
                      style: GoogleFonts.manrope(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Image.asset("assets/images/one_50.png",height: 124,),
                    const SizedBox(height: 24),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30),
                      child: Text(
                        "You've earned 50 Coins just for joining!",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.manrope(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 60),
                      child: Text(
                        "Bring a friend to Flowva and receive 25 points. Helping others is rewarding too.",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.dmSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    FlowvaButton.whiteButton(
                      name: "Take me home",
                      apply: () => Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => StepProgressPage(),
                        ),
                      ),
                      color: Colors.black
                    ),
                    FlowvaButton.blueButton(
                      name: "Invite a friend",
                      apply: (){}
                    ),
                  ],
                ),
              ),

              // TOP CENTER Confetti – appears over dialog, blasts downward
              Positioned(
                top: 0,
                child: ConfettiWidget(
                  confettiController: _controllerTopCenter,
                  // blastDirectionality: BlastDirectionality.explosive,
                  blastDirection: pi / 2,
                  // Downward
                  maxBlastForce: 10,
                  minBlastForce: 5,
                  emissionFrequency: 0.05,
                  numberOfParticles: 20,
                  gravity: 0.3,
                ),
              ),

              // BOTTOM LEFT Confetti – upward diagonal
              Positioned(
                bottom: 0,
                left: 0,
                child: ConfettiWidget(
                  confettiController: _controllerBottomRight,
                  blastDirection: -pi / 4,
                  // Diagonal up-right
                  // blastDirectionality: BlastDirectionality.explosive,
                  createParticlePath: (size) {
                    final path = Path();
                    path.addOval(
                      Rect.fromCircle(center: Offset.zero, radius: 10),
                    );

                    return path;
                  },
                  emissionFrequency: 0.05,
                  numberOfParticles: 20,
                  maxBlastForce: 100,
                  minBlastForce: 10,
                  gravity: 0.3,
                ),
              ),

              // BOTTOM CENTER Confetti – straight upward
              Positioned(
                bottom: 0,
                child: ConfettiWidget(
                  confettiController: _controllerBottomRight,
                  blastDirection: -3 * pi / 4,
                  // Straight upward
                  // blastDirectionality: BlastDirectionality.explosive,
                  createParticlePath: (size) {
                    final path = Path();
                    path.addOval(
                      Rect.fromCircle(center: Offset.zero, radius: 10),
                    );

                    return path;
                  },
                  emissionFrequency: 0.05,
                  numberOfParticles: 20,
                  maxBlastForce: 50,
                  minBlastForce: 10,
                  gravity: 0.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}