import 'dart:ui';

import 'package:flowva/features/common/data/constants.dart';
import 'package:flowva/features/common/routes.dart';
import 'package:flowva/features/dashboard/home/widget/focus_widget.dart';
import 'package:flowva/features/dashboard/home/widget/leader_board.dart';
import 'package:flowva/features/dashboard/home/widget/registration_step_widget.dart';
import 'package:flowva/features/dashboard/home/widget/show_welcome_message.dart';
import 'package:flowva/features/dashboard/home/widget/tool_card.dart';
import 'package:flowva/features/dashboard/home/widget/referral_widget.dart';
import 'package:flowva/features/dashboard/profile/presentation/pages/profile_page.dart';
import 'package:flowva/features/onbaording/data/bloc/user_cubit.dart';
import 'package:flowva/features/onbaording/data/model/user_profile.dart';
import 'package:flowva/session/session_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:glass/glass.dart';

import 'notifications.dart';

class FlowvaHomePage extends StatefulWidget {
  const FlowvaHomePage({super.key});

  @override
  State<FlowvaHomePage> createState() => _FlowvaHomePageState();
}

class _FlowvaHomePageState extends State<FlowvaHomePage> {
  List<Map<String, dynamic>> data = [];
  final refLink="https://app.flowvahub.com?ref=";
  late UserCubit userCubit;
  final sessionManager=SessionManager();
  UserProfile userProfile=UserProfile();
  int currentIndex = 0;
  int? avatarIndex;
  String username = '';
  bool init = true;

