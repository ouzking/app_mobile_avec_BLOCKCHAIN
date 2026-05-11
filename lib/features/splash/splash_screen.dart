import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState
    extends State<SplashScreen> {

  static const Color primary =
      Color(0xFF00D2A0);

  static const Color secondary =
      Color(0xFF3B82F6);

  static const Color dark =
      Color(0xFF020617);

  @override
  void initState() {
    super.initState();

    Timer(
      const Duration(seconds: 4),
      () {

        Navigator.pushReplacement(

          context,

          PageRouteBuilder(

            transitionDuration:
                const Duration(
              milliseconds: 1200,
            ),

            pageBuilder:
                (_, __, ___) =>
                    const OnboardingScreen(),

            transitionsBuilder:
                (
                  context,
                  animation,
                  secondaryAnimation,
                  child,
                ) {

              return FadeTransition(

                opacity: animation,

                child: child,
              );
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: dark,

      body: Stack(
        children: [

          // BACKGROUND
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [

                  Color(0xFF071120),

                  Color(0xFF020617),

                  Color(0xFF000000),
                ],
              ),
            ),
          ),

          // GLOW TOP
          Positioned(
            top: -160,
            right: -100,
            child: glowCircle(
              primary.withOpacity(0.18),
              360,
            ),
          ),

          // GLOW BOTTOM
          Positioned(
            bottom: -140,
            left: -90,
            child: glowCircle(
              secondary.withOpacity(0.16),
              320,
            ),
          ),

          // EXTRA LIGHT
          Positioned(
            top: 180,
            left: -50,
            child: glowCircle(
              Colors.purple.withOpacity(
                0.10,
              ),
              220,
            ),
          ),

          // BLUR EFFECT
          BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 120,
              sigmaY: 120,
            ),
            child: Container(
              color: Colors.black.withOpacity(
                0.02,
              ),
            ),
          ),

          // PARTICLES
          ...List.generate(
            18,
            (index) {

              return Positioned(
                top:
                    50.0 + (index * 45),

                left:
                    (index % 2 == 0)
                        ? 30
                        : 340,

                child: Container(
                  width: 5,
                  height: 5,

                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white
                        .withOpacity(0.12),
                  ),
                )
                    .animate(
                      onPlay:
                          (controller) =>
                              controller
                                  .repeat(),
                    )
                    .fade(
                      duration:
                          2.seconds,
                    )
                    .scale(
                      begin:
                          const Offset(
                        0.4,
                        0.4,
                      ),
                      end:
                          const Offset(
                        1.4,
                        1.4,
                      ),
                    ),
              );
            },
          ),

          // MAIN CONTENT
          Center(
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center,

              children: [

                // PREMIUM LOGO
                Stack(
                  alignment: Alignment.center,

                  children: [

                    Container(
                      height: 220,
                      width: 220,

                      decoration: BoxDecoration(
                        shape: BoxShape.circle,

                        gradient:
                            RadialGradient(
                          colors: [

                            primary
                                .withOpacity(
                              0.28,
                            ),

                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),

                    Container(

                      height: 145,
                      width: 145,

                      decoration: BoxDecoration(

                        shape: BoxShape.circle,

                        gradient:
                            const LinearGradient(
                          begin:
                              Alignment.topLeft,
                          end:
                              Alignment.bottomRight,
                          colors: [

                            primary,

                            secondary,
                          ],
                        ),

                        boxShadow: [

                          BoxShadow(
                            color: primary
                                .withOpacity(
                              0.45,
                            ),
                            blurRadius: 50,
                            spreadRadius: 8,
                          ),

                          BoxShadow(
                            color: secondary
                                .withOpacity(
                              0.28,
                            ),
                            blurRadius: 70,
                            spreadRadius: 10,
                          ),
                        ],
                      ),

                      child: const Icon(
                        Icons
                            .verified_rounded,
                        color: Colors.white,
                        size: 75,
                      ),
                    )
                        .animate()
                        .fade(
                          duration: 900.ms,
                        )
                        .scale(
                          begin:
                              const Offset(
                            0.4,
                            0.4,
                          ),
                          curve:
                              Curves.elasticOut,
                        )
                        .shimmer(
                          duration:
                              3.seconds,
                        ),
                  ],
                ),

                const SizedBox(height: 55),

                // APP NAME
                ShaderMask(

                  shaderCallback: (bounds) {

                    return const LinearGradient(
                      colors: [

                        Colors.white,

                        Color(0xFFB8FFF0),

                        Color(0xFF9AD7FF),
                      ],
                    ).createShader(bounds);
                  },

                  child: const Text(
                    "CreateurProof",

                    style: TextStyle(
                      fontSize: 44,
                      fontWeight:
                          FontWeight.w900,

                      letterSpacing: -2,

                      color: Colors.white,
                    ),
                  ),
                )

                    .animate()
                    .fade(
                      duration: 1200.ms,
                    )
                    .slideY(
                      begin: 0.3,
                    ),

                const SizedBox(height: 20),

                // SUBTITLE
                Text(
                  "Secure • Protect • Authenticate",

                  style: TextStyle(
                    color: Colors.white
                        .withOpacity(0.68),

                    fontSize: 16,

                    letterSpacing: 3,
                    fontWeight:
                        FontWeight.w500,
                  ),
                )

                    .animate()
                    .fade(
                      delay: 500.ms,
                      duration: 1000.ms,
                    ),

                const SizedBox(height: 70),

                // LOADING
                Column(
                  children: [

                    Container(

                      width: 210,
                      height: 7,

                      decoration: BoxDecoration(

                        borderRadius:
                            BorderRadius
                                .circular(
                          30,
                        ),

                        color: Colors.white
                            .withOpacity(
                          0.08,
                        ),
                      ),

                      child: Stack(
                        children: [

                          AnimatedContainer(

                            duration:
                                const Duration(
                              seconds: 3,
                            ),

                            width: 210,

                            decoration:
                                BoxDecoration(

                              borderRadius:
                                  BorderRadius
                                      .circular(
                                30,
                              ),

                              gradient:
                                  const LinearGradient(
                                colors: [

                                  primary,

                                  secondary,
                                ],
                              ),
                            ),
                          )
                              .animate()
                              .shimmer(
                                duration:
                                    2.seconds,
                              ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    Text(
                      "Initialisation sécurisée...",
                      style: TextStyle(
                        color: Colors.white
                            .withOpacity(
                          0.55,
                        ),

                        fontSize: 14,
                      ),
                    ),
                  ],
                )

                    .animate()
                    .fade(
                      delay: 800.ms,
                    ),
              ],
            ),
          ),

          // VERSION
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,

            child: Center(
              child: Text(
                "Version 1.0 Premium",

                style: TextStyle(
                  color: Colors.white
                      .withOpacity(0.32),

                  fontSize: 13,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget glowCircle(
    Color color,
    double size,
  ) {

    return Container(
      width: size,
      height: size,

      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}