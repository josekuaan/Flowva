import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';

class FollowUsCard extends StatelessWidget {
  const FollowUsCard({super.key});

  @override
  Widget build(BuildContext context) {
    const cardRadius = 20.0;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white70,
        borderRadius: BorderRadius.circular(cardRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            'Follow Us On Socials 🔥',

            style: GoogleFonts.baloo2(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.black,
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: 12),

          // Total progress row (label + percent)

          // Progress bar area with markers and icons
          SizedBox(
            height: 90,

            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // central progress line and ticks (custom paint)
                Positioned.fill(
                  top: 28,
                  bottom: 34,
                  child: Container(
                    width: double.infinity,
                    child: CustomPaint(
                      size: Size.infinite,
                      painter: _ProgressBarPainter(progress: 0.55),
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  bottom: 60,
                  child: Text(
                    'Total Progress 55%',
                    style: GoogleFonts.manrope(
                      fontSize: 8,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2B2B2B),
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
                // 25% marker
                Positioned(
                  left: MediaQuery.of(context).size.width * 0.17,
                  top: -13,
                  child: Column(
                    children: [
                      _SmallIconBadge(
                        icon: Image.asset("assets/images/pro.png", height: 12),
                      ),
                    ],
                  ),
                ),
                // 55% marker
                Positioned(
                  left: MediaQuery.of(context).size.width * 0.380,
                  top: -13,
                  child: Column(
                    children: [
                      _SmallIconBadge(
                        icon: Image.asset(
                          "assets/images/silver_badge.png",
                          height: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                // right (100%)
                Positioned(
                  right: 0,
                  top: 0,
                  child: _SmallIconBadge(
                    icon: Image.asset(
                      "assets/images/double_gift.png",
                      height: 12,
                    ),
                  ),
                ),

                // labels under the track: 0% 25% 55% 100%
                Positioned(
                  left: 1,
                  bottom: 25,
                  child: const Text(
                    '0%',
                    style: TextStyle(color: Colors.black54, fontSize: 12),
                  ),
                ),
                Positioned(
                  left: MediaQuery.of(context).size.width * 0.18,
                  bottom: 25,
                  child: const Text(
                    '25%',
                    style: TextStyle(color: Colors.black54, fontSize: 12),
                  ),
                ),
                Positioned(
                  left: MediaQuery.of(context).size.width * 0.40,
                  bottom: 25,
                  child: const Text(
                    '55%',
                    style: TextStyle(color: Colors.black54, fontSize: 12),
                  ),
                ),
                Positioned(
                  right: 0,
                  bottom: 25,
                  child: const Text(
                    '100%',
                    style: TextStyle(color: Colors.black54, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // Three tier cards row: Beginner / Explorer / Master
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: SizedBox(
                  child: _SmallTierCard(
                    title: 'Instagram',
                    statusText: Image.asset("assets/images/mark.png"),
                    showDots: true,
                    icon: Image.asset("assets/images/instagram.png"),
                  ),
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: SizedBox(
                  child: _SmallTierCard(
                    title: 'X(Twitter)',
                    locked: true,
                    showDots: true,
                    showProfileBubble: true,
                    icon:Image.asset("assets/images/x.png"),
                  ),
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: SizedBox(
                  child: _SmallTierCard(
                    title: 'LinkedIn',
                    locked: true,
                    showDots: true,
                    icon:ClipRRect(
                        borderRadius: BorderRadius.circular(50),
                        child: Image.asset("assets/images/linkedin.png")),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SmallIconBadge extends StatelessWidget {
  final Widget icon;

  const _SmallIconBadge({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 25,
      height: 25,
      padding: EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.black.withOpacity(0.08)),
      ),
      child: icon,
    );
  }
}

/* small tier card (Beginner / Explorer / Master) */
class _SmallTierCard extends StatelessWidget {
  final String title;
  final Widget? statusText;
  final bool locked;
  Widget icon;
  final bool showDots;
  final bool showProfileBubble;

  _SmallTierCard({
    this.title = '',
    this.statusText,
    required this.icon,
    this.locked = false,
    this.showDots = false,
    this.showProfileBubble = false,
  });

  @override
  Widget build(BuildContext context) {
    // container with rounded corners and subtle background
    return Column(
      children: [
        Container(
          height: 100,
          width: 100,
          decoration: BoxDecoration(
            color: statusText != null?Color(0xFFECD6FF): Color(0xFFF1F1F1),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 8,
                offset: const Offset(0, 6),
              ),
            ],
            // border: Border.all(color: Colors.white),
          ),
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 22),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              icon,
              Text(
                title,
                style: GoogleFonts.manrope(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 8),
              statusText != null
                  ? statusText!
                  : (locked
                        ? HugeIcon(icon: HugeIcons.strokeRoundedSquareLock02)
                        : const SizedBox.shrink()),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProgressBarPainter extends CustomPainter {
  final double progress; // 0..1
  _ProgressBarPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final trackHeight = 12.0;
    final centerY = size.height / 2;

    // track paint (light)
    final trackPaint = Paint()
      ..color = const Color(0xFFE9E7EF)
      ..style = PaintingStyle.fill
      ..strokeCap = StrokeCap.round;

    final trackRect = RRect.fromRectAndCorners(
      Rect.fromLTWH(0, centerY - trackHeight / 2, size.width - 5, trackHeight),
      topLeft: const Radius.circular(8),
      topRight: const Radius.circular(8),
      bottomLeft: const Radius.circular(8),
      bottomRight: const Radius.circular(8),
    );
    canvas.drawRRect(trackRect, trackPaint);

    // filled gradient portion
    final filledWidth = (size.width - 16) * progress;
    final filledRect = RRect.fromRectAndCorners(
      Rect.fromLTWH(0, centerY - trackHeight / 2, filledWidth, trackHeight),
      topLeft: const Radius.circular(8),
      bottomLeft: const Radius.circular(8),
      topRight: const Radius.circular(8),
      bottomRight: const Radius.circular(8),
    );

    final gradient = LinearGradient(
      colors: [const Color(0xFFB16EFF), const Color(0xFF6A00F4)],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    );

    final paint = Paint()
      ..shader = gradient.createShader(
        Rect.fromLTWH(8, centerY - trackHeight / 2, filledWidth, trackHeight),
      );
    canvas.drawRRect(filledRect, paint);

    // small vertical ticks for 25% and 55% (visual, subtle)
    final tickPaint = Paint()..color = const Color(0xFFDCD6E8);
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.25 - 1, centerY - 30, 2, 24),
      tickPaint,
    );
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.50 - 1, centerY - 30, 2, 24),
      tickPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