  @override
  void initState() {
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   showDialog(
    //     context: context,
    //     barrierColor: Colors.black.withOpacity(0.3),
    //     builder: (_) => ShowWelcomeMessage(),
    //   );
    // });
    userCubit = UserCubit();
    userCubit.fetchUserProfile();

    super.initState();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: MultiBlocProvider(
          providers:[

            BlocProvider.value(value: FlowvaRoute.userCubit),
          BlocListener<UserCubit, UserState>(
        bloc: userCubit,
        listener: (context, state) {
          print(state);
          if (state is UserLoading) {
            print(state);
            setState(() {
              init=true;
            });
          } else if (state is UserSuccess) {
            setState(() {
              init=false;
            });
            sessionManager.firstTimeUserVal=="YES"?showDialog(
              context: context,
              barrierColor: Colors.black.withOpacity(0.3),
              builder: (_) => ShowWelcomeMessage(),
            ):null;
            userProfile= state.userProfile!;
            sessionManager.firstTimeUserVal=="NO";

          }
        },
        )
  ],
  child:  init
      ? Container(
    height: 400,
    alignment: Alignment.center,
    child: const CircularProgressIndicator(
      backgroundColor: Color(0xff828282),
      valueColor: AlwaysStoppedAnimation<Color>(
        Color(0xFF9013FE),
      ),
      strokeCap: StrokeCap.round,
    ),
  )
      : Stack(
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          // Greeting Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Good afternoon,\n${userProfile.name}!",
                  style: GoogleFonts.manrope(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,

                  children: [
                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (ctx) => NotificationsPage(),
                        ),
                      ),
                      child: Container(
                        padding: EdgeInsets.only(bottom: 20),
                        child: Image.asset(
                          "assets/images/bell.png",
                          height: 30,
                          colorBlendMode: BlendMode.srcIn,
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                    ),
                    SizedBox(width: 20),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>ProfilePage(avatarIndex: avatarIndex),
                          ),
                        );

                      },
                      child: Column(
                        children: [
                          Container(
                              height: 30,
                              width: 30,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                              ),
                              clipBehavior: Clip.hardEdge,
                              child:userProfile.profilePic!=null?Image.network(userProfile.profilePic!):Container()
                          ),

                          // Text("Profile",style: GoogleFonts.manrope(
                          //   fontWeight: FontWeight.w500,
                          //   fontSize: 12,
                          //   color: Color(0xFF2B2B2B),
                          // ),),
                          SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView(
              shrinkWrap: true,

              physics: const BouncingScrollPhysics(),

              children: [
                // Spotlight card
                const SizedBox(height: 30),
                ToolCardCarousel(),
                const SizedBox(height: 40),

                // Checklist progress
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                  ),
                  child: GestureDetector(
                    onTap: () => showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      barrierColor: Colors.transparent,
                      backgroundColor: Colors.transparent,
                      // important for blur
                      builder: (_) => RegistrationStepWidget(),
                    ),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: Color(0xFFF8F7FF),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: ListTile(
                        leading: Transform.rotate(
                          angle: -4.14 / 2,
                          // Rotate -90 degrees (counterclockwise)
                          child: CircularProgressIndicator(
                            value: 2 / 6,
                            strokeWidth: 4,
                            color: Colors.purple,
                            backgroundColor: Colors.white70,
                          ),
                        ),
                        title: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              "You have completed 1 of 6",
                              style: GoogleFonts.manrope(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Colors.black,
                              ),
                            ),
                            Text(
                              "Welcome! Let’s help you get started",
                              style: GoogleFonts.manrope(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF5F5F5F),
                              ),
                            ),
                          ],
                        ),
                        trailing: const Icon(
                          Icons.arrow_forward_ios,
                          size: 16,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Feature cards row
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _featureCard(
                          "Discover",
                          ClipRRect(
                            borderRadius: BorderRadius.circular(
                              15,
                            ),
                            child: Image.asset(
                              'assets/images/dd.png',
                              fit: BoxFit.cover,
                              height: 85,
                            ),
                          ),
                          Image.asset(
                            "assets/images/timer.png",
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: _featureCard(
                          "Library",
                          ClipRRect(
                            borderRadius: BorderRadius.circular(
                              15,
                            ),
                            child: Image.asset(
                              'assets/images/dd.png',
                              fit: BoxFit.cover,
                              height: 85,
                            ),
                          ),
                          Image.asset(
                            "assets/images/book.png",
                            fit: BoxFit.fill,
                          ),
                          badge: '8',
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Progress bar
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                  ),
                  child: GestureDetector(
                    child: Container(
                      // padding: const EdgeInsets.all(2),
                      height: 80,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          width: 0.2,
                          color: Colors.black54,
                        ),

                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          // Left Section
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(
                                left: 12,
                              ),
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 10),
                                  // Title + Arrow
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment
                                        .spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            "5 offers to unlock",
                                            style:
                                            GoogleFonts.manrope(
                                              fontWeight:
                                              FontWeight
                                                  .w500,
                                              fontSize: 12,
                                              color: Color(
                                                0xFF2B2B2B,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 4,
                                          ),
                                          const Icon(
                                            Icons
                                                .arrow_forward_ios_rounded,
                                            size: 12,
                                            color: Colors.black54,
                                          ),
                                        ],
                                      ),
                                      Text(
                                        "1,612",
                                        style:
                                        GoogleFonts.manrope(
                                          fontWeight:
                                          FontWeight.w600,
                                          fontSize: 16,
                                        ),
                                      ),
                                      Text(
                                        " / 2,000",
                                        style:
                                        GoogleFonts.manrope(
                                          fontWeight:
                                          FontWeight.w500,
                                          fontSize: 12,
                                          color:
                                          Colors.black54,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 5),
                                  // Progress Bar
                                  // Wrap this inside your widget tree
                                  Container(
                                    height: 8,

                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      borderRadius:
                                      BorderRadius.circular(
                                        20,
                                      ),
                                      color: Color(0xFFF1F1F1),
                                    ),

                                    child: Stack(
                                      children: [
                                        FractionallySizedBox(
                                          widthFactor:
                                          1612 / 2000,
                                          // progress percentage
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(
                                                10,
                                              ),
                                              gradient: const LinearGradient(
                                                colors: [
                                                  Color(
                                                    0xFFCE9FFC,
                                                  ),
                                                  Color(
                                                    0xFF7367F0,
                                                  ),
                                                ],
                                                begin: Alignment
                                                    .centerLeft,
                                                end: Alignment
                                                    .centerRight,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  // Bottom text
                                  RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: "Just 2,000 ",
                                          style:
                                          GoogleFonts.manrope(
                                            fontSize: 10,
                                            color: Colors
                                                .black54,
                                            fontWeight:
                                            FontWeight
                                                .w500,
                                          ),
                                        ),
                                        TextSpan(
                                          text: "Coins",
                                          style:
                                          GoogleFonts.manrope(
                                            fontSize: 12,
                                            color:
                                            Colors.purple,
                                            fontWeight:
                                            FontWeight
                                                .w600,
                                          ),
                                        ),
                                        TextSpan(
                                          text:
                                          " until your next win ✨",
                                          style:
                                          GoogleFonts.manrope(
                                            fontSize: 10,
                                            color: Colors
                                                .black54,
                                            fontWeight:
                                            FontWeight
                                                .w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(width: 15),

                          // Right Section - Circular Rewards
                          Stack(
                            children: [
                              Positioned.fill(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.only(
                                    bottomRight: Radius.circular(
                                      15,
                                    ),
                                    topRight: Radius.circular(15),
                                  ),
                                  child: Image.asset(
                                    'assets/images/dd.png',
                                    fit: BoxFit.cover,
                                    height: 85,
                                  ),
                                ),
                              ),
                              // Your foreground content here
                              Padding(
                                padding: const EdgeInsets.all(
                                  15.0,
                                ),
                                child: Column(
                                  children: [
                                    Image.asset(
                                      "assets/images/one_50.png",
                                      height: 30,
                                    ),
                                    // const SizedBox(height: 2),
                                    Text(
                                      "Rewards",
                                      style: GoogleFonts.manrope(
                                        fontSize: 11,
                                        fontWeight:
                                        FontWeight.w500,
                                        color: Colors.black87,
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
                  ),
                ),

                const SizedBox(height: 40),

                // Title
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Color(0xFFF1F1F1),
                        child: HugeIcon(
                          icon: HugeIcons.strokeRoundedTarget02,
                          color: Colors.black,
                          size: 20.0,
                          strokeWidth: 2.5, // Custom stroke width
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(
                        "Growth Missions",
                        style: GoogleFonts.manrope(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),

                // Timeline with 3 mission cards
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        "assets/images/vertical_progress.png",
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Stack(
                          children: [
                            Column(
                              // shrinkWrap: true,
                              children: [
                                _buildMissionStep(
                                  context,
                                  title: "Watch the Flowva video",
                                  subtitle: "Video",
                                  icon: HugeIcon(
                                    icon: HugeIcons
                                        .strokeRoundedYoutube,
                                    color: Colors.grey,
                                    size: 20.0,
                                    strokeWidth: 2.5,
                                  ),
                                  icon2: Image.asset(
                                    "assets/images/one_50.png",
                                    height: 20,
                                  ),
                                  buttonText: "Watch",
                                  rightWidget: Image.asset(
                                    "assets/images/play.png",
                                    width: 109,
                                    height: 92,
                                  ),
                                  isCompleted: true,
                                ),
                                _buildMissionStep(
                                  context,
                                  title: "Download our App",
                                  subtitle: "Store",
                                  icon: SvgPicture.asset(
                                    "assets/images/play-square.svg",
                                    height: 16,
                                  ),
                                  icon2: Image.asset(
                                    "assets/images/one_50.png",
                                    height: 20,
                                  ),
                                  buttonText: "Download",
                                  rightWidget: Image.asset(
                                    "assets/images/qr.png",
                                    width: 109,
                                    height: 92,
                                  ),
                                  isCompleted: true,
                                ),
                                _buildMissionStep(
                                  context,
                                  title:
                                  "Love our platform?\nDrop us some stars",
                                  subtitle:
                                  "Figma   Framer   Canva",
                                  icon: SvgPicture.asset(
                                    "assets/images/play-square.svg",
                                    height: 20,
                                  ),
                                  icon2: Image.asset(
                                    "assets/images/one_50.png",
                                    height: 20,
                                  ),
                                  buttonText: "Review tool",
                                  rightWidget: Image.asset(
                                    "assets/images/thumb_stars.png",
                                    width: 109,
                                    height: 92,
                                  ),
                                  isCompleted: false,
                                ),
                              ],
                            ),
                            Positioned(
                              left: 0,
                              right: 0,
                              bottom: 0,
                              child: IgnorePointer(
                                child: Container(
                                  height: 110,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Colors.white.withOpacity(
                                          0,
                                        ),
                                        // fully transparent top
                                        Colors.white.withOpacity(
                                          0.9,
                                        ),
                                        // fade into white
                                        Colors.white,
                                        // solid white bottom
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                  ),
                  child: ReferralPage(referralCode:userProfile.referralCode),
                ),
              ],
            ),
          ),
        ],
      ),
      Positioned(
        left: 20,
        right: 0,
        bottom:
        0, // same base as the button so glow sits behind it
        child: Center(
          child: SizedBox(
            width: 100,
            height: 60,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Purple soft central glow
                Container(
                  width: 100,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(60),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(
                          0xFF7367F0,
                        ).withOpacity(0.5),
                        blurRadius: 20,
                        spreadRadius: 6,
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
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(60),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(
                            0xFFFF8A80,
                          ).withOpacity(0.5),
                          blurRadius: 60,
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
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (ctx) => FocusTimerPage(),
              ),
            );
          },
          child: Center(
            child: Container(
              width: 104,
              height: 41,
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 12,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Focus",
                    style: GoogleFonts.manrope(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF191919),
                    ),
                  ),
                  SizedBox(width: 8),
                  // Icon(Icons.graphic_eq, size: 18),
                  Icon(Icons.graphic_eq, size: 18),
                ],
              ),
            ),
          ),
        ),
      ),
    ],
  ),
),
      ),
    );
  }

  Widget _featureCard(
    String label,
    Widget icon,
    Widget icon2, {
    String? badge,
  }) {
    return Container(
      height: 105, // Set desired height here
      width: 87,
      decoration: BoxDecoration(
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.black.withOpacity(0.15),
        //     blurRadius: 12,
        //     offset: const Offset(0, 3),
        //   ),
        // ]
      ), // Optional
      child: Stack(
        // fit: StackFit.expand,
        children: [
          // Background image
          Positioned.fill(child: icon),

          // Foreground content
          Align(
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                icon2,
                const SizedBox(height: 10),
                Text(
                  label,
                  style: GoogleFonts.manrope(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),

          // Badge
          badge != null
              ? Positioned(
                  top: -2,
                  right: -2,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(50),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                      child:
                          Container(
                            width: 40,
                            height: 40,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.3),
                              // shape: BoxShape.circle,
                              borderRadius: BorderRadius.circular(50),
                              border: Border.all(
                                width: 2,
                                color: Colors.white30,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: 3,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Center(
                              child: Text(
                                badge.toString(),
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.purple,
                                ),
                              ),
                            ),
                          ).asGlass(
                            blurX: 50,
                            blurY: 50,
                            clipBorderRadius: BorderRadius.circular(50),
                          ),
                    ),
                  ),
                )
              : Container(),
        ],
      ),
    );
  }

  Widget _buildMissionStep(
    BuildContext context, {
    required String title,
    required String subtitle,
    required Widget icon,
    required Widget icon2,
    required String buttonText,
    required Widget rightWidget,
    required bool isCompleted,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Left content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.manrope(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    subtitle.toLowerCase() == "store"
                        ? Row(
                            children: [
                              HugeIcon(
                                icon: HugeIcons.strokeRoundedPlayStore,
                                color: Colors.grey,
                                size: 20.0,
                                strokeWidth: 2.5, // Custom stroke width
                              ),
                              const SizedBox(width: 10),
                              HugeIcon(
                                icon: HugeIcons.strokeRoundedAppStore,
                                color: Colors.grey,
                                size: 20.0,
                                strokeWidth: 2.5, // Custom stroke width
                              ),
                            ],
                          )
                        : subtitle.contains("Figma")
                        ? Row(
                            children: [
                              Image.asset(
                                "assets/images/figma.png",
                                height: 20,
                              ),
                              const SizedBox(width: 15),
                              Image.asset(
                                "assets/images/framer.png",
                                height: 20,
                              ),
                              const SizedBox(width: 15),
                              Image.asset(
                                "assets/images/canvas.png",
                                height: 16,
                              ),
                            ],
                          )
                        : icon,
                    const SizedBox(width: 6),
                    Text(
                      subtitle.contains("Figma") ? "" : subtitle,
                      style: GoogleFonts.manrope(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    icon2,
                    const SizedBox(width: 4),
                    Text(
                      "50 points",
                      style: GoogleFonts.manrope(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.black,
                    backgroundColor: Colors.white,
                    side: BorderSide(color: Colors.grey.shade300),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 15),
                  ),
                  onPressed: () {},
                  child: subtitle.toLowerCase() == "store"
                      ? Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            HugeIcon(
                              icon: HugeIcons.strokeRoundedDownload04,
                              color: Colors.black,
                              size: 20.0,
                              strokeWidth: 2.5, // Custom stroke width
                            ),
                            const SizedBox(width: 10),
                            Text(
                              "Download",
                              style: GoogleFonts.manrope(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        )
                      : subtitle.contains("Figma")
                      ? Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "Rate our app",
                              style: GoogleFonts.manrope(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(width: 10),
                            HugeIcon(
                              icon: HugeIcons.strokeRoundedArrowUpRight01,
                              color: Colors.black,
                              size: 20.0,
                              strokeWidth: 2.5, // Custom stroke width
                            ),
                          ],
                        )
                      : Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SvgPicture.asset(
                              "assets/images/play.svg",
                              height: 16,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              "Watch",
                              style: GoogleFonts.manrope(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),

          // Right widget (3D play, QR, stars)
          rightWidget,
        ],
      ),
    );
  }
}
