import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class ShowWelcomeMessage extends StatelessWidget {
  const ShowWelcomeMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
          child: Container(color: Colors.black.withOpacity(0.2)),
        ),
        Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children:[

              Image.asset("assets/images/welcome_m.png"),
              Container(
                height: 36,
                width: 36,
                margin: EdgeInsets.only( top: 60),

                decoration: BoxDecoration(
                  // color: Color(0xFFF1F1F1),
                  borderRadius: BorderRadius.circular(120),
                  border: Border.all(width: 2, color: Colors.white),
                ),
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: HugeIcon(
                    icon: HugeIcons.strokeRoundedCancel01,
                    color: Colors.white,
                    strokeWidth: 2.5,
                  ),
                ),
              )
            ] ,
          ),
        ),
      ],
    );
  }
}