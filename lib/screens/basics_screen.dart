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
      duration: const Duration(seconds: 15),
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
      backgroundColor: const Color(0xFF0F172A),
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
                      subtitle: "The definitive Flutter guide for RN pros",
                    ),
                  ),
                  const SizedBox(height: 50),

                  // --- SECTION 1: TUTORIAL BASICS ---
                  _fadeSlideIn(delay: 0.1, child: const _CategoryHeader(title: "Tutorial Basics", icon: Icons.school_rounded)),
                  _buildInteractiveCard(
                    context,
                    delay: 0.15,
                    id: "basics_state",
                    title: "Stateful vs Stateless",
                    subtitle: "Lifecycle & Widget Tree basics",
                    example: _StatefulPreview(),
                    code: '''
// StatelessWidget: Think functional components.
// StatefulWidget: Think class components or useState.
// Flutter rebuilding is extremely efficient due
// to the three-tree architecture (Widget/Element/RenderObject).''',
                  ),

                  const SizedBox(height: 30),

                  // --- SECTION 2: ANIMATIONS ---
                  _fadeSlideIn(delay: 0.2, child: const _CategoryHeader(title: "Animation Engine", icon: Icons.auto_awesome_rounded)),
                  _buildInteractiveCard(
                    context,
                    delay: 0.25,
                    id: "anim_implicit",
                    title: "Implicit Animations",
                    subtitle: "The easiest way to animate",
                    example: _ImplicitAnimationDemo(),
                    code: '''
// No need for complex LayoutAnimation configs.
// Just wrap in AnimatedContainer and change values.
AnimatedContainer(
  duration: Duration(milliseconds: 500),
  color: _active ? Colors.blue : Colors.grey,
  curve: Curves.fastOutSlowIn,
)''',
                  ),

                  _buildInteractiveCard(
                    context,
                    delay: 0.3,
                    id: "hero",
                    title: "Hero Transitions",
                    subtitle: "Shared element magic",
                    example: Center(
                      child: Hero(
                        tag: "hero_demo_box",
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(colors: [Colors.cyanAccent, Colors.blueAccent]),
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [BoxShadow(color: Colors.cyanAccent.withOpacity(0.3), blurRadius: 20)],
                          ),
                          child: const Icon(Icons.rocket_launch, color: Colors.white, size: 40),
                        ),
                      ),
                    ),
                    code: '''
// Flutter's Hero system calculates the path
// on the fly, ensuring a flicker-free flight
// cross-screen without external JS packages.''',
                  ),

                  const SizedBox(height: 30),

                  // --- SECTION 3: CANVAS 3D ---
                  _fadeSlideIn(delay: 0.35, child: const _CategoryHeader(title: "Skia 3D Canvas", icon: Icons.view_in_ar_rounded)),
                  _buildInteractiveCard(
                    context,
                    delay: 0.4,
                    id: "canvas_3d",
                    title: "3D Rendering Pipeline",
                    subtitle: "Direct Skia/Impeller GPU access",
                    example: SizedBox(
                      height: 160,
                      width: double.infinity,
                      child: AnimatedBuilder(
                        animation: _controller,
                        builder: (context, child) {
                          return CustomPaint(
                            painter: _Cube3DPainter(animationValue: _controller.value),
                          );
                        },
                      ),
                    ),
                    code: '''
// This 3D projection runs natively at high refresh rates.
// No extra libraries. Just Dart and the Canvas.
// Essential for high-performance custom UIs.''',
                  ),

                  const SizedBox(height: 30),

                  // --- SECTION 4: BEST PRACTICES ---
                  _fadeSlideIn(delay: 0.45, child: const _CategoryHeader(title: "Best Practice Doc", icon: Icons.verified_user_rounded)),
                  _buildInteractiveCard(
                    context,
                    delay: 0.5,
                    id: "doc_perf",
                    title: "Optimization Patterns",
                    subtitle: "Const, Keys, and RepaintBoundaries",
                    example: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.03),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Column(
                        children: [
                          Icon(Icons.bolt, color: Colors.amberAccent),
                          SizedBox(height: 10),
                          Text(
                            "Const everywhere! It's Flutter's secret weapon for O(1) rebuild checks.",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white70, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                    code: '''
// Using 'const' is like automatic memoization.
// It ensures widgets are cached at the instance level.''',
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
      expandedHeight: 350.0,
      stretch: true,
      pinned: true,
      elevation: 0,
      backgroundColor: const Color(0xFF0F172A),
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [
          StretchMode.zoomBackground,
          StretchMode.blurBackground,
          StretchMode.fadeTitle,
        ],
        centerTitle: true,
        title: ClipRRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                "FLUTTER MASTERY",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ),
        background: Stack(
          fit: StackFit.expand,
          children: [
            Container(color: const Color(0xFF0F172A)),
            // Animated Gradient Orbs with BLUR
            Positioned(
              top: -50,
              right: -50,
              child: _BlurredOrb(size: 250, color: Colors.blueAccent.withOpacity(0.15), animation: _controller),
            ),
            Positioned(
              bottom: 50,
              left: -80,
              child: _BlurredOrb(size: 300, color: Colors.purpleAccent.withOpacity(0.12), animation: _controller, reverse: true),
            ),
            // Custom Paint Layer
            CustomPaint(painter: _MeshPainter(animation: _controller)),
            // Bottom Glass Gradient
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, const Color(0xFF0F172A).withOpacity(0.8), const Color(0xFF0F172A)],
                  ),
                ),
              ),
            ),
            Center(
              child: Hero(
                tag: "main_logo",
                child: Container(
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.blueAccent.withOpacity(0.3), width: 1.5),
                    boxShadow: [BoxShadow(color: Colors.blueAccent.withOpacity(0.1), blurRadius: 40, spreadRadius: 10)],
                  ),
                  child: const Icon(Icons.flutter_dash, size: 90, color: Colors.blueAccent),
                ),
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
      duration: const Duration(milliseconds: 1000),
      curve: Curves.easeOutQuart,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 50 * (1 - value)),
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
    required double delay,
  }) {
    return _fadeSlideIn(
      delay: delay,
      child: GestureDetector(
        onTap: () {
          Navigator.of(context).push(
            PageRouteBuilder(
              transitionDuration: const Duration(milliseconds: 700),
              pageBuilder: (context, animation, secondaryAnimation) {
                return DetailScreen(id: id, title: title, example: example, code: code);
              },
            ),
          );
        },
        child: Container(
          margin: const EdgeInsets.only(top: 24),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(32),
            border: Border.all(color: Colors.white.withOpacity(0.05)),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(24),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                          Text(subtitle, style: TextStyle(fontSize: 14, color: Colors.white.withOpacity(0.4))),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded, color: Colors.blueAccent),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: IgnorePointer(
                  child: id == "hero" ? example : Hero(tag: "example_$id", child: example),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Components

class _BlurredOrb extends StatelessWidget {
  final double size;
  final Color color;
  final Animation<double> animation;
  final bool reverse;
  const _BlurredOrb({required this.size, required this.color, required this.animation, this.reverse = false});
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final val = reverse ? 1.0 - animation.value : animation.value;
        return Transform.translate(
          offset: Offset(math.sin(val * math.pi * 2) * 20, math.cos(val * math.pi * 2) * 20),
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(shape: BoxShape.circle, color: color),
            child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40), child: Container(color: Colors.transparent)),
          ),
        );
      },
    );
  }
}

