import 'package:flowva/features/common/flowva_button.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';

class MissionsTaskScreen extends StatefulWidget {
  const MissionsTaskScreen({Key? key}) : super(key: key);

  @override
  State<MissionsTaskScreen> createState() => _MissionsTaskScreenState();
}

class _MissionsTaskScreenState extends State<MissionsTaskScreen> {
  String selectedCategory = 'All';

  // Dummy mission data
  final List<Map<String, dynamic>> missions = [
    {
      'title': 'Add 5 tools to your library',
      'desc':
          "Bring your tools to Flowva. Organize and save your favorite tools in your library.",
      'icon': HugeIcon(icon: HugeIcons.strokeRoundedLibrary),
      'coins': 50,
      'progress': 0.0,
      'actionLabel': 'Add',
      'enabled': true,
    },
    {
      'title': 'Add 3 subscriptions',
      'desc':
          "Keep track of every app you're paying for by adding them to your subscriptions.",
      'icon': HugeIcon(icon: HugeIcons.strokeRoundedPackageAdd, size: 15),
      'coins': 50,
      'progress': 0.0,
      'actionLabel': 'Add',
      'enabled': true,
    },
    // {
    //   'title': 'Learn While You Earn',
    //   'desc':
    //       "Discover what's possible with tech from coding and UI/UX to AI while growing your skills and potential.",
    //   'icon': Image.asset("assets/images/red_youtube.png"),
    //   'coins': 50,
    //   'progress': 0.0,
    //   'actionLabel': 'Watch',
    //   'enabled': true,
    // },
    {
      'title': 'Jotform – 50% Annual',
      'desc':
          "Discover what's possible with tech from coding and UI/UX to AI while growing your skills and potential.",
      'icon': Image.asset("assets/images/mission.png", fit: BoxFit.cover),
      'coins': 50,
      'progress': 0.0,
      'actionLabel': 'Get',
      'enabled': true,
    },
    {
      'title': 'Invite 3 Friends and Grab 200 Coins',
      'desc':
          "Bring your friends to Flowva, help them organize their workspace, and earn rewards.",
      'icon': Image.asset("assets/images/pin.png", fit: BoxFit.cover),
      'coins': 200,
      'progress': 1 / 3,
      'actionLabel': 'Invite',
      'enabled': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final bg = const Color(0xFFFFF6F9);
    final cardBg = Colors.white;
    final accent = const Color(0xFF8A3BFF); // purple accent
    final softGray = Colors.black.withOpacity(0.55);
    final Color g1 = const Color(0xFF7367F0).withOpacity(0.5);
    final Color g2 = const Color(0xFFFF8A80).withOpacity(0.5);
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          children: [
            // AppBar row
            Row(
              children: [
                InkWell(
                  onTap: () => Navigator.of(context).maybePop(),
                  customBorder: const CircleBorder(),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.transparent,
                    ),
                    child: const Icon(Icons.arrow_back, size: 25),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'Missions',
                  style: GoogleFonts.manrope(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color:  Colors.black,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Header big card
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.black.withOpacity(0.05)),
                gradient: LinearGradient(
                  colors: [
                    Colors.white.withOpacity(0.98),
                    Colors.pink.shade50.withOpacity(0.7),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      'Your Growth Begins With a Mission',
                      style: GoogleFonts.baloo2(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF9013FE),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: 59,
                    height: 59,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                           color: Colors.pink.shade50.withOpacity(0.02),
                            borderRadius: BorderRadius.circular(100),

                          ),

                          child: Container(
                            height: 100,
                            width: 100,
                            child: Transform.rotate(
                              angle: -0.14 / 2,
                              child: CircularProgressIndicator(
                                value: 1 / 5,
                                strokeWidth: 6,
                                valueColor:
                                const AlwaysStoppedAnimation(
                                  Color(0xFF9013FE),
                                ),
                                backgroundColor:Colors.white,
                              ),
                            ),
                          ),
                        ),
                        Text(
                          '4/7',
                          style: GoogleFonts.baloo2(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFFA87D7D),
                          ),

                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    "You're building great momentum with 4 of 7 missions completed so far!",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.manrope(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF767676),
                    ),
                  ),
                  // Circular progress + text
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 12),

                      // Unlock spins card (mini)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 12,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.white.withOpacity(0.5),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.03),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Unlock spins by completing missions',
                                    style: GoogleFonts.manrope(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF2B2B2B),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  // thin progress bar
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: LinearProgressIndicator(
                                      value: 4 / 7,
                                      minHeight: 8,
                                      backgroundColor: Colors.grey.shade200,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        accent,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    '2 spins available, go to jackpot',
                                    style: GoogleFonts.manrope(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF6B16CA),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // small wheel icon card
                            const SizedBox(width: 10),


                            Container(
                              width: 60,
                              height: 80,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.04),
                                    blurRadius: 10,

                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SizedBox(
                                      height: 50,
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          // Purple soft central glow
                                          Positioned(
                                            left: 10,
                                            right: 10,
                                            bottom: 0,
                                            // same base as the button so glow sits behind it
                                            child: Center(
                                              child: SizedBox(
                                                width: 100,
                                                height: 44,
                                                child: Stack(
                                                  alignment: Alignment.center,
                                                  children: [
                                                    // Purple soft central glow
                                                    Container(
                                                      width: 80,
                                                      height: 30,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            Colors.transparent,
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              60,
                                                            ),
                                                        boxShadow: [
                                                          BoxShadow(
                                                            color: const Color(
                                                              0xFF7367F0,
                                                            ).withOpacity(0.5),
                                                            blurRadius: 4,
                                                            spreadRadius: 3,
                                                          ),
                                                        ],
                                                      ),
                                                    ),

                                                    // Red/pink subtle offset glow (left side)
                                                    Positioned(
                                                      left: 0,
                                                      right: 20,
                                                      child: Container(
                                                        width: 120,
                                                        height: 30,
                                                        decoration: BoxDecoration(
                                                          color: Colors
                                                              .transparent,
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                60,
                                                              ),
                                                          boxShadow: [
                                                            BoxShadow(
                                                              color:
                                                                  const Color(
                                                                    0xFFFF8A80,
                                                                  ).withOpacity(
                                                                    0.5,
                                                                  ),
                                                              blurRadius: 25,
                                                              spreadRadius: 10,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),

                                          // The floating Focus button (on top of the glow)
                                          Positioned(
                                            left: 0,
                                            right: 0,
                                            bottom: 10,
                                            child: Image.asset(
                                              "assets/images/spin.png",
                                              fit: BoxFit.contain,
                                              height: 24,
                                              width: 24,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    Text(
                                      'x1',
                                      style: GoogleFonts.baloo2(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.black.withOpacity(0.34),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // Category chips
            SizedBox(
              height: 42,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  const SizedBox(width: 2),
                  _categoryChip('All'),
                  const SizedBox(width: 8),
                  _categoryChip('Growth'),
                  const SizedBox(width: 8),
                  _categoryChip('Partner'),

                ],
              ),
            ),

            const SizedBox(height: 14),

            // Mission cards
            Column(
              children: missions.map((m) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: _missionCard(
                    context,
                    icon: m['icon'],
                    title: m['title'],
                    desc: m['desc'],
                    coins: m['coins'],
                    progress: (m['progress'] as double),
                    actionLabel: m['actionLabel'],
                    enabled: m['enabled'] as bool,
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 22),

            // Quote / CTA area
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 22),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.32),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white,),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    '“Your growth is happening, even in small moments…”',
                    style: GoogleFonts.baloo2(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.black.withOpacity(0.25),
                      
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FlowvaButton.whiteButton(
                        name: "See previous missions",
                        color:Color(0xFF020617) ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40), // bottom padding
          ],
        ),
      ),
    );
  }

  Widget _categoryChip(String label) {
    final bool selected = selectedCategory == label;
    return GestureDetector(
      onTap: () => setState(() => selectedCategory = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? Colors.white :null,
          borderRadius: BorderRadius.circular(20),
          border: selected ? Border.all(color: Colors.black.withOpacity(0.05)) :null ,
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Center(
          child: Text(
            label,
            style: GoogleFonts.manrope(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: selected ? const Color(0xFF5A2DFF) : Colors.black54,

            ),


          ),
        ),
      ),
    );
  }

  Widget _missionCard(
    BuildContext context, {
    required Widget icon,
    required String title,
    required String desc,
    required int coins,
    required double progress,
    required String actionLabel,
    required bool enabled,
  }) {
    final accent = const Color(0xFF8A3BFF);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        // mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // 🟣 Leading Icon
          Center(
            child: SizedBox(
              height: 35,
              width: 40,
              // height of your card’s content area (adjust as needed)
              child: icon,
            ),
          ),
          SizedBox(width: 10),

          // 🟢 Title, desc, and progress bar
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.baloo2(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFFAB7A7A),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  desc,
                  style: GoogleFonts.manrope(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF5F5F5F),
                  ),
                ),
                const SizedBox(height: 6),
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Stack(
                        children: [
                          // Background color (track)
                          Container(
                            height: 15,
                            decoration: BoxDecoration(
                              color: actionLabel=="Add"?Color(0xFFF1F1F1):null,
                              gradient: actionLabel=="Add"?null:LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  const Color(0xFFD9AEFF),
                                  const Color(0xFF550AA9),
                                ],
                              ),
                            ),
                          ),

                          // Gradient progress bar
                          LayoutBuilder(
                            builder: (context, constraints) {
                              return Container(
                                height: 15,
                                width: constraints.maxWidth * progress,
                                // width proportional to value
                                decoration: BoxDecoration(
                                  color: actionLabel=="Add"?Color(0xFFF1F1F1):null,
                                  gradient: actionLabel=="Add"?null:LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      const Color(0xFFD9AEFF),
                                      const Color(0xFF550AA9),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    Positioned(
                      left: 50,
                      right: 50,
                      top: -3,

                      child: Center(
                        child: Text(
                          _progressTextFromValue(progress),
                          style: GoogleFonts.baloo2(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color:actionLabel=="Add"? Color(0xFF5F5F5F):Colors.white.withOpacity(0.32),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          // 🟡 Trailing Widget
          Container(
            width: 100,
            height: 100,
            padding: const EdgeInsets.only(left: 10, right: 10, top: 12),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.03),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min, // ✅ prevents overflow
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      "assets/images/one_50.png",
                      fit: BoxFit.contain,
                      height: 24,
                      width: 24,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '$coins',
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                FlowvaButton.shortBallBlackButton(
                  name: actionLabel,
                  fontSize: 14,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _progressTextFromValue(double progress) {
    // simple mapping for demo: 0 -> 0/1, 1/3 -> 1/3, etc.
    if (progress == 0.0) return '0/1';
    if ((progress - 1 / 3).abs() < 0.01) return '1/3';
    // fallback
    return '${(progress * 1).round()}/${1}';
  }
}

