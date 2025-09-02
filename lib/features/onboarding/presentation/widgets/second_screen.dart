import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          subscriptionCard(
            name: "Framer",
            price: "\$12",
            billedIn: "Billed in 4 days",
            logo: Image.asset('assets/framer.png', height: 30),
            actions: [
              actionButton(
                "View",
                textColor: Colors.purple,
                bgColor: Color(0x0D9013FE),
                onTap: () {},
              ),
              actionButton("Remind", bgColor: Color(0x0A111111), onTap: () {}),
              actionButton(
                "Cancel",
                textColor: Colors.red[400],
                bgColor: Colors.red.shade50,
                onTap: () {},
              ),
            ],
          ),
          subscriptionCard(
            name: "Figma",
            price: "\$12",
            billedIn: "Billed in 9 days",
            logo: Image.asset('assets/figma.png', height: 30),
          ),
          subscriptionCard(
            name: "Notion",
            price: "\$12",
            billedIn: "Billed in 16 days",
            logo: Image.asset('assets/notion.png', height: 30),
          ),
          subscriptionCard(
            name: "ChatGPT",
            price: "\$12",
            billedIn: "Billed in 24 days",
            logo: Image.asset('assets/gpt.png', height: 30),
            faded: true,
          ),
          const Spacer(),
          Center(
            child: Text(
              "Keep track of every\nsubscription",
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              "Stay on top of what you pay for.",
              style: GoogleFonts.inter(fontSize: 14, color: Colors.black54),
            ),
          ),
        ],
      ),
    );
  }

  Widget subscriptionCard({
    required Widget logo,
    required String name,
    required String price,
    required String billedIn,
    List<Widget>? actions,
    bool faded = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
      decoration: BoxDecoration(
        color: faded
            ? Colors.white.withOpacity(0.2)
            : const Color(0xFFFDF8F9).withOpacity(0.8),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          if (!faded)
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              logo,
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  name,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: faded ? Colors.black54 : Colors.black,
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    price,
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: faded ? Colors.black54 : Colors.black,
                    ),
                  ),
                  Text(
                    billedIn,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: faded ? Colors.black45 : Colors.black54,
                    ),
                  ),
                ],
              ),
            ],
          ),
          if (actions != null) ...[
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: actions,
            ),
          ],
        ],
      ),
    );
  }

  Widget actionButton(
    String text, {
    Color? textColor,
    Color? bgColor,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: bgColor ?? Colors.grey.shade200,
            borderRadius: BorderRadius.circular(20),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w500,
              color: textColor ?? Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
