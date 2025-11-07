import 'package:flowva/features/common/flowva_button.dart';
import 'package:flowva/features/dashboard/earn/data/models/mission_res.dart';
import 'package:flowva/features/dashboard/earn/presentation/pages/referral_history_page.dart';
import 'package:flowva/features/dashboard/earn/presentation/widgets/mission_tile_widget.dart';
import 'package:flowva/features/dashboard/earn/presentation/widgets/social_media_cards.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';

import 'jackpot_page.dart';

class InviteAndEarnPage extends StatefulWidget {
   InviteAndEarnPage({super.key});

  @override
  State<InviteAndEarnPage> createState() => _InviteAndEarnPageState();
}

class _InviteAndEarnPageState extends State<InviteAndEarnPage> {
  Duration timeLeft = Duration(days: 00, hours: 24, minutes: 13, seconds: 13);
  final List<MissionResponse> missions = [
    MissionResponse(
      id: 'watch',
      title: 'Invite 10 users',
      rightIcon: Image.asset("assets/images/one_50.png", height: 22),
      reward: '50',
      bTitle: 'Claim',
      progress: 0.0,
      completed: true,
    ),
    MissionResponse(
      id: 'download',
      title: 'Invite 20 users total',
      rightIcon: Image.asset("assets/images/one_50.png", height: 22),
      reward: '100',
      bTitle: 'Claim',
      progress: 0 / 1,
      completed: false,
    ),
    MissionResponse(
      id: 'stars',
      title: 'Invite 30 users total',
      rightIcon: Image.asset("assets/images/one_50.png", height: 22),
      reward: '100',
      progress: 0 / 1,
      bTitle: 'Claim',
      completed: false,
    ),
  ];
  final tabs = ["Casual", "Professional", "Pitch"];

  bool isSelected2 = true;

