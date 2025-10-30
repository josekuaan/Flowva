import 'dart:ui';

import 'package:flowva/features/common/flowva_button.dart';
import 'package:flowva/features/dashboard/discover/data/models/default_tools_response.dart';
import 'package:flowva/features/dashboard/discover/presentation/widgets/compare_tools.dart';
import 'package:flowva/features/dashboard/library/presentation/widgets/compare_tool_widget.dart';
import 'package:flowva/features/dashboard/library/presentation/widgets/track_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';

class RemoveToolSheet extends StatelessWidget {
   RemoveToolSheet( {super.key, required this.tool,required  this.tools});

   Tools tool;
   List<Tools> tools=[];

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
          child: Container(
            color: Colors.black.withOpacity(0.5), // Optional dark overlay
          ),
        ),
        DraggableScrollableSheet(
          initialChildSize: 0.56,
          minChildSize: 0.3,
          maxChildSize: 0.9,
          builder: (ctx, scrollController) {
            return ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white, // translucent
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 60,
                      height: 6,
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: Colors.grey[400],
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),

                    // Header with close button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Image.network(tool.iconUrl!, height: 42.5, width: 42.5),
                            SizedBox(width: 8),
                            Text(tool.title!,style: GoogleFonts.manrope(
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                                color:  Colors.black
                            ))
                          ],
                        ),
                        Container(
                          height: 36,
                          width: 36,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: Color(0xFFF1F1F1),
                              borderRadius: BorderRadius.circular(120),
                              border:Border.all(width: 0.2,color: Colors.black.withOpacity(0.6))
                          ),
                          child: IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon:HugeIcon(icon: HugeIcons.strokeRoundedCancel01),
                          ),
                        ),
                      ],
                    ),
                SizedBox(height:10),
                    Divider(color: Colors.black.withOpacity(0.2),thickness: 0.5,),

                    Expanded(
                      child: ListView(
                        shrinkWrap: true,
                        children: [
                         SizedBox(height:20),

                          GestureDetector(
                            onTap: (){
                              Navigator.pop(context);
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                barrierColor: Colors.transparent,
                                backgroundColor: Colors.transparent, // important for blur
                                builder: (_) =>  TrackWidget(),
                              );
                            },
                            child: Container(
                              height: 62,
                              padding: const EdgeInsets.symmetric(horizontal: 15),
                              decoration: BoxDecoration(
                                  color: Color(0xFFF1F1F1),
                                  borderRadius: BorderRadius.circular(120),
                                  // border:Border.all(width: 0.2,color: Colors.black.withOpacity(0.6))
                              ),
                              child: Row(
                                children: [
                                  // HugeIcon(icon: HugeIcons.strokeRoundedVision),
                                  Image.asset("assets/images/vision.png"),
                                  SizedBox(width: 8),
                                  Text("Track Subscriptions",
                                    style: GoogleFonts.manrope(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                            color:  Colors.black
                                    ),)
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          GestureDetector(
                            onTap: (){
                              Navigator.pop(context);
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                barrierColor: Colors.transparent,
                                backgroundColor: Colors.transparent, // important for blur
                                builder: (_) =>  CompareTool(tool:tool,tools:tools),
                              );
                            },
                            child: Container(
                              height: 54,
                              padding: const EdgeInsets.symmetric(horizontal: 15),
                              decoration: BoxDecoration(
                                  color: Color(0xFFF1F1F1),
                                  borderRadius: BorderRadius.circular(120),
                                  // border:Border.all(width: 0.2,color: Colors.black.withOpacity(0.6))
                              ),
                              child: Row(
                                children: [
                                  HugeIcon(icon: HugeIcons.strokeRoundedArrowDataTransferHorizontal,strokeWidth: 2.5,),
                                  SizedBox(width: 8),
                                  Text("Compare with other tools",
                                    style: GoogleFonts.manrope(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color:  Colors.black
                                    ),)
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Container(
                            height: 54,
                            padding: const EdgeInsets.symmetric(horizontal: 15),
                            decoration: BoxDecoration(
                                color: Color(0xFFF1F1F1),
                                borderRadius: BorderRadius.circular(120),
                                // border:Border.all(width: 0.2,color: Colors.black.withOpacity(0.6))
                            ),
                            child: Row(
                              children: [
                                HugeIcon(icon: HugeIcons.strokeRoundedShare03),
                                SizedBox(width: 8),
                                Text("Share",
                                  style: GoogleFonts.manrope(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color:  Colors.black
                                  ),)
                              ],
                            ),
                          ),
                          Divider(height:50,color: Colors.black.withOpacity(0.2),thickness: 0.5,),

                          // Save Tool button
                          SizedBox(
                            width: double.infinity,
                            child: FlowvaButton.blueButton(
                              name: "Remove from Library",
                              apply: () {

                              },
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
