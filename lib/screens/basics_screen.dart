import 'dart:ui';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:poly_flutter/screens/detail_screen.dart';

class BasicsScreen extends StatefulWidget {
  const BasicsScreen({super.key});

  @override
  State<BasicsScreen> createState() => _BasicsScreenState();
}

class _BasicsScreenState extends State<BasicsScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // Modern Deep Slate
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildCreativeHeader(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 30, 24, 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _fadeSlideIn(
                    delay: 0,
                    child: const _Header(
                      title: "Evolution of UI",
                      subtitle: "Proving Flutter's superiority over RN Expo",
                    ),
                  ),
                  const SizedBox(height: 40),
                  
                  // Section 1: Custom Paint (Low-level rendering)
                  _fadeSlideIn(
                    delay: 0.1,
                    child: const _CategoryTitle(title: "Direct Graphics Engine", icon: Icons.brush_rounded),
                  ),
                  _buildInteractiveCard(
                    context,
                    id: "canvas",
                    title: "The Skia/Impeller Canvas",
                    subtitle: "Zero-bridge 60Hz Custom Drawing",
                    example: Container(
                      height: 140,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.black26,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: AnimatedBuilder(
                        animation: _controller,
                        builder: (context, child) {
                          return CustomPaint(
                            painter: _CreativePainter(animationValue: _controller.value),
                            child: const Center(
                              child: Text(
                                "NATIVE CANVAS",
                                style: TextStyle(
                                  color: Colors.white54,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 3,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    code: '''
// In React Native Expo, custom painting requires
// a bridge to Native or a heavy JS library.
// Flutter's CustomPainter talks directly to Skia/Impeller.

class MyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = orbitGradient.createShader(rect)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    
    // Draw complex math-based shapes effortlessly
    for (int i=0; i<10; i++) {
        canvas.drawCircle(center, radius + i*10, paint);
    }
  }
}''',
                  ),

                  const SizedBox(height: 30),

                  // Section 2: Hero Animations (Shared Elements)
                  _fadeSlideIn(
                    delay: 0.2,
                    child: const _CategoryTitle(title: "Shared Element Transitions", icon: Icons.auto_awesome_motion),
                  ),
                  _buildInteractiveCard(
                    context,
                    id: "hero",
                    title: "Seamless Hero",
                    subtitle: "Zero-config cross-screen transitions",
                    example: Center(
                      child: Hero(
                        tag: "hero_demo_box",
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Colors.cyanAccent, Colors.blueAccent],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.cyanAccent.withOpacity(0.3),
                                blurRadius: 20,
                                spreadRadius: -5,
                              )
                            ],
                          ),
                          child: const Icon(Icons.rocket_launch, color: Colors.white, size: 40),
                        ),
                      ),
                    ),
                    code: '''
// React Native needs complex "Shared Element" 
// libraries to achieve flickering-free transitions.
// In Flutter, it's a first-class citizen.

Hero(
  tag: "my_unique_tag",
  child: MyWidget(), // Transitioned automatically
)''',
                  ),

                  const SizedBox(height: 30),

                  // Section 3: Slivers & Stretching
                  _fadeSlideIn(
                    delay: 0.3,
                    child: const _CategoryTitle(title: "Adaptive Slivers", icon: Icons.view_sidebar_rounded),
                  ),
                  _buildInteractiveCard(
                    context,
                    id: "slivers",
                    title: "Elastic Headers",
                    subtitle: "Physics-based stretch effects",
                    example: Container(
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white.withOpacity(0.1)),
                      ),
                      child: const Center(
                        child: Text(
                          "PULL TO STRETCH HEADER",
                          style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    code: '''
// This whole screen uses a CustomScrollView with
// SliverAppBar(stretch: true).
// This is notoriously difficult to synchronize
// in RN for complex layouts with 60fps performance.

CustomScrollView(
  physics: BouncingScrollPhysics(),
  slivers: [
    SliverAppBar(
      stretch: true,
      onStretchTrigger: () async { ... },
    ),
  ],
)''',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCreativeHeader(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 320.0,
      stretch: true,
      pinned: true,
      backgroundColor: const Color(0xFF0F172A),
      elevation: 0,
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [
          StretchMode.zoomBackground,
          StretchMode.blurBackground,
          StretchMode.fadeTitle,
        ],
        centerTitle: true,
        title: Text(
          "FLUTTER PRO",
          style: TextStyle(
            color: Colors.white.withOpacity(0.9),
            fontWeight: FontWeight.w900,
            letterSpacing: 4,
            fontSize: 16,
          ),
        ),
        background: Stack(
          fit: StackFit.expand,
          children: [
            // Background Base
            Container(color: const Color(0xFF0F172A)),
            
            // Animated Particles / Shapes (Custom Paint Background)
            CustomPaint(painter: _HeaderPainter(animation: _controller)),

            // Glassmorphism Overlay
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              height: 120,
              child: ClipRRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          const Color(0xFF0F172A).withOpacity(0.8),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            
            // Central Logo with Hero
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 30),
                  Hero(
                    tag: "main_logo",
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blueAccent.withOpacity(0.3),
                            blurRadius: 40,
                            spreadRadius: 10,
                          )
                        ],
                        border: Border.all(color: Colors.blueAccent.withOpacity(0.5), width: 1.5),
                      ),
                      child: const Icon(Icons.flutter_dash_outlined, size: 70, color: Colors.blueAccent),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _fadeSlideIn({required double delay, required Widget child}) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 800),
      curve: Interval(delay, 1.0, curve: Curves.easeOutCubic),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 40 * (1 - value)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }

  Widget _buildInteractiveCard(BuildContext context, {
    required String id,
    required String title,
    required String subtitle,
    required Widget example,
    required String code,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 700),
            reverseTransitionDuration: const Duration(milliseconds: 500),
            pageBuilder: (context, animation, secondaryAnimation) {
              return FadeTransition(
                opacity: animation,
                child: DetailScreen(id: id, title: title, example: example, code: code),
              );
            },
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(top: 20),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 30,
              offset: const Offset(0, 15),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          subtitle,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white.withOpacity(0.4),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 48,
                    width: 48,
                    decoration: BoxDecoration(
                      color: Colors.blueAccent.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.chevron_right_rounded, color: Colors.blueAccent),
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(24),
              ),
              child: IgnorePointer(
                child: id == "hero" 
                  ? example 
                  : Hero(
                      tag: "example_$id",
                      child: example,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final String title;
  final String subtitle;

  const _Header({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: -1,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: 16,
            color: Colors.white.withOpacity(0.5),
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

class _CategoryTitle extends StatelessWidget {
  final String title;
  final IconData icon;

  const _CategoryTitle({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.blueAccent),
        const SizedBox(width: 8),
        Text(
          title.toUpperCase(),
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
            color: Colors.blueAccent,
          ),
        ),
      ],
    );
  }
}

// Custom Painters for the "RN Expo" proof

class _CreativePainter extends CustomPainter {
  final double animationValue;
  _CreativePainter({required this.animationValue});

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    for (var i = 0; i < 12; i++) {
      final hue = (i * 30.0 + (animationValue * 360)) % 360;
      paint.color = HSVColor.fromAHSV(1.0, hue, 0.8, 1.0).toColor().withOpacity(0.3);
      
      final radius = 10.0 + (i * 12);
      final rotation = animationValue * math.pi * 2 + (i * 0.2);
      
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(rotation);
      canvas.drawRect(
        Rect.fromCenter(center: Offset.zero, width: radius, height: radius),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class _HeaderPainter extends CustomPainter {
  final Animation<double> animation;
  _HeaderPainter({required this.animation}) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.blueAccent.withOpacity(0.05);
    final random = math.Random(42);
    
    for (int i = 0; i < 20; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final radius = random.nextDouble() * 100 + 50;
      final speed = random.nextDouble() * 2 + 1;
      
      final offset = math.sin(animation.value * math.pi * 2 * speed) * 20;
      canvas.drawCircle(Offset(x, y + offset), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
