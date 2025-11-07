import 'dart:async';
import 'dart:math' as math;

import 'package:flowva/features/common/flowva_button.dart';
import 'package:flowva/features/dashboard/earn/presentation/pages/referral_contest_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'claim_widget.dart';
import 'draw_end_page.dart';
import 'follow_us_card.dart';
import 'mission_task.dart';

class MissionsHub extends StatefulWidget {
  const MissionsHub({super.key});

  @override
  State<MissionsHub> createState() => _MissionsHubState();
}

class _MissionsHubState extends State<MissionsHub>
    with TickerProviderStateMixin {
  final _pageController = PageController(initialPage: 0);
  int currentPage = 0;
  int selectedIndex = 0;
  final PageController _scrollController = PageController(viewportFraction: 1);

  Duration timeLeft = Duration(days: 00, hours: 24, minutes: 13, seconds: 13);
  late Timer _timer;
  int usersJoined = 2500;
  int userGoal = 5000;

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      if (mounted && timeLeft.inSeconds > 0) {
        setState(() {
          timeLeft = timeLeft - Duration(seconds: 1);
        });
      }
    });
  }

  String formatTimeUnit(int unit) => unit.toString().padLeft(2, '0');

  // Community mission counts
  int joinedUsers = 4213;
  final int targetUsers = 5000;

  // End time for community mission (example: 2 days from now)
  late DateTime missionEndTime;

  // Animation controller for smooth progress changes
  late AnimationController _progressController;
  late Animation<double> _progressAnimation;
  double _currentProgress = 4213 / 5000;

  // Missions state
  final List<_Mission> missions = [
    _Mission(
      id: 'watch',
      title: 'Watch the Flowva video',
      rightIcon: Image.asset("assets/images/one_50.png", height: 22),
      reward: '5',
      bTitle: 'Watch',
      progress: 0.0,
      completed: true,
    ),
    _Mission(
      id: 'download',
      title: 'Download our app',
      rightIcon: Image.asset("assets/images/one_50.png", height: 22),
      reward: '5',
      bTitle: 'Install',
      progress: 0 / 1,
      completed: false,
    ),
    _Mission(
      id: 'stars',
      title: 'Love our app? Drop us some stars',
      rightIcon: Image.asset("assets/images/pro.png", height: 22),
      reward: 'x2',
      progress: 0 / 1,
      bTitle: 'Rate us',
      completed: false,
    ),
  ];

  // Enter to win next-round countdown (e.g. next round in 5h23m from now)
  late DateTime nextRoundTime;
  Timer? _nextRoundTimer;
  Duration nextRoundRemaining = Duration.zero;

  @override
  void initState() {
    super.initState();
    _startTimer();
    // set mission end to 2 days in future for demo
    missionEndTime = DateTime.now().add(const Duration(days: 2));
  }

  // Call when a mission is claimed
  void _claimMission(int index) {
    final m = missions[index];
    if (m.completed) return; // already completed

    setState(() {
      missions[index] = m.copyWith(completed: true);
      // increment joinedUsers as part of simulation of progress (for demo)
      joinedUsers += 1;
      if (joinedUsers > targetUsers) joinedUsers = targetUsers;

      // animate progress
      final newProgress = joinedUsers / targetUsers;
      _progressAnimation =
          Tween<double>(begin: _currentProgress, end: newProgress).animate(
            CurvedAnimation(parent: _progressController, curve: Curves.easeOut),
          );
      _progressController
        ..reset()
        ..forward();
      _currentProgress = newProgress;
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _nextRoundTimer?.cancel();
    _progressController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double progress = usersJoined / userGoal;
    final days = timeLeft.inDays;
    final hours = timeLeft.inHours.remainder(24);
    final minutes = timeLeft.inMinutes.remainder(60);
    final seconds = timeLeft.inSeconds.remainder(60);
    return Container(
      // color: const Color(0xFFF8F4FF),
      child: ListView(
        shrinkWrap: true,
        padding: EdgeInsets.only(top: 16),
        children: [
          // COMMUNITY MISSIONS CARD
          SizedBox(
            height: selectedIndex > 0 ? 350 : 484,
            child: PageView(
              controller: _pageController,

              onPageChanged: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Column(
                      children: [
                        // Card top section
                        Container(
                          decoration: BoxDecoration(
                            color: Color(0xFFFFEFEF),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          padding: EdgeInsets.only(
                            top: 16,
                            left: 16,
                            right: 16,
                            bottom: 22,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Community Missions",
                                style: GoogleFonts.baloo2(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 24,
                                  color: Color(0xFF70403E),
                                ),
                              ),
                              SizedBox(height: 16),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: 5,
                                  horizontal: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: Color(0xFF9013FE).withOpacity(0.08),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        vertical: 20,
                                        horizontal: 12,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Image.asset(
                                        'assets/images/reclaim_rec.png',
                                        height: 60,
                                      ),
                                    ),

                                    Container(
                                      padding: EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Row(
                                        children: [
                                          Image.asset(
                                            'assets/images/mission_10.png',
                                            height: 80,
                                          ),
                                          SizedBox(width: 8),
                                          Image.asset(
                                            'assets/images/mission_pro.png',
                                            height: 80,
                                          ),
                                          SizedBox(width: 10),
                                          Column(
                                            children: [
                                              Image.asset(
                                                'assets/images/one_50.png',
                                                width: 50,
                                              ),
                                              Text(
                                                "250,000",
                                                style: GoogleFonts.baloo2(
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 12,
                                                  color: Color(0xFFA259FF),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 15),
                              Text(
                                "Explore the AI calendar that plans your day",
                                style: GoogleFonts.baloo2(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 20),

                        // Card bottom section
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          padding: EdgeInsets.only(
                            top: 24,
                            left: 16,
                            bottom: 0,
                            right: 16,
                          ),
                          child: Column(
                            children: [
                              Text(
                                "TIME LEFT",
                                style: GoogleFonts.manrope(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                  color: Colors.black.withOpacity(0.54),
                                ),
                              ),
                              SizedBox(height: 12),

                              // Timer
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  timeBox(formatTimeUnit(timeLeft.inDays)),
                                  timeColon(),
                                  timeBox(formatTimeUnit(timeLeft.inHours)),
                                  timeColon(),
                                  timeBox(
                                    formatTimeUnit(timeLeft.inMinutes % 60),
                                  ),
                                  timeColon(),
                                  timeBox(
                                    formatTimeUnit(timeLeft.inSeconds % 60),
                                  ),
                                ],
                              ),

                              SizedBox(height: 20),

                              // Progress bar
                              SizedBox(
                                width: 260,
                                child: Stack(
                                  children: [
                                    Container(
                                      height: 16,
                                      decoration: BoxDecoration(
                                        color: Colors.grey[300],
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    Container(
                                      height: 20,
                                      width:
                                          MediaQuery.of(context).size.width *
                                          0.85 *
                                          progress,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Color(0xFFA259FF),
                                            Color(0xFFDEC4FF),
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      alignment: Alignment.center,
                                      padding: EdgeInsets.only(left: 8),
                                    ),
                                    Positioned(
                                      left: 50,
                                      right: 50,
                                      child: RichText(
                                        textAlign: TextAlign.center,
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: "$usersJoined / $userGoal",
                                              style: GoogleFonts.baloo2(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 11,
                                                color: Colors.black,
                                              ),
                                            ),
                                            TextSpan(
                                              text: " users joined",
                                              style: GoogleFonts.baloo2(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 11,
                                                color: Colors.black,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Join button
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    LimitedBox(
                                      maxWidth: 220,
                                      // maxHeight:200,
                                      child: FlowvaButton.mediumBlack2Button(
                                        name: "Join this mission",
                                        fontSize: 14,
                                        apply: () => showDialog(
                                          context: context,
                                          barrierDismissible: true,
                                          barrierColor: Colors.transparent,
                                          builder: (context) =>
                                              ReclaimMissionPopup(),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 3),
                                    LimitedBox(
                                      maxWidth: 90,
                                      child: FlowvaButton.arrowShortWhiteButton(
                                        icon: Icon(
                                          Icons.share,
                                          color: Colors.black,
                                        ),
                                        color: Colors.black,
                                        apply: () {},
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Positioned(
                      top: 225,
                      // Adjust this to position correctly between the cards
                      left: 100,
                      // Horizontal position of left stroke
                      child: strokeConnector(),
                    ),
                    Positioned(
                      top: 225,
                      right: 100, // Horizontal position of right stroke
                      child: strokeConnector(),
                    ),
                  ],
                ),
                Image.asset("assets/images/fest.png", fit: BoxFit.contain),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(
              2, // number of indicators
              (index) => GestureDetector(
                onTap: () {
                  _scrollController.animateToPage(
                    index,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  width: 16,
                  height: 4,
                  decoration: BoxDecoration(
                    color: index == currentPage
                        ? Color(0xFF400387)
                        : Color(0xFF400387).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 28),

          // Growth Missions header
          Container(
            padding: EdgeInsets.only(top: 20, left: 16, right: 16),
            decoration: BoxDecoration(
              color: Colors.white54,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Missions",
                      style: GoogleFonts.manrope(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (ctx) => MissionsTaskScreen(),
                        ),
                      ),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: Color(0xFFF6E4E6),
                          border: Border.all(color: Color(0xFFE9E9E9)),
                          borderRadius: BorderRadius.circular(28),
                        ),
                        child: Text(
                          "See more",
                          style: GoogleFonts.manrope(
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF020617),
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Missions list
                ...missions.asMap().entries.map((entry) {
                  final idx = entry.key;
                  final mission = entry.value;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _MissionTile(
                      mission: mission,
                      onClaim: () {
                        _claimMission(idx);
                      },
                    ),
                  );
                }).toList(),
              ],
            ),
          ),

          const SizedBox(height: 20),
          Container(
            child: Stack(
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      "assets/images/giveaway_card.png",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Image.asset("assets/images/oraimo.png"),
                          SizedBox(width: 8),
                          Text(
                            'Oraimo OpenSnap Giveaway',
                            style: GoogleFonts.manrope(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: SizedBox(
                              width: 250,
                              child: Text(
                                'Refer & enter to win Oraimo’s OpenSnap!',
                                style: GoogleFonts.baloo2(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFFDCB5FF),
                                ),
                              ),
                            ),
                          ),

                          CircleAvatar(
                            radius: 45,
                            backgroundColor: Colors.white.withOpacity(0.08),
                            child: CircleAvatar(
                              radius: 40,
                              backgroundColor: Colors.white.withOpacity(0.3),
                              child: CircleAvatar(
                                radius: 35,
                                backgroundColor: Color(0xFFDEC4FF),
                                child: Image.asset(
                                  "assets/images/ear_pod.png",
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          // SvgPicture.asset("assets/images/ear_pod.svg",height: 40,),
                        ],
                      ),
                      Container(
                        height: 100,

                        alignment: Alignment.bottomCenter,
                        child: Stack(
                          alignment: Alignment.bottomCenter,
                          clipBehavior: Clip.none,
                          children: [
                            // White container
                            Positioned(
                              bottom: 40, // lift the white box slightly
                              child: Container(
                                width: 282,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.80),
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(15),
                                    topRight: Radius.circular(15),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurRadius: 6,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Ends in ',
                                      style: GoogleFonts.manrope(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: const Color(0xFF191919),
                                      ),
                                    ),
                                    _timerBox('$days days'),
                                    const Icon(
                                      Icons.more_vert,
                                      size: 14,
                                      color: Colors.black,
                                    ),
                                    _timerBox('${hours}h'),
                                    const Icon(
                                      Icons.more_vert,
                                      size: 14,
                                      color: Colors.black,
                                    ),
                                    _timerBox('${minutes}m'),
                                    const Icon(
                                      Icons.more_vert,
                                      size: 14,
                                      color: Colors.black,
                                    ),
                                    _timerBox('${seconds}s'),
                                  ],
                                ),
                              ),
                            ),

                            // Button overlapping the white box bottom
                            Positioned(
                              bottom: -10,
                              child: GestureDetector(//ReferralContestScreen() //DrawEndPage()
                                onTap: () =>
                                    Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (ctx) => ReferralContestScreen(),
                                  ),
                                ),
                                child: Container(
                                  padding: EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                  width: 320,

                                  child: Center(
                                    child: Text(
                                      'Join the draw',
                                      style: GoogleFonts.manrope(
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF2B2B2B),
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: Stack(
              alignment: Alignment.topCenter,
              clipBehavior: Clip.none,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 40.0),
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(20, 60, 20, 10),
                    decoration: BoxDecoration(
                      color: Color(0xFFF0CFFC),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.4),
                        width: 1.5,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                      image: DecorationImage(
                        image: AssetImage("assets/images/net.png"),
                        alignment: Alignment.topLeft,
                        opacity: 0.5,
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Share Your Stack",
                          style: GoogleFonts.manrope(
                            color: Colors.black.withOpacity(0.64),
                            fontWeight: FontWeight.w700,
                            fontSize: 24,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "Create and share your tool collection\nfor a chance to be featured on Flowwa",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.manrope(
                            color: Color(0xFF020617),
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 16),
                        FlowvaButton.blueButton(
                          name: "Share Stack Now",
                          apply: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (ctx) => MissionsTaskScreen(),
                            ),
                          ),
                        ),
                        const Divider(thickness: 0.4),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.info, size: 16, color: Colors.grey),
                            SizedBox(width: 6),
                            Text(
                              "Learn more",
                              style: GoogleFonts.manrope(
                                color: Color(0xFF767676),
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                // Top stack image (placeholder for now)
                Positioned(
                  top: 5,
                  child: Container(
                    height: 70,
                    width: 70,
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        _buildToolIcon(
                          Image.asset(
                            "assets/images/canvas.png",
                            fit: BoxFit.cover,
                            height: 20,
                          ),
                          5,
                        ),
                        _buildToolIcon(
                          Image.asset(
                            "assets/images/framer.png",
                            fit: BoxFit.cover,
                            height: 20,
                          ),
                          20,
                        ),
                        _buildToolIcon(
                          Image.asset(
                            "assets/images/figma.png",
                            fit: BoxFit.cover,
                            height: 20,
                          ),
                          35,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
          Stack(

            children: [
              Image.asset("assets/images/fest.png", fit: BoxFit.cover,width: double.infinity,),
              Positioned(
                bottom: 10,
                right: 20,
                left: 20,
                child: Center(
                  child: Container(
                    height: 50,
                    width: 300,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(40),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.25),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        "CLAIM NOW",
                        style: GoogleFonts.manrope(
                          color: Colors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          FollowUsCard(),

          const SizedBox(height: 20),


          Container(
            height: 425,
            child: Stack(
              children: [
                Positioned.fill(
                  child:ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      "assets/images/brown_b.png",
                      fit: BoxFit.fill,
                    ),
                  ),
                ),

                Positioned(
                  top: 10,
                  left: 2,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 6,
                    ),

                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          "assets/images/oraimo.png",
                          height: 24,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Perks and Beyond',
                          style: GoogleFonts.manrope(
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          "assets/images/one_50.png",
                          height: 12,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '1,000',
                          style: GoogleFonts.manrope(
                            fontWeight: FontWeight.w700,
                            fontSize: 10,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Align(
                  alignment: Alignment(0, -0.63),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      "Get the New Apple PC &\nEarn 1,000 Coins",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.baloo2(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment(0, 0.67),
                  child: Image.asset(
                    "assets/images/laptop.png",
                    width: 230,
                  ),
                ),
                Align(
                  alignment: Alignment(0, 0.77),
                  child: Container(
                    height: 50,
                    width: 300,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(40),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.25),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        "CLAIM NOW",
                        style: GoogleFonts.manrope(
                          color: Colors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment(0, 0.92),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildDot(true),
                      const SizedBox(width: 8),
                      _buildDot(false),
                      const SizedBox(width: 8),
                      _buildDot(false),
                    ],
                  ),
                ),

              ],
            ),
          ),
          SizedBox(height: 20),
          Container(
            height: 190,

            child: Stack(
              children: [
                Row(
                  children: [

                    Expanded(child: Container(
                      height: 170,

                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Enjoy Amazing Deals",
                            style: GoogleFonts.manrope(
                              fontWeight: FontWeight.w600,
                              fontSize: 8,
                              color: Color(0xFFA5A5A5),
                            ),),
                          SizedBox(height: 6),
                          Text("Get 20% OFF",
                            style: GoogleFonts.baloo2(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: Colors.black,
                            ),),
                          // SizedBox(height: 10),
                          Text("Jotform for 1 year \nsubscription",
                              style: GoogleFonts.manrope(
                                fontWeight: FontWeight.w600,
                                fontSize: 10,
                                color: Color(0xFF5F5F5F),
                              )),
                          SizedBox(height: 6),
                          Text("Offer lasts only for 1 year",
                              style: GoogleFonts.manrope(
                                fontWeight: FontWeight.w600,
                                fontSize: 10,
                                color: Color(0xFF9013FE),
                              )),
                          SizedBox(height: 10),
                          FlowvaButton.subButton(
                            name: "Subscribe"
                          )
                        ],
                      ),
                    )),
                    SizedBox(width: 5,),
                    Expanded(
                      child: Container(
                        height: 170,
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Container(
                          height: 170,
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 20,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xFFF0CFFC),
                            borderRadius: BorderRadius.circular(16),
                          ),

                          child: Image.asset("assets/images/jotform.png"),
                        ),
                      ),
                    ),
                  ],
                ),
                Align(
                    alignment: Alignment(0, -0.75),
                    child: Container(
                      width: 20,
                      height: 40,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(50)),)
                ),
                Align(
                  alignment: Alignment(0, 0.35),
                  child: Container(
                    width: 20,
                    height: 40,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(50)),)
                ),
              ],
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(
              3, // number of indicators
                  (index) => GestureDetector(
                onTap: () {
                  _scrollController.animateToPage(
                    index,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  width: 16,
                  height: 4,
                  decoration: BoxDecoration(
                    color: index == currentPage
                        ? Color(0xFF400387)
                        : Color(0xFF400387).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
  Widget _buildDot(bool isActive) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? Colors.white : Colors.white.withOpacity(0.4),
      ),
    );
  }
  Widget _buildToolIcon(Widget asset, double left) {
    return Positioned(
      left: left,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 2), // white border
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: CircleAvatar(
          radius: 10,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(50),
            child: asset,
          ),
        ),
      ),
    );
  }

  Widget _timerBox(String text) {
    return Container(
      margin: const EdgeInsets.only(left: 4),
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Text(
        text,
        style: GoogleFonts.manrope(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: Color(0xFF191919),
        ),
      ),
    );
  }

  Widget timeBox(String value) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      margin: EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.04),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        value,
        style: GoogleFonts.baloo2(
          fontSize: 36,
          fontWeight: FontWeight.w700,
          color: Colors.black.withOpacity(0.44),
        ),
      ),
    );
  }

  Widget timeColon() {
    return Text(
      ":",
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  Widget strokeConnector() {
    return Column(
      children: [
        // Top circle
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        // Line
        Container(width: 3, height: 30, color: Color(0xFF767676)),
        // Bottom circle
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
      ],
    );
  }
}

class _MissionTile extends StatelessWidget {
  final _Mission mission;
  final VoidCallback onClaim;

  const _MissionTile({required this.mission, required this.onClaim, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 15, top: 2, right: 2, bottom: 2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          mission.icon,
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              children: [
                SizedBox(
                  width: 180,
                  child: Text(
                    mission.title,
                    style: GoogleFonts.baloo2(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.black.withOpacity(0.50),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 6),
                mission.completed
                    ? Image.asset("assets/images/mark.png")
                    : Container(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                      child: Stack(
                                        children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Stack(
                          children: [
                            // Background color (track)
                            Container(
                              height: 15,
                              decoration: BoxDecoration(
                                color: Color(0xFFF1F1F1),
                                gradient: LinearGradient(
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
                                  width: constraints.maxWidth * mission.progress,
                                  // width proportional to value
                                  decoration: BoxDecoration(
                                    color: Color(0xFFF1F1F1),
                                    gradient:LinearGradient(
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
                            _progressTextFromValue(mission.progress),
                            style: GoogleFonts.baloo2(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color:Colors.white.withOpacity(0.32),
                            ),
                          ),
                        ),
                      ),
                                        ],
                                      ),
                    ),
                const SizedBox(height: 4),
              ],
            ),
          ),
          const SizedBox(width: 4),
          Container(
            padding: EdgeInsets.only(top: 8, right: 8, left: 8),
            // height: 80,
            width: 88,
            decoration: BoxDecoration(
              color: mission.bTitle.toLowerCase() == 'watch' ?Color(0xFFF1F1F1):Color(0xFF9013FE).withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    mission.rightIcon,
                    SizedBox(width: 5),
                    Text(
                      "${mission.reward}",
                      style: GoogleFonts.manrope(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.black.withOpacity(0.34),
                      ),
                    ),
                  ],
                ),
                // SizedBox(height: 5),
                // const SizedBox(height: 10),

                mission.bTitle.toLowerCase() != 'watch' ?  FlowvaButton.purpleButton(
                  name: "${mission.bTitle}",

                ):
                FlowvaButton.shortBallBlackButton(
                  name: "${mission.bTitle}",
                  fontSize: 12,
                  bColor: mission.bTitle.toLowerCase() != 'watch' ? Color(0xFF9013FE) : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Mission {
  final String id;
  final String title;
  Widget rightIcon;
  final String reward;
  final String bTitle;
  final double progress;
  final bool completed;

  _Mission({
    required this.id,
    required this.title,
    required this.rightIcon,
    required this.reward,
    required this.bTitle,
    required this.progress,
    required this.completed,
  });

  Widget get icon {
    switch (id) {
      case 'watch':
        return Image.asset("assets/images/play.png", height: 28);
      case 'download':
        return Image.asset("assets/images/qr.png", height: 28);
      case 'stars':
        return Image.asset("assets/images/thumb_stars.png", height: 28);
      default:
        return Container();
    }
  }

  _Mission copyWith({bool? completed}) {
    return _Mission(
      id: id,
      title: title,
      rightIcon: rightIcon,
      reward: reward,
      bTitle: bTitle,
      progress:progress ,
      completed: completed ?? this.completed,
    );
  }
}
String _progressTextFromValue(double progress) {
  // simple mapping for demo: 0 -> 0/1, 1/3 -> 1/3, etc.
  if (progress == 0.0) return '0/1';
  if ((progress - 1 / 3).abs() < 0.01) return '1/3';
  // fallback
  return '${(progress * 1).round()}/${1}';
}