class _MeshPainter extends CustomPainter {
  final Animation<double> animation;
  _MeshPainter({required this.animation}) : super(repaint: animation);
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blueAccent.withOpacity(0.05)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    final step = 40.0;
    for (double i = 0; i < size.width; i += step) {
      final x = i + math.sin(animation.value * math.pi * 2 + i) * 10;
      canvas.drawLine(Offset(x, 0), Offset(i, size.height), paint);
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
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
        Text(title, style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: -1)),
        const SizedBox(height: 8),
        Text(subtitle, style: TextStyle(fontSize: 16, color: Colors.white.withOpacity(0.5))),
      ],
    );
  }
}

class _CategoryHeader extends StatelessWidget {
  final String title;
  final IconData icon;
  const _CategoryHeader({required this.title, required this.icon});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.blueAccent),
        const SizedBox(width: 10),
        Text(title.toUpperCase(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 3, color: Colors.blueAccent)),
      ],
    );
  }
}

class _StatefulPreview extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(20)),
          child: const Text("Static UI", style: TextStyle(color: Colors.white54, fontSize: 12)),
        ),
        const SizedBox(width: 15),
        const Icon(Icons.refresh_rounded, color: Colors.blueAccent),
        const SizedBox(width: 15),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(color: Colors.blueAccent.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
          child: const Text("Reactive UI", style: TextStyle(color: Colors.blueAccent, fontSize: 12, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }
}

class _ImplicitAnimationDemo extends StatefulWidget {
  @override
  State<_ImplicitAnimationDemo> createState() => _ImplicitAnimationDemoState();
}

class _ImplicitAnimationDemoState extends State<_ImplicitAnimationDemo> {
  bool _active = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _active = !_active),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 600),
        curve: Curves.elasticOut,
        height: 60,
        decoration: BoxDecoration(
          color: _active ? Colors.blueAccent : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(_active ? 30 : 15),
        ),
        child: Center(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Text(
              _active ? "ACTIVE ENGINE" : "TAP TO ACTIVATE",
              key: ValueKey(_active),
              style: TextStyle(color: _active ? Colors.white : Colors.white30, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}

class _Cube3DPainter extends CustomPainter {
  final double animationValue;
  _Cube3DPainter({required this.animationValue});
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.blueAccent..style = PaintingStyle.stroke..strokeWidth = 1.5;
    final center = size.center(Offset.zero);
    final angle = animationValue * math.pi * 2;
    List<List<double>> vertices = [
      [-1,-1,-1],[1,-1,-1],[1,1,-1],[-1,1,-1],
      [-1,-1,1],[1,-1,1],[1,1,1],[-1,1,1]
    ];
    List<Offset> projected = [];
    for (var v in vertices) {
      double x = v[0], y = v[1], z = v[2];
      double x1 = x * math.cos(angle) - z * math.sin(angle);
      double z1 = x * math.sin(angle) + z * math.cos(angle);
      double y2 = y * math.cos(angle * 0.5) - z1 * math.sin(angle * 0.5);
      double z2 = y * math.sin(angle * 0.5) + z1 * math.cos(angle * 0.5);
      double factor = 120 / (4 - z2);
      projected.add(Offset(x1 * factor + center.dx, y2 * factor + center.dy));
    }
    void connect(int i, int j) => canvas.drawLine(projected[i], projected[j], paint);
    for (int i=0; i<4; i++) {
      connect(i, (i + 1) % 4);
      connect(i + 4, (i + 1) % 4 + 4);
      connect(i, i + 4);
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
