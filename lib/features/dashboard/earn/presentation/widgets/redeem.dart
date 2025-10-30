import 'dart:async';
import 'package:flowva/features/common/flowva_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class RedeemOverviewPage extends StatefulWidget {
  const RedeemOverviewPage({super.key});

  @override
  State<RedeemOverviewPage> createState() => _RedeemOverviewPageState();
}

class _RedeemOverviewPageState extends State<RedeemOverviewPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  Duration remaining = const Duration(
    days: 30,
    hours: 24,
    minutes: 3,
    seconds: 3,
  );
  Timer? timer;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() {
          if (remaining.inSeconds > 0) {
            remaining = remaining - const Duration(seconds: 1);
          }
        });
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final days = remaining.inDays;
    final hours = remaining.inHours.remainder(24);
    final minutes = remaining.inMinutes.remainder(60);
    final seconds = remaining.inSeconds.remainder(60);

    return ListView(
      shrinkWrap: true,
      padding: EdgeInsets.only(top: 16),
      children: [
        // 🎁 Giveaway Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.5),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                      color: Colors.black,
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
                          color: Color(0xFFAB7A7A),
                        ),
                      ),
                    ),
                  ),

                  CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 30,
                      backgroundColor: Color(0xFFFF8687).withOpacity(0.19),
                      child: Image.asset(
                        "assets/images/ear_pod.png",
                        fit: BoxFit.cover,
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
                        decoration: const BoxDecoration(
                          color: Colors.white,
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
                      bottom: -20,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                        ),
                        width: 320,
                        clipBehavior: Clip.hardEdge,
                        child: FlowvaButton.noneOutlineBlackButton(
                          name: "Refer your friends",
                          fontSize: 14,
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

        const SizedBox(height: 20),

        // 💡 Info Box
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              const Icon(Icons.info_outline, color: Colors.black),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Keep engaging to unlock more rewards',
                      style: GoogleFonts.manrope(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextButton(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: () {},
                      child: Text(
                        'How to earn more points?',
                        style: GoogleFonts.manrope(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF9013FE),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // 🧭 Tabs
        TabBar(
          controller: _tabController,
          indicatorColor: Color(0xFF9013FE),
          indicatorWeight: 2.5,
          labelColor: Colors.black,
          unselectedLabelColor: Colors.black54,
          labelStyle: GoogleFonts.manrope(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: Colors.black,
            letterSpacing: 0.2,
          ),
          tabs: [
            Tab(text: 'JACKPOT & GIVEAWAYS'),
            Tab(text: 'GIFTS & VIRTUAL CARDS'),
          ],
        ),

        const SizedBox(height: 20),

        // 💰 Jackpot Cards
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.341,
          child: TabBarView(
            controller: _tabController,
            children: [
              // First tab placeholder
              _rewardCard(
                icon: Icons.savings,
                title: 'Flowva Jackpot 🏆',
                subtitle: SizedBox(
                  width: 250,
                  child: RichText(
                    // textAlign: TextAlign.center,
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Your chance to win',
                          style: GoogleFonts.manrope(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF2B2B2B),
                          ),
                        ),
                        TextSpan(
                          text: ' 50,000 Coins',
                          style: GoogleFonts.manrope(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF9013FE),
                          ),
                        ),
                        TextSpan(
                          text:
                              '  is here. Invite a friend and let the adventure begin!',
                          style: GoogleFonts.manrope(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF2B2B2B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                cost: '100 Coins',
                tag: 'Hot',
                tagColor: Color(0xFFFE5613),
                buttonText: 'Enter Jackpot',
                active: false,
              ),

              // Second tab: Gifts & Virtual Cards
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.70,
                padding: EdgeInsets.only(top: 5),
                shrinkWrap: true,
                children: [
                  buildRewardCard(
                    title: "Bank Transfer",
                    imagePath: "assets/images/dollar.png",
                    coins: "10,000 Coins",
                    isActive: false,
                  ),
                  buildRewardCard(
                    title: "Paypal",
                    imagePath: "assets/images/slant_visa.png",
                    coins: "10,000 Coins",
                    isActive: true,
                  ),
                  buildRewardCard(
                    title: "Giftcard",
                    imagePath: "assets/images/giftCard.png",
                    coins: "5,000 Coins",
                    isActive: true,
                    isHot: true,
                  ),
                  buildRewardCard(
                    title: "Virtual Card",
                    imagePath: "assets/images/stack_card.png",
                    coins: "10,000 Coins",
                    isActive: false,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildRewardCard({
    required String title,
    required String imagePath,
    required String coins,
    required bool isActive,
    bool isHot = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 🔥 Hot badge + Image
          Stack(
            alignment: Alignment.topRight,
            children: [
              Center(
                child: Image.asset(imagePath, height: 50, fit: BoxFit.contain),
              ),
              if (isHot)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  margin: const EdgeInsets.only(right: 5, top: 3),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "🔥Hot",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.orange,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: GoogleFonts.manrope(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            decoration: BoxDecoration(
              color: Color(0xFFF5EBFF),
              borderRadius: BorderRadius.circular(30),
              // boxShadow: [
              //   BoxShadow(
              //     color: Colors.black.withOpacity(0.06),
              //     blurRadius: 6,
              //   ),
              // ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset("assets/images/one_50.png", height: 12),
                const SizedBox(width: 6),
                Text(
                  ' 10,000 coins',
                  style: GoogleFonts.manrope(
                    fontWeight: FontWeight.w700,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          // Claim Button
          Container(
            width: double.infinity,
            height: 60,
            padding: EdgeInsets.symmetric(vertical: 6, horizontal: 15),
            decoration: BoxDecoration(),

            child: isActive
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(50),
                    child: FlowvaButton.shortBlackButtonNoOutline(
                      name: "Claim now",
                    ),
                  )
                : ClipRRect(
                    borderRadius: BorderRadius.circular(50),

                    child: FlowvaButton.shortInactiveButton(name: "Claim now"),
                  ),
          ),
          Divider(color: Color(0xFF767676), thickness: 0.1),
          // Learn more
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.info, size: 16, color: Color(0xFF767676)),
              SizedBox(width: 4),
              Text(
                "Learn more",
                style: GoogleFonts.manrope(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF767676),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _rewardCard({
    required IconData icon,
    required String title,
    required Widget subtitle,
    required String cost,
    required String buttonText,
    required bool active,
    String? tag,
    Color? tagColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.4),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 4,
            spreadRadius: -3,
            offset: const Offset(5, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              if (tag != null) ...[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: tagColor?.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.local_fire_department,
                        color: Color(0xFFFE5613),
                        size: 14,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        tag,
                        style: TextStyle(
                          color: tagColor,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
          Image.asset("assets/images/flying_coins.png"),
          const SizedBox(height: 10),
          Text(
            title,
            style: GoogleFonts.manrope(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 4),
          subtitle,
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: FlowvaButton.noneOutlineBlackButton(
              name: "Invite a friend to win",
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.info, size: 16, color: Colors.black45),
              SizedBox(width: 4),
              Text(
                'Learn more',
                style: GoogleFonts.manrope(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF767676),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _timerBox(String text) {
    return Container(
      margin: const EdgeInsets.only(left: 4),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.04),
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
}
