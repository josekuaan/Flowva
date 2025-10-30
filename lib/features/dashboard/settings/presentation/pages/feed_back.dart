import 'package:flowva/features/common/flowva_button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FeedbackPage extends StatefulWidget {
  const FeedbackPage({super.key});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  String? selectedValue;
  bool _isPressed = false;
  final List<String> feedbackOptions = [
    "Bug Report",
    "Feature Request",
    "Appreciation",
    "Other",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: ()=>Navigator.pop(context),
        ),
        title:  Text(
          "Share your feedback",
          style: GoogleFonts.manrope(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ) ,
        ),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: ListView(
          children: [
            const SizedBox(height: 10),

            // Emoji / icon at top
            Align(
              alignment: Alignment.topLeft,
              child: Image.asset(
                'assets/images/reply.png', // replace with your asset
                width: 70,
                height: 70,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 25),

            // Main title
             Text(
              "Your feedback is important!",
              style: GoogleFonts.manrope(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Color(0xFF191919),
              ) ,

            ),
            const SizedBox(height: 8),

            // Description text
             Text(
              "Thanks for send us your ideas issues or appreciations. "
                  "We might not respond individually, be we will pass it on "
                  "to the teams who are working to help make Flowva better for everyone",

              style: GoogleFonts.manrope(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xFF4A4A4A),
              ) ,


            ),

            const SizedBox(height: 30),

            // Dropdown title #
             Text(
              "Whats your feedback about?",
              style: GoogleFonts.manrope(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xFF767676),
              ) ,

            ),
            const SizedBox(height: 10),

            // Dropdown
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  hint: const Text("Please Select"),
                  value: selectedValue,
                  isExpanded: true,
                  items: feedbackOptions
                      .map((option) => DropdownMenuItem<String>(
                    value: option,
                    child: Text(option),
                  ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedValue = value;
                    });
                  },
                ),
              ),
            ),

            const SizedBox(height: 40),
            const Divider(thickness: 0.8, color: Color(0xFFE6E6E6)),
            const SizedBox(height: 20),

            // Need to get in touch?
             Text(
              "Need to get in touch?",
              style: GoogleFonts.manrope(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFF191919),
              ) ,

            ),
            const SizedBox(height: 8),
             Text(
              "We’ll start with some questions and get you to the right place.",
              style: GoogleFonts.manrope(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xFF4A4A4A),
              ) ,
            ),
            const SizedBox(height: 16),
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black.withOpacity(0.08)),
                  borderRadius: BorderRadius.circular(50),

                ),
                child: LimitedBox(
                  maxWidth: 200,
                  child: GestureDetector(
                    onTapDown: (_) => setState(() => _isPressed = true),
                    onTapUp: (_) {
                      setState(() => _isPressed = false);

                    },
                    onTapCancel: () => setState(() => _isPressed = false),
                    child: AnimatedScale(
                      scale: _isPressed ? 0.96 : 1.0,
                      duration: const Duration(milliseconds: 100),
                      curve: Curves.easeOut,
                      child: PhysicalModel(
                        color: Colors.transparent,
                        elevation: _isPressed ? 1 : 8,
                        // shadowColor: Colors.purple.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(50),
                        child: Container(

                          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 40),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Color(0xffffffff),
                                Color(0xfff9f6ff),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(50),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.purple.withOpacity(0.08),
                                blurRadius: 10,
                                offset: const Offset(3, 2),
                              ),
                            ],
                          ),
                          child: Text(
                            "Contact us",
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
            // Contact us button


            const SizedBox(height: 60),

            // Disabled submit button
            Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black.withOpacity(0.08)),
                borderRadius: BorderRadius.circular(50),

              ),
              child: PhysicalModel(
                color: Colors.transparent,
                elevation: _isPressed ? 1 : 8,
                // shadowColor: Colors.purple.withOpacity(0.25),
                borderRadius: BorderRadius.circular(50),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFE9E9E9),
                        Color(0xFFDCDCDC),
                      ],
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 40),

                  child:  Center(
                    child: Text(
                      "Submit",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
