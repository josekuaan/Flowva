import 'package:flowva/features/common/flowva_button.dart';
import 'package:flowva/features/common/flowva_colors.dart';
import 'package:flowva/features/dashboard/earn/presentation/pages/badge_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';



class ReferralPage extends StatelessWidget {
  String?referralCode;
   ReferralPage( {this.referralCode,super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // "Go to missions" centered pill
        Center(
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
              side: BorderSide(color: Colors.grey.shade300),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              backgroundColor: Colors.white,
            ),
            onPressed: () {},
            child: Text(
              'Go to missions',
              style: GoogleFonts.manrope(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ),
        ),
        const SizedBox(height: 18),

        // Curated header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Curated just for you',
              style: GoogleFonts.manrope(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 3,
                ),
                side: BorderSide(color: Colors.grey.shade300),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                backgroundColor: Colors.white,
              ),
              onPressed: (){},
              child: Text(
                'See more',
                style: GoogleFonts.manrope(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Curated horizontal icons
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            curatedTile(
              'Canva',
              Image.asset("assets/images/canvas.png", height: 22),
            ),
            curatedTile(
              'Figma',
              Image.asset("assets/images/figma.png", height: 22),
            ),
            curatedTile(
              'Canva',
              Image.asset("assets/images/adobe.png", height: 22),
            ),
            curatedTile(
              'Pitch',
              Image.asset("assets/images/pitch.png", height: 22),
            ),
          ],
        ),

        const SizedBox(height: 40),

        // Big invite card / illustration
        Container(
          height: 220,
          // color: Colors.red,
          width: double.infinity,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
          // padding: EdgeInsets.symmetric(horizontal: 10),
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  "assets/images/invite_bg.png",
                  fit: BoxFit.cover,
                  width: 300,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: Image.asset(
                      "assets/images/gift_bag.png",
                      height: 67,
                    ),
                  ),
                  SizedBox(height: 8),
                  Image.asset("assets/images/logo.png", height: 30),
                  SizedBox(height: 8),
                  Text(
                    'Invite with Ease',
                    style: GoogleFonts.manrope(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ],
          ),
        ),
        Center(
          child: Text(
            'Every friend counts: 25 Coins for you, 25 for them.',
            textAlign: TextAlign.center,
            style: GoogleFonts.manrope(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF5F5F5F),
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Referral card
        Container(
          width: double.infinity,
          height: 330,
          decoration: BoxDecoration(
            color: kBackground,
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
          child: GestureDetector(
            onTap: (){
              Clipboard.setData(
                ClipboardData(text: 'https://app.flowvahub.com?ref=$referralCode'),
              );
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Referral link copied to clipboard!'),
                  behavior: SnackBarBehavior.floating,
                  duration: const Duration(seconds: 2),
                ),
              );
            },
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
                Container(
                  width: 270,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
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
                        'https://app.flowvahub.com?ref=$referralCode',
                        style: GoogleFonts.manrope(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: kPurple,
                        ),

                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                Container(
                  width: double.infinity,
                  height: 220,
                  decoration: BoxDecoration(
                    color: kCard,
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
        ),

        const SizedBox(height: 20),
      ],
    );
  }

  // small helper that builds each curated tile
  Widget curatedTile(String label, Widget icon) {
    return Column(
      children: [
        Container(
          width: 74,
          height: 78,
          decoration: BoxDecoration(
            color: kCard,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 10,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Center(
            child: Container(
              width: 74,
              height: 78,
              decoration: BoxDecoration(
                color: kLightGray,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  icon,
                  SizedBox(height: 10),
                  Text(
                    label,
                    textAlign: TextAlign.center,

                    style: GoogleFonts.manrope(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF191919),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// the color is clean  will use later
// Container(
// width: 72,
// height: 72,
// decoration: BoxDecoration(
// color: Colors.white,
// borderRadius: BorderRadius.circular(12),
// boxShadow: [
// BoxShadow(
// color: Colors.black.withOpacity(0.04),
// blurRadius: 10,
// offset: const Offset(0, 6),
// )
// ],
// ),
// child: Center(
// child: Container(
// width: 44,
// height: 44,
// decoration: BoxDecoration(
// color: Color(0xFFF1F1F6),
// borderRadius: BorderRadius.circular(10),
// ),
// child: Center(child: Icon(icon, color: kPurple, size: 22)),
// ),
// ),
// ),
