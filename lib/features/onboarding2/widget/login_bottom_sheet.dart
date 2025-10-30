import 'dart:ui';

import 'package:flowva/features/common/app_enum.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flowva/features/common/flowva_button.dart';
import 'package:flowva/features/onbaording/data/bloc/auth_cubit.dart';
import 'package:flowva/features/onboarding2/onbaord_second_stage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginBottomSheet extends StatefulWidget {
  LoginBottomSheet({
    super.key,
    required this.apply,
    required this.formkey,
    required this.email,
    required this.pass,
    required this.isSending,
  });

  Function? apply;
  GlobalKey<FormState> formkey;
  TextEditingController email;
  TextEditingController pass;
  ValueNotifier<bool> isSending = ValueNotifier(false);

  @override
  State<LoginBottomSheet> createState() => _LoginBottomSheetState();
}

class _LoginBottomSheetState extends State<LoginBottomSheet> {
  @override
  Widget build(BuildContext context) {

    return Stack(
      children: [
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            color: Colors.black.withOpacity(0.5), // Optional dark overlay
          ),
        ),
        DraggableScrollableSheet(
          initialChildSize: 0.66,
          minChildSize: 0.3,
          maxChildSize: 0.9,
          builder: (ctx, scrollController) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Form(
                key: widget.formkey,
                child: Container(
                  width: double.infinity,
                  // padding: const EdgeInsets.all(16),
                  child: ListView(
                    // mainAxisSize: MainAxisSize.min,
                    // crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Drag handle
                      Center(
                        child: Container(
                          width: 80,
                          height: 5,
                          margin: const EdgeInsets.only(bottom: 20),
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),

                      // Title & Subtitle
                      Text(
                        "Continue",
                        style: GoogleFonts.manrope(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Let’s get you started.",
                        style: GoogleFonts.manrope(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Email field
                      TextFormField(
                        controller: widget.email,
                        decoration: InputDecoration(
                          hintText: "Email address",
                          hintStyle: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: Colors.black54,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),

                            borderSide: BorderSide(
                              width: 0.5,
                              color: Colors.grey.shade500,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),

                            borderSide: BorderSide(
                              width: 0.5,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ),
                        validator: RequiredValidator(
                          errorText: "Email is required",
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Password field
                      TextFormField(
                        controller: widget.pass,
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: "Password",
                          hintStyle: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: Colors.black54,
                          ),
                          suffixIcon: Image.asset(
                            "assets/images/open_eye.png",
                            height: 35,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              width: 0.5,
                              color: Colors.grey.shade500,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),

                            borderSide: BorderSide(
                              width: 0.5,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ),
                        validator: RequiredValidator(
                          errorText: "Password is required",
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Continue button with gradient
                      SizedBox(
                        width: double.infinity,
                        child: ValueListenableBuilder(
                          valueListenable: widget.isSending,

                          builder: (context, val, _) {
                            print(val);
                            return FlowvaButton.blueButton(
                              buttonState: val
                                  ? AppButtonState.loading
                                  : AppButtonState.idle,
                              name: "Continue",
                              apply: widget.apply,
                            );
                          },
                        ),
                      ),

                      SizedBox(height: 10),
                      Row(
                        children: [
                          const Expanded(
                            child: Divider(
                              height: 4,
                              color: Colors.transparent,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Text(
                              "OR",
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: Colors.black54,
                              ),
                            ),
                          ),
                          const Expanded(
                            child: Divider(
                              height: 4,
                              color: Colors.transparent,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Social Buttons
                      Column(
                        children: [
                          SizedBox(
                            width: double.infinity,

                            child: Image.asset(
                              "assets/images/google_button.png",
                              fit: BoxFit.fill,
                            ),
                          ),
                          const SizedBox(height: 5),
                          SizedBox(
                            width: double.infinity,

                            child: Image.asset(
                              "assets/images/apple_b.png",
                              fit: BoxFit.fill,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _socialButton(String text, String logo) {
    return Container(
      height: 55,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          // mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            if (logo == "G")
              SvgPicture.asset("assets/images/google.svg")
            else
              const Icon(Icons.apple, size: 22),
            const SizedBox(width: 70),
            Text(
              text,
              style: GoogleFonts.dmSans(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
