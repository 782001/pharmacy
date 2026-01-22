import 'package:flutter/material.dart';
import 'package:pharmacy/config/services/translation_helper.dart';
import 'package:pharmacy/core/utils/app_strings.dart';
import 'package:pharmacy/screens/welcome/auth_welcome_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:animate_do/animate_do.dart';
import 'dart:math' as math;

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen>
    with TickerProviderStateMixin {
  late AnimationController _shimmerController;
  late AnimationController _logoGlowController;
  late AnimationController _particleController;
  late AnimationController _logoFloatController;
  late AnimationController _textShimmerController;
  double _dragOffset = 0.0;
  bool _isDragging = false;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat();

    _logoGlowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    )..repeat(reverse: true);

    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4000),
    )..repeat();

    // Slower floating animation for logo
    _logoFloatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 6000), // Slower
    )..repeat(reverse: true);

    _textShimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    )..repeat();
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    _logoGlowController.dispose();
    _particleController.dispose();
    _logoFloatController.dispose();
    _textShimmerController.dispose();
    super.dispose();
  }

  void _handleVerticalDragUpdate(DragUpdateDetails details) {
    setState(() {
      _isDragging = true;
      _dragOffset += details.delta.dy;
      if (_dragOffset < 0) _dragOffset = 0;
      if (_dragOffset > 100) _dragOffset = 100;
    });
  }

  void _handleVerticalDragEnd(DragEndDetails details) {
    if (_dragOffset > 50) {
      _navigateToNextScreen();
    } else {
      setState(() {
        _dragOffset = 0.0;
        _isDragging = false;
      });
    }
  }

  void _navigateToNextScreen() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const AuthWelcomeScreen(),
        transitionDuration: const Duration(milliseconds: 800),
        reverseTransitionDuration: const Duration(milliseconds: 500),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var slideAnimation =
              Tween<Offset>(
                begin: const Offset(0.0, 1.0),
                end: Offset.zero,
              ).animate(
                CurvedAnimation(parent: animation, curve: Curves.easeInOut),
              );

          var fadeAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeInOut),
          );

          return Stack(
            children: [
              FadeTransition(
                opacity: fadeAnimation,
                child: const LandingScreen(),
              ),
              SlideTransition(position: slideAnimation, child: child),
            ],
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Background with Smooth Zoom
          Positioned.fill(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 1.2, end: 1.0),
              duration: const Duration(milliseconds: 3000),
              curve: Curves.easeOutCubic,
              builder: (context, scale, child) {
                return Transform.scale(
                  scale: scale,
                  child: Image.asset(
                    'assets/images/background.png',
                    fit: BoxFit.cover,
                  ),
                );
              },
            ),
          ),

          // 2. Animated Gradient Overlay
          Positioned.fill(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 1500),
              builder: (context, opacity, child) {
                return Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0.5 * opacity),
                        Colors.black.withOpacity(0.2 * opacity),
                        Colors.black.withOpacity(0.6 * opacity),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // 3. Floating Particles
          ...List.generate(15, (index) {
            return FloatingParticle(
              controller: _particleController,
              index: index,
            );
          }),

          // 4. Content
          SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(flex: 2),

                  // Logo with Slow Float Animation
                  FadeIn(
                    duration: const Duration(milliseconds: 600),
                    child: SlideInDown(
                      from: 100,
                      duration: const Duration(milliseconds: 1000),
                      curve: Curves.easeOutBack,
                      child: ScaleAnimation(
                        child: AnimatedBuilder(
                          animation: Listenable.merge([
                            _logoGlowController,
                            _logoFloatController,
                          ]),
                          builder: (context, child) {
                            // Slow up and down float - 10 pixels
                            final floatOffset =
                                math.sin(
                                  _logoFloatController.value * 2 * math.pi,
                                ) *
                                10;

                            return Transform.translate(
                              offset: Offset(0, floatOffset),
                              child: Container(
                                padding: const EdgeInsets.all(40),
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 30,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(25),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.3),
                                      blurRadius: 30,
                                      spreadRadius: 5,
                                      offset: const Offset(0, 15),
                                    ),
                                    BoxShadow(
                                      color: Colors.cyan.withOpacity(
                                        0.3 + (_logoGlowController.value * 0.4),
                                      ),
                                      blurRadius:
                                          45 + (_logoGlowController.value * 25),
                                      spreadRadius: -3,
                                    ),
                                    BoxShadow(
                                      color: Colors.blue.withOpacity(
                                        0.2 + (_logoGlowController.value * 0.3),
                                      ),
                                      blurRadius:
                                          35 + (_logoGlowController.value * 20),
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: Image.asset(
                                  'assets/images/app_logo.jpg',
                                  height: 200,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 50),

                  // First Arabic Text with Shimmer
                  FadeInUp(
                    delay: const Duration(milliseconds: 800),
                    duration: const Duration(milliseconds: 800),
                    child: ShimmerText(
                      text: Loc.tr(AppStrings.appTitle),
                      controller: _textShimmerController,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Second Arabic Text with Wave
                  FadeInUp(
                    delay: const Duration(milliseconds: 1200),
                    duration: const Duration(milliseconds: 800),
                    child: WaveText(
                      text: Loc.tr(AppStrings.appSubtitle),
                      controller: _textShimmerController,
                    ),
                  ),

                  const Spacer(flex: 2),

                  // Swipeable Down Arrow with Slower Animation
                  FadeIn(
                    delay: const Duration(milliseconds: 1600),
                    duration: const Duration(milliseconds: 600),
                    child: GestureDetector(
                      onVerticalDragUpdate: _handleVerticalDragUpdate,
                      onVerticalDragEnd: _handleVerticalDragEnd,
                      onTap: _navigateToNextScreen,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        transform: Matrix4.translationValues(0, _dragOffset, 0),
                        child: Column(
                          children: [
                            // Swipe hint text
                            if (!_isDragging)
                              SlowBounceAnimation(
                                child: Text(
                                  Loc.tr(AppStrings.pullToRefresh),
                                  style: GoogleFonts.arefRuqaa(
                                    color: Colors.white.withOpacity(0.9),
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    shadows: [
                                      const Shadow(
                                        blurRadius: 15.0,
                                        color: Colors.black87,
                                        offset: Offset(0, 2),
                                      ),
                                      Shadow(
                                        blurRadius: 20.0,
                                        color: Colors.cyan.withOpacity(0.5),
                                        offset: const Offset(0, 0),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            const SizedBox(height: 10),
                            // Arrow icon with slower animation
                            SlowBounceAnimation(
                              child: AnimatedBuilder(
                                animation: _shimmerController,
                                builder: (context, child) {
                                  return Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.cyan.withOpacity(
                                            _isDragging ? 0.8 : 0.4,
                                          ),
                                          Colors.blue.withOpacity(
                                            _isDragging ? 0.8 : 0.4,
                                          ),
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                      border: Border.all(
                                        color: Colors.white.withOpacity(
                                          _isDragging ? 1.0 : 0.7,
                                        ),
                                        width: _isDragging ? 3 : 2.5,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.cyan.withOpacity(
                                            _isDragging ? 0.8 : 0.4,
                                          ),
                                          blurRadius: _isDragging ? 35 : 20,
                                          spreadRadius: _isDragging ? 10 : 5,
                                        ),
                                        BoxShadow(
                                          color: Colors.white.withOpacity(
                                            0.2 +
                                                (_shimmerController.value *
                                                    0.3),
                                          ),
                                          blurRadius: 15,
                                          spreadRadius: 2,
                                        ),
                                      ],
                                    ),
                                    child: Icon(
                                      Icons.keyboard_arrow_down,
                                      color: Colors.white,
                                      size: _isDragging ? 52 : 47,
                                    ),
                                  );
                                },
                              ),
                            ),
                            // Progress indicator when dragging
                            if (_isDragging) ...[
                              const SizedBox(height: 15),
                              Container(
                                width: 120,
                                height: 5,
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(3),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.3),
                                      blurRadius: 5,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: FractionallySizedBox(
                                  alignment: Alignment.centerLeft,
                                  widthFactor: _dragOffset / 100,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [
                                          Colors.cyan,
                                          Colors.blue,
                                          Colors.purple,
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(3),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.cyan.withOpacity(0.6),
                                          blurRadius: 10,
                                          spreadRadius: 2,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Start Button
                  FadeInUp(
                    delay: const Duration(milliseconds: 1800),
                    duration: const Duration(milliseconds: 800),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(35),
                        onTap: _navigateToNextScreen,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 60,
                            vertical: 18,
                          ),
                          child: Text(
                            Loc.tr(AppStrings.start),
                            style: GoogleFonts.arefRuqaa(
                              color: Colors.white,
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                              shadows: [
                                const Shadow(
                                  blurRadius: 15.0,
                                  color: Colors.black87,
                                  offset: Offset(0, 3),
                                ),
                                Shadow(
                                  blurRadius: 25.0,
                                  color: Colors.cyan.withOpacity(0.6),
                                  offset: const Offset(0, 0),
                                ),
                              ],
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const Spacer(flex: 1),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Floating Particles Widget
class FloatingParticle extends StatelessWidget {
  final AnimationController controller;
  final int index;

  const FloatingParticle({
    super.key,
    required this.controller,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final random = math.Random(index);
    final startX = random.nextDouble();
    final startY = random.nextDouble();
    final size = 2.0 + random.nextDouble() * 4;

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final progress = (controller.value + (index * 0.1)) % 1.0;
        final x = startX * MediaQuery.of(context).size.width;
        final y =
            startY * MediaQuery.of(context).size.height + (progress * 100) - 50;

        return Positioned(
          left: x,
          top: y,
          child: Opacity(
            opacity: (math.sin(progress * math.pi) * 0.6).clamp(0.0, 1.0),
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.cyan.withOpacity(0.5),
                    blurRadius: 8,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// Shimmer Text Widget
class ShimmerText extends StatelessWidget {
  final String text;
  final AnimationController controller;

  const ShimmerText({super.key, required this.text, required this.controller});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
          margin: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.black.withOpacity(0.5),
                Colors.black.withOpacity(0.3),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.cyan.withOpacity(
                  0.1 + (math.sin(controller.value * 2 * math.pi) * 0.2).abs(),
                ),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
          child: ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (bounds) {
              return LinearGradient(
                colors: const [
                  Colors.white70,
                  Colors.white,
                  Colors.cyan,
                  Colors.white,
                  Colors.white70,
                ],
                stops: const [0.0, 0.35, 0.5, 0.65, 1.0],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                transform: GradientRotation(controller.value * 2 * math.pi),
              ).createShader(bounds);
            },
            child: Text(
              text,
              style: GoogleFonts.arefRuqaa(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        );
      },
    );
  }
}

// Wave Text Widget
class WaveText extends StatelessWidget {
  final String text;
  final AnimationController controller;

  const WaveText({super.key, required this.text, required this.controller});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Text(
            text,
            style: GoogleFonts.arefRuqaa(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w600,
              height: 1.5,
              shadows: [
                const Shadow(
                  blurRadius: 20.0,
                  color: Colors.black87,
                  offset: Offset(0, 3),
                ),
                Shadow(
                  blurRadius: 25.0,
                  color: Colors.cyan.withOpacity(
                    0.3 +
                        (math.sin(controller.value * 2 * math.pi) * 0.3).abs(),
                  ),
                  offset: const Offset(0, 0),
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        );
      },
    );
  }
}

// Logo Scale Animation
class ScaleAnimation extends StatefulWidget {
  final Widget child;

  const ScaleAnimation({super.key, required this.child});

  @override
  State<ScaleAnimation> createState() => _ScaleAnimationState();
}

class _ScaleAnimationState extends State<ScaleAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(
          begin: 0.0,
          end: 1.15,
        ).chain(CurveTween(curve: Curves.easeOutCubic)),
        weight: 60,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 1.15,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.elasticOut)),
        weight: 40,
      ),
    ]).animate(_controller);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(scale: _scaleAnimation, child: widget.child);
  }
}

// Slow Down Arrow Bounce Animation
class SlowBounceAnimation extends StatefulWidget {
  final Widget child;

  const SlowBounceAnimation({super.key, required this.child});

  @override
  State<SlowBounceAnimation> createState() => _SlowBounceAnimationState();
}

class _SlowBounceAnimationState extends State<SlowBounceAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500), // Slower - was 1500
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0, end: 12).animate(
      // Less movement - was 18
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _animation.value),
          child: widget.child,
        );
      },
      child: widget.child,
    );
  }
}
