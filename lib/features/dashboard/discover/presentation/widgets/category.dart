import 'dart:ui';

import 'package:flowva/features/onboarding2/data/data.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';

class CategoryWidget extends StatefulWidget {
  CategoryWidget( {super.key, required this.tecky,required  this.apply});
  List<Map<String,dynamic>>  tecky=[];
  Function(Map<String,dynamic>) apply;
  @override
  State<CategoryWidget> createState() => _CategoryWidgetState();
}

class _CategoryWidgetState extends State<CategoryWidget> {
  List<Map<String, dynamic>> sortedTeck = [];
  List<Map<String, dynamic>> tecky = [];
  String? selectedOption;

  @override
  void initState() {
    sortedTeck = widget.tecky;
    tecky = widget.tecky;
    super.initState();
  }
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
          initialChildSize: 0.62,
          minChildSize: 0.3,
          maxChildSize: 0.9,
          builder: (ctx, scrollController) {
            return ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white, // translucent
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                ),
                child:    Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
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
                        Text(
                          'Categories',
                          style: GoogleFonts.manrope(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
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
                    SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Color(0xFFF1F1F1),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(width: 0.2, color:  Colors.black.withOpacity(0.6)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          icon: Image.asset(
                            "assets/images/search.png",
                            color: Colors.black54,
                          ),
                          hintText: "Search",
                          hintStyle: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                          ),
                          border: InputBorder.none,
                        ),
                        onChanged: (String val) => sortTeck(val),
                      ),
                    ),
                    const SizedBox(height: 30),
                    Flexible(
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: tecky.length,
                        padding: EdgeInsets.only(bottom: 20),
                        itemBuilder: (context, index) {
                          final e = tecky[index];
                          return GestureDetector(
                            onTap: ()=>widget.apply(e),
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 15),
                              padding: const EdgeInsets.symmetric(
                                vertical: 14,
                                horizontal: 16,
                              ),
                              decoration: BoxDecoration(
                                color: Color(0xFFF1F1F1),
                                borderRadius: BorderRadius.circular(35),
                                border: selectedOption == e["label"]
                                    ? Border.all(width: 0.5, color: Colors.purple)
                                    : null,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 6,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  e["icon"]!,
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      e["label"]!,
                                      style: GoogleFonts.dmSans(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),

                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    // Fixed header (title + subtitle + search)
                  ],
                )
              ),
            );
          },
        ),
      ],
    );
  }
  sortTeck(String val) {
    List<Map<String, dynamic>> sorted = [];

    if (val.isEmpty) {
      sorted = sortedTeck;
    } else {
      sorted = tecky
          .where((e) => e['label'].toLowerCase().contains(val.toLowerCase()))
          .toList();
    }
    print(sorted);
    setState(() {
      tecky = sorted;
    });
  }
}