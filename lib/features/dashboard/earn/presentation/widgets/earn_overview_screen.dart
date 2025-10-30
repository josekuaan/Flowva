
import 'package:flowva/features/common/flowva_button.dart';
import 'package:flowva/features/common/flowva_colors.dart';
import 'package:flowva/features/dashboard/earn/presentation/pages/badge_page.dart';
import 'package:flowva/features/dashboard/home/widget/leader_board.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';

import 'leaderboard_widget.dart';

class EarnOverviewScreen extends StatelessWidget {
  const EarnOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      padding: EdgeInsets.only(top: 16),
      children: [
        // Flowva Points Earned Card
        _pointsCard(),

        const SizedBox(height: 20),

        // Missions Card
        _missionCard(),

        const SizedBox(height: 20),

        // Streak Section
        _streakCard(),

        const SizedBox(height: 20),

        // Badges Section
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Badges",
              style: GoogleFonts.manrope(
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            GestureDetector(
              onTap: ()=>Navigator.push(context, MaterialPageRoute(builder: (ctx)=>BadgesScreen())),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(color: Color(0xFFE9E9E9)),
                ),
                child: Text(
                  "See more",
                  style: GoogleFonts.manrope(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF191919),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        SizedBox(
          height: 80,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              Image.asset(
                "assets/images/reward_scholar.png",

                fit: BoxFit.fitHeight,
              ),
              Image.asset(
                "assets/images/reward_sci.png",
                fit: BoxFit.fitHeight,
              ),
              Image.asset(
                "assets/images/hidden_reward.png",
                height: 50,
              ),
              Image.asset(
                "assets/images/hidden_reward.png",
                height: 50,
              ),
              Image.asset(
                "assets/images/hidden_reward.png",
                height: 50,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Center(
          child: Text(
            "Your badges tell your story.",
            style: GoogleFonts.manrope(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFFA5A5A5),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Container(
          width: double.infinity,
          height: 330,
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.04),
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          padding: const EdgeInsets.only(top: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Your referral link',
                    style: GoogleFonts.manrope(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(width: 8),
                  Image.asset(
                      "assets/images/copy.png"),
                ],
              ),
              SizedBox(height: 8),
              // Referral link pill
              GestureDetector(
                onTap: () {
                  Clipboard.setData(
                    const ClipboardData(text: 'https://flowva.ref.12419'),
                  );
                },
                child: Container(
                  width: 250,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: kBackground,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: kPurple.withOpacity(0.12),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children:  [
                      Icon(Icons.link, size: 18, color: kPurple),
                      SizedBox(width: 8),
                      Text(
                        'https://flowva.ref.12419',
                        style: GoogleFonts.manrope(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: kPurple,
                        ),

                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),

              Container(
                width: double.infinity,
                height: 220,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                child: Column(
                  children: [
                    FlowvaButton.blueButton(
                      name: "Share Referral Link",
                      color: Colors.white,
                      icon: Image.asset("assets/images/share.png", color: Colors.white),
                    ),
                    const SizedBox(height: 20),
                    // Progress row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // coin circle
                        Image.asset("assets/images/one_50.png", height: 50),
                        const SizedBox(width: 12),
                        // center column with next unlock and progress
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Next Unlock :',
                                style: GoogleFonts.manrope(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '1000',
                                    style: GoogleFonts.manrope(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: kPurple,
                                    ),
                                  ),

                                  RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: "1 ",
                                          style: GoogleFonts.manrope(
                                            fontSize: 16,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        TextSpan(
                                          text: "/10",
                                          style: GoogleFonts.manrope(
                                            fontSize: 12,
                                            color: Colors.grey,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: LinearProgressIndicator(
                                    minHeight: 8,
                                    value: 0.6, // 1 / 10 shown in screenshot
                                    backgroundColor: kLightGray,
                                    valueColor: AlwaysStoppedAnimation(kPurple),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // right fraction
                      ],
                    ),
                    SizedBox(height: 25),
                    // you referred row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Text(
                              'You referred',
                              style: GoogleFonts.manrope(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                            SizedBox(width: 8),
                            Icon(
                              Icons.info_outline,
                              size: 18,
                              color: Colors.black38,
                            ),
                          ],
                        ),
                        Row(
                          children:  [
                            Image.asset("assets/images/user.png"),
                            SizedBox(width: 6),
                            Text(
                              '0',
                              style: GoogleFonts.manrope(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF191919),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        LeaderboardPage(),
        const SizedBox(height: 20),

      ],
    );
  }
  // 🔹 Points Card
  Widget _pointsCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            "Flowva Points Earned",
            style: GoogleFonts.manrope(
              fontWeight: FontWeight.w700,
              fontSize: 14,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          Image.asset("assets/images/one_50.png", height: 48),

          const SizedBox(height: 8),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: "2,214",
                  style: GoogleFonts.manrope(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
                TextSpan(
                  text: "/ 3,000",
                  style: GoogleFonts.manrope(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0XFF5F5F5F),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: 2214 / 3000,
              minHeight: 8,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFA259FF)),
            ),
          ),
          const SizedBox(height: 6),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: "786 more to unlock:",
                  style: GoogleFonts.manrope(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF4A4A4A),
                  ),
                ),
                TextSpan(
                  text: "Explorer Badge ✨",
                  style: GoogleFonts.manrope(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Mission Card
  Widget _missionCard() {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(50),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Center(
            child: Container(
              height: 60,
              width: 60,
              child: Stack(
                children: [
                  Positioned(
                    top: 10,
                    child: Image.asset("assets/images/one_50.png", height: 48),
                  ),
                  Positioned(
                    top: 1,
                    right: 5,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: Colors.grey.withOpacity(0.4)),
                        // boxShadow: [
                        //   BoxShadow(
                        //     color: Colors.black.withOpacity(0.06),
                        //     blurRadius: 6,
                        //   ),
                        // ],
                      ),
                      child: Text(
                        "+ 450",
                        style: GoogleFonts.manrope(
                          fontWeight: FontWeight.w700,
                          fontSize: 10,
                          color: Color(0xFF9013FE),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Growth Missions",
                  style: GoogleFonts.manrope(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                Text(
                  "Try Reclaim today.",
                  style: GoogleFonts.manrope(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF5F5F5F),
                  ),
                ),
              ],
            ),
          ),
          FlowvaButton.ballButton(
            color: Colors.white,
            icon: HugeIcon(
              icon: HugeIcons.strokeRoundedArrowRight02,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Streak Section
  Widget _streakCard() {
    return Container(
      height: 493,
      decoration: BoxDecoration(
        color: Color(0xFFF6EDFE),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.only(top: 5),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("🔥", style: TextStyle(fontSize: 40)),
          const SizedBox(height: 4),
          Text(
            "5-Days Streak",
            style: GoogleFonts.manrope(
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "You’ve checked in 4 days straight. Keep it flowing!",
            style: GoogleFonts.manrope(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF767676),
            ),
          ),

          // Days row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: ["Mo", "Tu", "We", "Th", "Fr", "Sa", "Su"]
                  .map(
                    (day) => Column(
                  children: [
                    Text(day),
                    const SizedBox(height: 4),
                    ["We", "Th", "Fr", "Sa"].contains(day)
                        ? Icon(
                      Icons.check_circle,

                      size: 22,
                      color: Color(0xFFFF8687),
                    )
                        : ["Su"].contains(day)
                        ? Text("🔥", style: TextStyle(fontSize: 22))
                        : Icon(
                      Icons.circle_outlined,
                      size: 22,
                      color: Color(0xFFA5A5A5),
                    ),
                  ],
                ),
              )
                  .toList(),
            ),
          ),
          Container(
            width: double.infinity,
            height: 280,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Column(
              children: [
                // ProgressTrack(),
                FlowvaButton.blueButton(
                  name: "Check-in today",
                  color: Colors.white,
                  icon: HugeIcon(
                    icon: HugeIcons.strokeRoundedTickDouble02,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 5),
                FlowvaButton.whiteButton(
                  name: "Share my streak",
                  color: Colors.black,
                  icon: HugeIcon(
                    icon: HugeIcons.strokeRoundedShare08,
                    color: Colors.black,
                    size: 18,
                  ),
                ),
                Divider(height: 30, color: Colors.black.withOpacity(0.07)),
                // Progress row
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // coin circle
                    // Image.asset("assets/images/one_50.png", height: 50),
                    // const SizedBox(width: 12),
                    // center column with next unlock and progress
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '5 days unlock bonus:',
                            style: GoogleFonts.manrope(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF2B2B2B),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '+120 points',
                                style: GoogleFonts.manrope(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF6B16CA),
                                ),
                              ),

                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "50",
                                      style: GoogleFonts.manrope(
                                        fontSize: 16,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    TextSpan(
                                      text: "/100%",
                                      style: GoogleFonts.manrope(
                                        fontSize: 12,
                                        color: Colors.grey,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: LinearProgressIndicator(
                                minHeight: 8,
                                value: 0.6, // 1 / 10 shown in screenshot
                                backgroundColor: Color(0xFFF1F1F1),
                                valueColor: AlwaysStoppedAnimation(
                                  Color(0xFFA259FF),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Image.asset("assets/images/reward_7.png", height: 50),
                    // right fraction
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ProgressTrack extends StatelessWidget {
  /// progress from 0.0 .. 1.0
  final double progress;

  ProgressTrack({super.key, this.progress = 0.4});

  // marker positions relative to track width (0..1)
  final List<double> markerPositions = [0.02, 0.35, 0.66, 0.95];

  // You can replace these emoji strings with asset paths and use Image.asset
  final List<String> markerIcons = ['🌑', '🌤️', '🌞', '🔥'];

  @override
  Widget build(BuildContext context) {
    const double arrowSize = 40;
    return Row(
      children: [
        // Left circular arrow
        _arrowButton(icon: Icons.chevron_left, onTap: () {}),
        const SizedBox(width: 5),

        // Center track
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              // padding on left/right inside the card for the track
              final double horizontalPadding = 20;
              final double trackLeft = horizontalPadding;
              final double trackWidth =
                  constraints.maxWidth - horizontalPadding * 2;
              const double trackHeight = 8.0;
              const double markerSize = 40.0;

              return SizedBox(
                height: 80, // space to draw track + markers
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // background (light gray) track
                    Positioned(
                      top: 28,
                      left: trackLeft,
                      child: Container(
                        width: trackWidth,
                        height: trackHeight,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),

                    // filled progress (purple)
                    Positioned(
                      top: 28,
                      left: trackLeft,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 350),
                        width: trackWidth * (progress.clamp(0.0, 1.0)),
                        height: trackHeight,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              const Color(0xFF9B6BFF),
                              const Color(0xFFB58BFF),
                            ],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),

                    // markers (icons) positioned along the track
                    for (var i = 0; i < markerPositions.length; i++)
                      Positioned(
                        top: 28 - (markerSize / 2) + (trackHeight / 2),
                        left:
                        trackLeft +
                            (markerPositions[i].clamp(0.0, 1.0) * trackWidth) -
                            (markerSize / 2),
                        child: _buildMarker(
                          markerIcons[i],
                          markerSize,
                          isActive: (progress >= markerPositions[i]),
                        ),
                      ),
                    Positioned(
                      bottom: 10,
                      left: trackWidth * (progress.clamp(0.0, 1.0)),
                      child: Text(
                        'Steady',
                        style: TextStyle(
                          color: const Color(0xFF7B34FF),
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    // left handle decorative (optional small shadow dot)
                    // right handle decorative not required (arrows outside)
                  ],
                ),
              );
            },
          ),
        ),

        const SizedBox(width: 5),
        // Right circular arrow
        _arrowButton(icon: Icons.chevron_right, onTap: () {}),
      ],
    );
  }

  Widget _arrowButton({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(icon, size: 20, color: Colors.black54),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildMarker(String emoji, double size, {required bool isActive}) {
    // active = the progress has passed that marker -> apply a glow or colored background
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        // gradient: isActive
        //     ? LinearGradient(
        //   colors: [const Color(0xFFB58BFF), const Color(0xFF9B6BFF)],
        //   begin: Alignment.topLeft,
        //   end: Alignment.bottomRight,
        // )
        //     : LinearGradient(
        //   colors: [Colors.white, Colors.grey.shade100],
        //   begin: Alignment.topLeft,
        //   end: Alignment.bottomRight,
        // ),
        // boxShadow: [
        //   if (isActive)
        //     BoxShadow(
        //       color: const Color(0xFFB58BFF).withOpacity(0.25),
        //       blurRadius: 12,
        //       offset: const Offset(0, 6),
        //     )
        //   else
        //     BoxShadow(
        //       color: Colors.black.withOpacity(0.03),
        //       blurRadius: 8,
        //       offset: const Offset(0, 4),
        //     ),
        // ],
        // border: Border.all(color: Colors.white, width: 2),
      ),
      alignment: Alignment.center,
      child: Text(emoji, style: TextStyle(fontSize: size * 0.5)),
    );
  }
}