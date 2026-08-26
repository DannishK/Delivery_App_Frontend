
import 'package:delivery_app_frontend/auth/login.dart';
import 'package:delivery_app_frontend/auth/register.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const SwiftDropApp());
}

class SwiftDropApp extends StatelessWidget {
  const SwiftDropApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SwiftDrop',
      theme: ThemeData(
        brightness: Brightness.dark,
        fontFamily: 'Arial',
        scaffoldBackgroundColor: const Color(0xFF071017),
        useMaterial3: true,
      ),
      // home: const LandingPage(),
    );
  }
}

class Landingpage extends StatefulWidget {
  const Landingpage({super.key});

  @override
  State<Landingpage> createState() => _LandingpageState();
}

class _LandingpageState extends State<Landingpage> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF070D18), Color(0xFF09131A), Color(0xFF0A1D16)],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Small decorative dots
              const Positioned(top: 14, right: 48, child: _GlowDot()),

              const Positioned(top: 125, left: 82, child: _TinyDot()),

              const Positioned(top: 185, right: 75, child: _TinyDot()),

              // Main content
              SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 38),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight:
                          size.height - MediaQuery.of(context).padding.top,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 30),

                        // Logo
                        const SwiftDropLogo(),

                        const SizedBox(height: 32),

                        // Delivery visualization
                        const DeliveryVisualization(),

                        const SizedBox(height: 25),

                        // Headline
                        RichText(
                          text: const TextSpan(
                            style: TextStyle(
                              fontSize: 36,
                              height: 1.08,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -1.2,
                              color: Color(0xFFF4F7FA),
                            ),
                            children: [
                              TextSpan(text: 'Delivered in\n'),
                              TextSpan(
                                text: 'minutes,',
                                style: TextStyle(color: Color(0xFFB8FF00)),
                              ),
                              TextSpan(text: '\nnot hours.'),
                            ],
                          ),
                        ),

                        const SizedBox(height: 14),

                        const Text(
                          'Your favourite stores, restaurants and essentials —\nat your door faster than you’d expect.',
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.65,
                            color: Color(0xFF738292),
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 28),

                        // Get Started
                        SizedBox(
                          width: double.infinity,
                          height: 57,
                           child: ElevatedButton(
                           onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const RegisterPage()),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFB8FF00),
                              foregroundColor: Colors.black,
                              elevation: 12,
                              shadowColor: const Color(0xFFB8FF00),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(17),
                              ),
                            ),
                            child: const Text(
                              'Get Started',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        // Login
                        SizedBox(
                          width: double.infinity,
                          height: 57,
                         child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const LoginPage()),
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: const BorderSide(color: Color(0xFF27352F)),
                              backgroundColor: const Color(0xFF111B19),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(17),
                              ),
                            ),
                            child: const Text(
                              'I already have an account',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 13),

                        Center(
                          child: Text(
                            'By continuing, you agree to our Terms & Privacy Policy',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.white.withOpacity(0.28),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// LOGO
// -----------------------------------------------------------------------------

class SwiftDropLogo extends StatelessWidget {
  const SwiftDropLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 37,
          height: 37,
          decoration: BoxDecoration(
            color: const Color(0xFFB8FF00),
            borderRadius: BorderRadius.circular(11),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFB8FF00).withOpacity(0.35),
                blurRadius: 18,
                spreadRadius: 2,
              ),
            ],
          ),
          child: const Center(
            child: Icon(Icons.near_me, color: Color(0xFF071017), size: 22),
          ),
        ),

        const SizedBox(width: 10),

        RichText(
          text: const TextSpan(
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.8,
            ),
            children: [
              TextSpan(
                text: 'swift',
                style: TextStyle(color: Color(0xFFEAF0F4)),
              ),
              TextSpan(
                text: 'drop',
                style: TextStyle(color: Color(0xFFB8FF00)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// -----------------------------------------------------------------------------
// DELIVERY VISUALIZATION
// -----------------------------------------------------------------------------

class DeliveryVisualization extends StatelessWidget {
  const DeliveryVisualization({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 295,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Radar circles
          CustomPaint(size: const Size(280, 280), painter: RadarPainter()),

          // Top time badge
          Positioned(
            top: 5,
            right: 8,
            child: _InfoBadge(
              icon: Icons.bolt,
              text: '12 min',
              iconColor: const Color(0xFFB8FF00),
            ),
          ),

          // Rating badge
          Positioned(
            top: 116,
            right: 0,
            child: _InfoBadge(
              icon: Icons.star,
              text: '4.9',
              iconColor: const Color(0xFF8A9AA7),
              muted: true,
            ),
          ),

          // Live tracking badge
          Positioned(
            bottom: 12,
            left: 0,
            child: _InfoBadge(
              icon: Icons.location_on,
              text: 'Live track',
              iconColor: const Color(0xFFFF4C25),
              borderColor: const Color(0xFFFF4C25),
            ),
          ),

          // Bicycle
          const Center(child: BicyclePlaceholder()),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// RADAR / CIRCLE PAINTER
// -----------------------------------------------------------------------------

class RadarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final maxRadius = math.min(size.width, size.height) / 2;

    final solidPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = const Color(0xFFB8FF00).withOpacity(0.22);

    final dashedPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = const Color(0xFFB8FF00).withOpacity(0.20);

    // Outer circle
    canvas.drawCircle(center, maxRadius * 0.90, solidPaint);

    // Middle circle
    _drawDashedCircle(canvas, center, maxRadius * 0.72, dashedPaint);

    // Inner circle
    canvas.drawCircle(center, maxRadius * 0.52, solidPaint);

    // Small center glow
    final glowPaint = Paint()
      ..color = const Color(0xFFB8FF00).withOpacity(0.04);

    canvas.drawCircle(center, maxRadius * 0.48, glowPaint);
  }

  void _drawDashedCircle(
    Canvas canvas,
    Offset center,
    double radius,
    Paint paint,
  ) {
    const dashCount = 60;

    for (int i = 0; i < dashCount; i++) {
      if (i % 2 == 0) {
        final startAngle = (i / dashCount) * math.pi * 2;

        final endAngle = ((i + 1) / dashCount) * math.pi * 2;

        canvas.drawArc(
          Rect.fromCircle(center: center, radius: radius),
          startAngle,
          endAngle - startAngle,
          false,
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

// -----------------------------------------------------------------------------
// BICYCLE PLACEHOLDER
// -----------------------------------------------------------------------------

class BicyclePlaceholder extends StatelessWidget {
  const BicyclePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 105,
      height: 105,
      child: CustomPaint(painter: BicyclePainter()),
    );
  }
}

class BicyclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final neon = const Color(0xFFB8FF00);

    final paint = Paint()
      ..color = neon
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;

    final centerY = size.height * 0.67;

    // Wheels
    canvas.drawCircle(Offset(size.width * 0.24, centerY), 13, paint);

    canvas.drawCircle(Offset(size.width * 0.76, centerY), 13, paint);

    final leftWheel = Offset(size.width * 0.24, centerY);

    final rightWheel = Offset(size.width * 0.76, centerY);

    final top = Offset(size.width * 0.48, size.height * 0.34);

    final middle = Offset(size.width * 0.52, centerY);

    // Bike frame
    canvas.drawLine(leftWheel, top, paint);
    canvas.drawLine(top, rightWheel, paint);
    canvas.drawLine(leftWheel, middle, paint);
    canvas.drawLine(middle, top, paint);
    canvas.drawLine(middle, rightWheel, paint);

    // Handlebar
    canvas.drawLine(top, Offset(size.width * 0.62, size.height * 0.27), paint);

    // Seat
    canvas.drawLine(
      Offset(size.width * 0.43, size.height * 0.35),
      Offset(size.width * 0.55, size.height * 0.35),
      paint,
    );

    // Delivery box
    final boxPaint = Paint()
      ..color = const Color(0xFFFF4C25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.47, size.height * 0.14, 17, 11),
        const Radius.circular(2),
      ),
      boxPaint,
    );

    // Box line
    canvas.drawLine(
      Offset(size.width * 0.49, size.height * 0.19),
      Offset(size.width * 0.61, size.height * 0.19),
      boxPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

// -----------------------------------------------------------------------------
// INFO BADGE
// -----------------------------------------------------------------------------

class _InfoBadge extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color iconColor;
  final Color? borderColor;
  final bool muted;

  const _InfoBadge({
    required this.icon,
    required this.text,
    required this.iconColor,
    this.borderColor,
    this.muted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF17231F).withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color:
              borderColor ??
              (muted
                  ? const Color(0xFF64717B).withOpacity(0.55)
                  : const Color(0xFFB8FF00).withOpacity(0.45)),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: iconColor),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontSize: 10,
              color: muted ? const Color(0xFFABB7C0) : Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// DECORATIVE DOTS
// -----------------------------------------------------------------------------

class _GlowDot extends StatelessWidget {
  const _GlowDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFFB8FF00),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFB8FF00).withOpacity(0.5),
            blurRadius: 12,
            spreadRadius: 2,
          ),
        ],
      ),
    );
  }
}

class _TinyDot extends StatelessWidget {
  const _TinyDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 3,
      height: 3,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFF71816C).withOpacity(0.3),
      ),
    );
  }
}
