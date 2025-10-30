import 'dart:ui';

import 'package:flowva/features/common/flowva_button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';

class ReclaimMissionPopup extends StatelessWidget {
   ReclaimMissionPopup({super.key});
final email=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
          child: Container(color: Colors.black.withOpacity(0.2)),
        ),
        StatefulBuilder(
          builder: (context,s) {
            return Dialog(
              backgroundColor: Colors.white.withOpacity(0.9),
              insetPadding: const EdgeInsets.all(10),
              child: Container(
                padding: const EdgeInsets.all(16),

                child: SingleChildScrollView(
                  child: Column(
                    // crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Close button
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            "Here’s how to join\nthis mission",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.baloo2(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                          Container(
                            height: 36,
                            width: 36,
                            margin: EdgeInsets.only(left: 40, bottom: 30),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Color(0xFFF1F1F1),
                              borderRadius: BorderRadius.circular(120),
                              border: Border.all(
                                width: 0.2,
                                color: Colors.black.withOpacity(0.6),
                              ),
                            ),
                            child: IconButton(
                              onPressed: () => Navigator.pop(context),
                              icon: HugeIcon(icon: HugeIcons.strokeRoundedCancel01),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                     Row(
                       children: [
                         Image.asset("assets/images/verticalProgress2.png"),
                         SizedBox(width: 10),
                         Flexible(
                           child: Column(
                             children: [
                               // Step 1
                               _buildStep(
                                 number: "1",
                                 title: "Create a Reclaim account",
                                 icon: Image.asset(
                                   "assets/images/reclaim_rec.png",
                                   height: 50,
                                 ),
                               ),

                               const SizedBox(height: 16),

                               // Step 2
                               _buildStep(
                                 number: "2",
                                 title: "Create your first task inside Reclaim",
                                 icon: Image.asset("assets/images/note.png", height: 40),
                               ),

                               const SizedBox(height: 16),

                               // Step 3
                               _buildStep3(s),
                             ],
                           ),
                         ),
                       ],
                     ),

                      const SizedBox(height: 28),

                      // Claim Prize button
                     email.text.isNotEmpty? FlowvaButton.blueButton(
                        name: "Claim prize"
                      ):FlowvaButton.inactiveButton(
                         name: "Claim prize"
                     )
                    ],
                  ),
                ),
              ),
            );
          }
        ),
      ],
    );
  }

  Widget _buildStep({
    required String number,
    required String title,
    required Widget icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: GoogleFonts.manrope(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ),
          icon,
        ],
      ),
    );
  }

  Widget _buildStep3(StateSetter s) {
    return  Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Share a screenshot of your first Reclaim task with us",
                style: GoogleFonts.manrope(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Image.asset(
                    'assets/images/mission_10.png',
                    height: 50,
                  ),
                  SizedBox(width: 8),
                  Image.asset(
                    'assets/images/mission_pro.png',
                    height: 50,
                  ),
                  SizedBox(width: 10),
                  Image.asset(
                    'assets/images/one_50.png',
                    width: 30,
                  ),
                  SizedBox(width: 10),
                  Text(
                    "+50 points",
                    style: GoogleFonts.manrope(
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                      color: Color(0xFF5F5F5F),
                    ),
                  ),

                ],
              ),

              const SizedBox(height: 12),

              TextField(
                controller: email,
                onChanged: (v){
                  s((){
                    email.text;
                  });
                },
                decoration: InputDecoration(
                  hintText: "Email address",
                  labelStyle: GoogleFonts.manrope(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF767676),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Color(0xFFFE9E9E9),),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Color(0xFFFE9E9E9),),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 10,
                ),
                decoration: BoxDecoration(
                  color: Color(0xFFF9F9F9),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Color(0xFFFE9E9E9)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Upload screenshot",
                      style: GoogleFonts.manrope(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),
                    HugeIcon(icon: HugeIcons.strokeRoundedImageCrop),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
