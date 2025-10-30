import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';



class ViewStack extends StatelessWidget {
  const ViewStack({super.key});

  @override
  Widget build(BuildContext context) {
    final apps = [
      {
        "name": "Figma \nThe Collabora…",
        "category": "Design",
        "image": "assets/images/figmab.png",
      },
      {
        "name": "ChatGPTAI \nat your fing...",
        "category": "Productivity",
        "image": "assets/images/chatb.png",
      },
      {
        "name": "Notion \nThe AI worksp…",
        "category": "Productivity",
        "image": "assets/images/notionb.png",
      },
      {
        "name": "Slack \nWork Manage…",
        "category": "Productivity",
        "image": "assets/images/sb.png",
      },
      {
        "name": "Zoom \nmeeting build…",
        "category": "Productivity",
        "image": "assets/images/zoomb.png",
      },
      {
        "name": "Github \nBuild & Ship…",
        "category": "Productivity",
        "image": "assets/images/githubb.png",
      },
    ];

    return Stack(
      children: [
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
          child: Container(color: Colors.black.withOpacity(0.2)),
        ),

        Container(
          height: 650,
          margin: EdgeInsets.only(top: 60),
          decoration: BoxDecoration(
            border: Border.all(
              width: 0.2,
              color: Colors.black.withOpacity(0.2),
            ),
          ),
          child: Dialog(
            backgroundColor: Colors.transparent,
            insetPadding: const EdgeInsets.all(10),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                child: SizedBox(
                  child: Stack(
                    // mainAxisSize: MainAxisSize.min,
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(1),
                          child: Image.asset(
                            'assets/images/pop_bg2.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 20,
                          horizontal: 16,
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Center(
                                    child: Text(
                                      "AI Stack",
                                      style: GoogleFonts.manrope(
                                        fontSize: 28,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.black,
                                      ),
                                      textAlign: TextAlign.start,
                                    ),
                                  ),
                                ),

                                Container(
                                  height: 36,
                                  width: 36,
                                  alignment: Alignment.topRight,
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
                                    icon: HugeIcon(
                                      icon: HugeIcons.strokeRoundedCancel01,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 30),

                            // Grid of cards
                            Expanded(
                              child: GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: apps.length,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 3,
                                      crossAxisSpacing: 16,
                                      mainAxisSpacing: 16,
                                      childAspectRatio: 0.50,
                                    ),

                                itemBuilder: (context, index) {
                                  final app = apps[index];

                                  return Stack(
                                    children: [
                                      Positioned.fill(
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          child: Image.asset(
                                            'assets/images/pop_bg2.png',
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            width: 0.1,
                                            color: Colors.black54,
                                          ),
                                          // color: Color(0xFFF5F0F6),
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          // boxShadow: [
                                          //   BoxShadow(
                                          //     color: Colors.black12,
                                          //     blurRadius: 6,
                                          //     offset: Offset(0, 2),
                                          //   ),
                                          // ],
                                        ),
                                        padding: const EdgeInsets.all(8),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Center(
                                              child: Image.asset(
                                                app["image"] as String,
                                                height: 90,
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                            Center(
                                              child: Text(
                                                app["name"] as String,
                                                style: GoogleFonts.manrope(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.black,
                                                ),
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                textAlign: TextAlign.center,
                                              ),
                                            ),
                                            SizedBox(height: 10),
                                            Text(
                                              app["category"] as String,
                                              style: GoogleFonts.manrope(
                                                fontSize: 10,
                                                fontWeight: FontWeight.w400,
                                                color: Color(0xFFA5A5A5),
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                            Center(
                                              child: Container(
                                                width: double.infinity,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 4,
                                                    ),
                                                decoration: BoxDecoration(
                                                  color: Colors.white
                                                      .withOpacity(0.6),
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  border: Border.all(
                                                    width: 0.2,
                                                    color: Colors.black
                                                        .withOpacity(0.2),
                                                  ),
                                                ),
                                                child: const Icon(
                                                  Icons.more_horiz,
                                                  size: 16,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),

                            const SizedBox(height: 24),

                            // Edit Stack button
                            GestureDetector(
                              onTap: () {},
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 16,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.6),
                                  borderRadius: BorderRadius.circular(50),
                                  border: Border.all(
                                    width: 0.5,
                                    color: Colors.black.withOpacity(0.2),
                                  ),
                                ),
                                width: double.infinity,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    HugeIcon(
                                      icon: HugeIcons.strokeRoundedEdit03,
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      "Edit Stack",
                                      style: GoogleFonts.manrope(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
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
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _avatarCircle(String initial, Color color) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        border: Border.all(color: Colors.white, width: 2),
      ),
      alignment: Alignment.center,
      child: Text(
        initial,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}
