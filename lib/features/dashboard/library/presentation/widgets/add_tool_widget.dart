import 'dart:ui';

import 'package:flowva/features/common/flowva_button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';

class AddToolSheet extends StatelessWidget {
  const AddToolSheet({super.key});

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
                // drag handle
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
                     Text(
                      "Add tools",
                      style: GoogleFonts.manrope(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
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
                 Divider(height:60,color: Colors.black.withOpacity(0.2),thickness: 0.5,),
          
                // Tool name input
                TextField(
                  decoration: InputDecoration(
                    hintText: "Tool name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.black.withOpacity(0.08)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.black.withOpacity(0.2)),
                    ),
          
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
                  ),
                ),
                const SizedBox(height: 12),
          
                // Description input
                TextField(
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: "Description",
          
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.black.withOpacity(0.2)),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  ),
                ),
                Divider(height:60,color: Colors.black.withOpacity(0.2),thickness: 0.5,),
          
                // Save Tool button
                SizedBox(
                  width: double.infinity,
                  child: FlowvaButton.blueButton(
                    name: "Save Tool",
                    apply: () {
          
                    },
                  ),
                ),
                const SizedBox(height: 16),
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