  int? selectedIndex2;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
    
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  GestureDetector(
                    child: const Icon(Icons.arrow_back, color: Colors.black87),
                    onTap: () => Navigator.pop(context),
                  ),
                  SizedBox(width: 10,),
                  Text(
            "Invite and Earn",
                    style: GoogleFonts.manrope(
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF191919),
                      fontSize: 18,
                    ),
                  ),
                ],
              ),),
            Expanded(
              child: ListView(
                shrinkWrap: true,
                // crossAxisAlignment: CrossAxisAlignment.start,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                children: [
                  Text(
                    "Everything referrals invites, missions, rewards.",
                    style: GoogleFonts.manrope(
                      color: Color(0xFF767676),
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 24),

                  /// --- Invite Stats
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildStatCard(
                          "Invites", "12", Icon(Icons.group,size:18,color: Colors.black87,), Colors.black87,),
                      _buildStatCard(
                          "Qualified", "8", HugeIcon(icon: HugeIcons.strokeRoundedUserCheck02), Colors.black),
                    ],
                  ),

                  const SizedBox(height: 24),

                  /// --- Invite Button
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        LimitedBox(
                          maxWidth: 220,
                          // maxHeight:200,
                          child: FlowvaButton.mediumBlack2Button(
                              name: "Join this mission",
                              fontSize: 14,
                              apply: () {}
                          ),
                        ),
                        SizedBox(width: 3),
                        LimitedBox(
                          maxWidth: 90,
                          child: FlowvaButton.arrowShortWhiteButton(
                            icon: Icon(Icons.more_horiz, color: Colors.black),
                            color: Colors.black,
                            apply: () {},
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// --- Referral Link
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                          color: Colors.black.withOpacity(0.04), width: 1.5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Your Referral Link",
                              style: GoogleFonts.manrope(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                                color: const Color(0xFF191919),
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Icon(Icons.copy, size: 16, color: Colors.grey),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 18),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: Colors.black.withOpacity(0.04), width: 1.5),
                              boxShadow: [
                                BoxShadow(
                                    color: Color(0xFFAAA7A7).withOpacity(0.01)
                                )
                              ]
                          ),
                          child: Text(
                            "https://flowwa.ref.12419",
                            style: GoogleFonts.manrope(
                                color: const Color(0xFF9013FE),
                                fontWeight: FontWeight.w600,
                                fontSize: 16
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        /// Social Buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SocialMediaCards(
                              color: Colors.black.withOpacity(0.04),
                              textColor: Colors.black,
                              icon: Image.asset("assets/images/whatsapp.png"),
                              label: "Whatsapp",
                            ),
                            const SizedBox(width: 16),
                            SocialMediaCards(
                              color: Colors.black.withOpacity(0.04),
                              textColor: Colors.black,
                              icon: Image.asset("assets/images/x.png"),
                              label: "X (Twitter)",
                            ),
                            const SizedBox(width: 16),
                            SocialMediaCards(
                              color: Colors.black.withOpacity(0.04),
                              textColor: Colors.black,
                              icon: Image.asset("assets/images/linkedin.png"),
                              label: "LinkedIn",
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  /// --- Active Missions Section
                  Row(
                    children: [
                      _circleIcon( HugeIcon(icon: HugeIcons.strokeRoundedUserGroup,size:18),),

                      const SizedBox(width: 8),
                      Text(
                        "Active Referral Missions",
                        style: GoogleFonts.manrope(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  /// --- Mission Card
                  _buildMissionCard(),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.only(left: 15, top: 2, right: 2, bottom: 2),
                    decoration: BoxDecoration(
                      color: Color(0xFFFEF8FA),
                      borderRadius: BorderRadius.circular(16),

                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Referral Goal Board",
                          style: GoogleFonts.baloo2(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Image.asset("assets/images/vertical_progress2.png",fit:BoxFit.cover,),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                children: missions.map((m) {
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 14),
                                    child: MissionTile(
                                      mission: m,
                                      onClaim: () {
                                        // _claimMission(idx);
                                      },
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // small description under title
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(children: [
                            _circleIcon(
                            HugeIcon(icon: HugeIcons.strokeRoundedUserList,size: 18),
                            ),
                              SizedBox(width: 4,),
                            Text("Referral History",
                              style: GoogleFonts.manrope(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),)
                          ],),
                          GestureDetector(
                            onTap: ()=>Navigator.push(context, MaterialPageRoute(builder: (ctx)=>ReferralHistoryPage())),
                            child: Container(
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Color(0xFFF1F1F1),
                                borderRadius: BorderRadius.circular(50)
                              ),
                              child: Text("See more",
                                style: GoogleFonts.manrope(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF191919),
                                ),),
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 18),

                      // Referral list
                      _buildReferralCard(
                        avatar: "assets/avatar/1.png",
                        name: "Oladipupo Paul",
                        statusLabel: "Pending",
                        statusColor: Color(0xFFE9E9E9),
                        time: "2:14 PM",
                      ),
                      const SizedBox(height: 12),
                      _buildReferralCard(
                        avatar: "assets/avatar/2.png",
                        name: "Oladipupo Paul",
                        statusLabel: "Joined",
                        statusColor: const Color(0xFFE3FAE1),
                        textColor: const Color(0xFF008753),
                        time: "2:14 PM",
                      ),
                      const SizedBox(height: 12),
                      _buildReferralCard(
                        avatar: "assets/avatar/3.png",
                        name: "Oladipupo Paul",
                        statusLabel: "Declined",
                        statusColor: Color(0xFFFFEBEB),
                        textColor: const Color(0xFFCC0000),
                        time: "2:14 PM",
                      ),
                      const SizedBox(height: 12),
                      _buildReferralCard(
                        avatar: "assets/avatar/4.png",
                        name: "Oladipupo Paul",
                        statusLabel: "Pending",
                        statusColor: Color(0xFFE9E9E9),
                        time: "2:14 PM",
                      ),

                      const SizedBox(height: 26),

                      // Templates & Pre writes header
                      Row(
                        children: [
                          _circleIcon(
                              HugeIcon(icon: HugeIcons.strokeRoundedUserSharing,size: 18,)),
                          const SizedBox(width: 10),
                          Text(
                            "Templates & Pre writes",
                            style: GoogleFonts.manrope(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // segmented control (chips)
                      Container(
                        height: 40,
                        child: Row(
                          children: [
                            ListView.separated(
                              scrollDirection: Axis.horizontal,
                              shrinkWrap: true,
                              padding: const EdgeInsets.symmetric(vertical: 3),
                              itemCount: tabs.length,
                              separatorBuilder: (_, __) => const SizedBox(width: 5),
                              itemBuilder: (context, index) {
                                isSelected2 = selectedIndex2 == index;
                                return GestureDetector(
                                  onTap: () {
                                    setState(() => selectedIndex2 = index);
                                  },
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),

                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isSelected2 ? Colors.white : null,
                                      borderRadius: BorderRadius.circular(120),
                                      border: isSelected2
                                          ? Border.all(
                                        width: 0.2,
                                        color: Colors.black.withOpacity(0.6),
                                      )
                                          : null,
                                    ),
                                    child: Center(
                                      child: Text(
                                        tabs[index],
                                        style: GoogleFonts.manrope(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: isSelected2
                                              ? Colors.black
                                              : Colors.black.withOpacity(0.6),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Template card list
                      _buildTemplateCard(
                        text:RichText(
                          // textAlign: TextAlign.center,
                          text: TextSpan(
                            style: GoogleFonts.manrope(
                              color: Colors.black,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                            children: [
                              TextSpan(text: "Hey I use Flowwa to manage my tools. Join with my link: ["),
                              TextSpan(
                                text: "link",
                                style: TextStyle(
                                  color: Color(0xFF7367F0), // Purple color
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              TextSpan(text: " ] — we’re running a Boomsnap draw!"),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildTemplateCard(
                        text:RichText(
                          // textAlign: TextAlign.center,
                          text: TextSpan(
                            style: GoogleFonts.manrope(
                              color: Colors.black,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                            children: [
                              TextSpan(text: "Hey I use Flowwa to manage my tools. Join with my link: ["),
                              TextSpan(
                                text: "link",
                                style: TextStyle(
                                  color: Color(0xFF7367F0), // Purple color
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              TextSpan(text: " ] — we’re running a Boomsnap draw!"),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildTemplateCard(
                        text:RichText(
                          // textAlign: TextAlign.center,
                          text: TextSpan(
                              style: GoogleFonts.manrope(
                                color: Colors.black,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            children: [
                              TextSpan(text: "Hey I use Flowwa to manage my tools. Join with my link: ["),
                              TextSpan(
                                text: "link",
                                style: TextStyle(
                                  color: Color(0xFF7367F0), // Purple color
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              TextSpan(text: " ] — we’re running a Boomsnap draw!"),
                            ],
                          ),
                        )


                      ),

                      const SizedBox(height: 20),

                      // Tip / Anti Abuse box
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            vertical: 22, horizontal: 18),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFDF8FE),
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFDCC6FF).withOpacity(0.35),
                              blurRadius: 20,
                              offset: const Offset(0, 6),
                            )
                          ],
                        ),
                        child: Column(
                          children: [
                            Text(
                              "Tipping/Anti Abuse",
                              style: GoogleFonts.baloo2(
                                color: const Color(0xFF957DAB),
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "Don’t spam. Earn honest invites. Abuse may freeze your rewards.",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.manrope(
                                color: Colors.black,
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),
                            GestureDetector(
                              onTap: () {},
                              child: RichText(text: TextSpan(
                                children:[
                                  TextSpan(text:  "See ",
                                      style: GoogleFonts.manrope(
                                        color: Colors.grey[700],
                                        decoration: TextDecoration.underline,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                      )),
                                  TextSpan(text:  "Referral Terms ",
                                    style: GoogleFonts.manrope(
                                      color: Colors.black,
                                      decoration: TextDecoration.underline,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),),
                                  TextSpan(text:  "and ",
                                      style: GoogleFonts.manrope(
                                        color: Colors.grey[700],
                                        decoration: TextDecoration.underline,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                      )),
                                  TextSpan(text:  "Privacy Policy",
                                    style: GoogleFonts.manrope(
                                      color: Colors.black,
                                      decoration: TextDecoration.underline,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),),
                                ]
                              ))



                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// --- Stat Card
  Widget _buildStatCard(String title, String value, Widget icon,
      Color color) {
    return Container(
      width: 160,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Color(0xFFEFEFEF),
            child: CircleAvatar(
              radius: 20,
              backgroundColor: Colors.white,
              child: icon,
            ),
          ),
          const SizedBox(width: 8),
          Column(
            children: [
              Text(
                title,
                style: GoogleFonts.manrope(
                  color: Color(0xFFA5A5A5),
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                ),
              ),

              Text(
                value,
                style: GoogleFonts.manrope(
                  fontWeight: FontWeight.w700,
                  fontSize: 24,
                  color: const Color(0xFF1E1E1E),
                ),
              ),

            ],
          ),
        ],
      ),
    );
  }

  /// --- Mission Card
  Widget _buildMissionCard() {
    final days = timeLeft.inDays;
    final hours = timeLeft.inHours.remainder(24);
    final minutes = timeLeft.inMinutes.remainder(60);
    final seconds = timeLeft.inSeconds.remainder(60);
    return Container(
      child: Stack(
        // crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                "assets/images/giveaway_bg.png",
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
                    Image.asset("assets/images/oraimo.png",fit: BoxFit.cover,height: 32,),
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
                          'Enter to Win: Oraimo OpenSnap Airpods',
                          style: GoogleFonts.baloo2(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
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
                  alignment: Alignment.bottomLeft,
                  width: 320,
                  child: Text("Invite 2 friends to qualify. All qualifiers entered in the draw.",
                    style: GoogleFonts.baloo2(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.left,
                  ),
                ),
                SizedBox(height: 16,),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _timeBox("03", "DAYS"),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SvgPicture.asset(
                          'assets/images/_.svg',
                          color: Colors.white,
                        ),
                      ),
                      _timeBox("24", "HRS"),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SvgPicture.asset(
                          'assets/images/_.svg',
                          color: Colors.white,
                        ),
                      ),
                      _timeBox("00", "MIN"),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SvgPicture.asset(
                          'assets/images/_.svg',
                          color: Colors.white,
                        ),
                      ),
                      _timeBox("00", "SEC"),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: ()=>Navigator.push(context, MaterialPageRoute(builder: (ctx)=>JackpotScreen())),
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
                FlowvaButton.transparentButton(
                    name: "Mission Details"
                ),
                const SizedBox(height: 4),
                Container(

                  margin: EdgeInsets.symmetric(horizontal: 20),
                  padding: EdgeInsets.symmetric(horizontal: 12,vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(50)
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ClipRRect(
                          borderRadius:BorderRadius.circular(100),
                          child: Image.asset("assets/avatar/1.png",height: 24,)),
                      ClipRRect(
                          borderRadius:BorderRadius.circular(100),
                          child: Image.asset("assets/avatar/2.png",height: 24,)),
                      ClipRRect(
                          borderRadius:BorderRadius.circular(100),
                          child: Image.asset("assets/avatar/3.png",height: 24,)),
                      ClipRRect(
                          borderRadius:BorderRadius.circular(100),
                          child: Image.asset("assets/avatar/4.png",height: 24,)),
                      ClipRRect(
                          borderRadius:BorderRadius.circular(100),
                          child: Image.asset("assets/avatar/4.png",height: 24,)),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8,vertical: 4),
                        decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(50)
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.group,color: Colors.white,size: 15,),
                            Text('+12',
                              style: GoogleFonts.manrope(
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                fontSize: 12,
                              ),)
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Text('Qualify by inviting 2 friends who sign up via your link.',
                  style: GoogleFonts.manrope(
                    fontWeight: FontWeight.w600,
                    color: Colors.white.withOpacity(0.56),
                    fontSize: 12,
                  ),)

              ],
            ),
          ),
        ],
      ),
    );
  }

  /// --- Helper Widgets
  Widget _timeBox(String value, String label) {
    return Container(
      width: 55,
      height: 55,
      padding: EdgeInsets.only(bottom: 5, top: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white.withOpacity(0.1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            offset: const Offset(0, 4),
            blurRadius: 15,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,

        mainAxisAlignment: MainAxisAlignment.center,
        // crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            value,
            style: GoogleFonts.baloo2(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w700,
              height: 1.0,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.manrope(
              color: Colors.white70,
              fontSize: 10,
              height: 1.0,
            ),
          ),
        ],
      ),
    );
  }

  Widget timeColon() {
    return Text(
      ":",
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  // referral list item (rounded card)
  Widget _buildReferralCard({
    required String avatar,
    required String name,
    required String statusLabel,
    Color statusColor = Colors.grey,
    Color textColor = Colors.black87,
    required String time,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFFF9F9F9),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundImage: AssetImage(avatar),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.manrope(
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                // status chip
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    statusLabel,
                    style: GoogleFonts.manrope(
                      color: textColor,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // right side small circle icon and time
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5FF),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.person, size: 16, color: Colors.purple),
              ),
              const SizedBox(height: 8),
              Text(
                time,
                style: GoogleFonts.manrope(color: Color(0xFF767676),
                    fontSize: 10,
                    fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _circleIcon(Widget child) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: Color(0xFFF1F1F1),
        shape: BoxShape.circle,

      ),
      child: Center(child: child),
    );
  }

  // Template card replicating your design
  Widget _buildTemplateCard({required Widget text}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: Color(0xFFF9F9F9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE9E9E9)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02),
              blurRadius: 10,
              offset: const Offset(0, 6))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        text,

          const SizedBox(height: 12),
          Row(
            children: [
              _actionButton(icon: HugeIcon(icon: HugeIcons.strokeRoundedCopy01,size: 18,), label: "Copy", onTap: () {}),
              const SizedBox(width: 10),
              _actionButton(
                  icon: HugeIcon(icon: HugeIcons.strokeRoundedShare03,size: 18),
                  label: "Share",
                  onTap: () {}),

            ],
          ),
        ],
      ),
    );
  }

  Widget _actionButton(
      {required Widget icon, required String label, required VoidCallback onTap}) {
    return ElevatedButton.icon(
      onPressed: onTap,

      label: Row(
        children: [

          Text(
            label,
            style: GoogleFonts.manrope(
                fontSize: 13, fontWeight: FontWeight.w600),
          ),
          SizedBox(width: 4,),
          icon,
        ],
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor:  Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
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
