import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../auth/login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() =>
      _OnboardingScreenState();
}

class _OnboardingScreenState
    extends State<OnboardingScreen> {
  final PageController controller =
      PageController();

  int currentIndex = 0;

  static const Color primary =
      Color(0xFF00D2A0);

  static const Color secondary =
      Color(0xFF3B82F6);

  static const Color dark =
      Color(0xFF020617);

  final List<Map<String, dynamic>> pages = [
    {
      "title":
          "Protégez vos créations numériques",
      "subtitle":
          "Sécurisez vos œuvres avec une technologie blockchain ultra avancée et une authentification premium.",
      "icon": Icons.security_rounded,
      "color": Color(0xFF00D2A0),
    },
    {
      "title":
          "Certificat Blockchain Premium",
      "subtitle":
          "Recevez une preuve numérique infalsifiable garantissant l’authenticité de chaque création.",
      "icon": Icons.verified_rounded,
      "color": Color(0xFF3B82F6),
    },
    {
      "title":
          "Portfolio Intelligent Moderne",
      "subtitle":
          "Centralisez et valorisez vos créations dans une expérience élégante et professionnelle.",
      "icon":
          Icons.dashboard_customize_rounded,
      "color": Color(0xFF8B5CF6),
    },
  ];

  @override
  Widget build(BuildContext context) {

    /// 🔥 SUPPRIME LES BANDES JAUNES DEBUG
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.edgeToEdge,
    );

    return Scaffold(
      backgroundColor: dark,

      /// 🔥 ENLEVE LE DEBUG BANNER JAUNE
      resizeToAvoidBottomInset: false,

      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness:
              Brightness.light,
          systemNavigationBarColor:
              Colors.transparent,
          systemNavigationBarIconBrightness:
              Brightness.light,
        ),

        child: Stack(
          children: [

            /// ================= BACKGROUND =================

            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [

                    Color(0xFF081120),

                    Color(0xFF020617),

                    Color(0xFF000000),
                  ],
                ),
              ),
            ),

            /// ================= GLOW EFFECTS =================

            Positioned(
              top: -140,
              right: -90,
              child: glowCircle(
                primary.withOpacity(0.18),
                340,
              ),
            ),

            Positioned(
              bottom: -140,
              left: -100,
              child: glowCircle(
                secondary.withOpacity(0.16),
                320,
              ),
            ),

            Positioned(
              top: 250,
              left: -120,
              child: glowCircle(
                Colors.purple.withOpacity(0.12),
                260,
              ),
            ),

            BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: 130,
                sigmaY: 130,
              ),

              child: Container(
                color: Colors.black.withOpacity(
                  0.02,
                ),
              ),
            ),

            /// ================= CONTENT =================

            SafeArea(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 18,
                ),

                child: Column(
                  children: [

                    /// ================= TOP BAR =================

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,

                      children: [

                        Container(
                          padding:
                              const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 12,
                          ),

                          decoration: BoxDecoration(

                            borderRadius:
                                BorderRadius.circular(
                              20,
                            ),

                            color: Colors.white
                                .withOpacity(
                              0.05,
                            ),

                            border: Border.all(
                              color:
                                  Colors.white10,
                            ),
                          ),

                          child: Row(
                            children: [

                              Container(
                                height: 10,
                                width: 10,

                                decoration:
                                    BoxDecoration(
                                  shape:
                                      BoxShape.circle,

                                  color: primary,

                                  boxShadow: [

                                    BoxShadow(
                                      color: primary
                                          .withOpacity(
                                        0.7,
                                      ),

                                      blurRadius: 12,
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(
                                  width: 10),

                              const Text(
                                "CreateurProof",

                                style: TextStyle(
                                  color:
                                      Colors.white,

                                  fontWeight:
                                      FontWeight
                                          .w700,

                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        ),

                        GestureDetector(

                          onTap: () {

                            Navigator.pushReplacement(
                              context,

                              MaterialPageRoute(
                                builder: (_) =>
                                    const LoginScreen(),
                              ),
                            );
                          },

                          child: Container(

                            padding:
                                const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 12,
                            ),

                            decoration:
                                BoxDecoration(

                              borderRadius:
                                  BorderRadius
                                      .circular(
                                18,
                              ),

                              color: Colors
                                  .white
                                  .withOpacity(
                                0.05,
                              ),

                              border: Border.all(
                                color:
                                    Colors.white10,
                              ),
                            ),

                            child: Text(
                              "Passer",

                              style: TextStyle(
                                color: Colors
                                    .white
                                    .withOpacity(
                                  0.75,
                                ),

                                fontWeight:
                                    FontWeight
                                        .w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    )

                        .animate()
                        .fade(duration: 500.ms)
                        .slideY(begin: -0.2),

                    /// ================= PAGE VIEW =================

                    Expanded(
                      child: PageView.builder(

                        controller: controller,

                        physics:
                            const BouncingScrollPhysics(),

                        itemCount: pages.length,

                        onPageChanged: (index) {

                          setState(() {
                            currentIndex = index;
                          });
                        },

                        itemBuilder:
                            (context, index) {

                          final page =
                              pages[index];

                          return OnboardPage(
                            title:
                                page["title"],

                            subtitle:
                                page["subtitle"],

                            icon:
                                page["icon"],

                            color:
                                page["color"],
                          );
                        },
                      ),
                    ),

                    /// ================= INDICATOR =================

                    AnimatedSmoothIndicator(
                      activeIndex: currentIndex,

                      count: pages.length,

                      effect: ExpandingDotsEffect(

                        activeDotColor:
                            primary,

                        dotColor:
                            Colors.white12,

                        dotHeight: 8,
                        dotWidth: 8,

                        spacing: 10,

                        expansionFactor: 4,
                      ),
                    )

                        .animate()
                        .fade(duration: 700.ms),

                    const SizedBox(height: 34),

                    /// ================= BUTTON =================

                    GestureDetector(

                      onTap: () {

                        if (currentIndex <
                            pages.length - 1) {

                          controller.nextPage(
                            duration:
                                const Duration(
                              milliseconds: 500,
                            ),

                            curve:
                                Curves.easeInOut,
                          );
                        } else {

                          Navigator.pushReplacement(
                            context,

                            MaterialPageRoute(
                              builder: (_) =>
                                  const LoginScreen(),
                            ),
                          );
                        }
                      },

                      child: Container(

                        width: double.infinity,
                        height: 68,

                        decoration: BoxDecoration(

                          borderRadius:
                              BorderRadius.circular(
                            24,
                          ),

                          gradient:
                              const LinearGradient(
                            begin:
                                Alignment.topLeft,
                            end: Alignment
                                .bottomRight,

                            colors: [

                              primary,

                              secondary,
                            ],
                          ),

                          boxShadow: [

                            BoxShadow(
                              color: primary
                                  .withOpacity(
                                0.35,
                              ),

                              blurRadius: 35,

                              spreadRadius: 2,

                              offset:
                                  const Offset(
                                0,
                                18,
                              ),
                            ),
                          ],
                        ),

                        child: Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .center,

                          children: [

                            Text(
                              currentIndex == 2
                                  ? "Commencer maintenant"
                                  : "Continuer",

                              style:
                                  const TextStyle(
                                color:
                                    Colors.white,

                                fontSize: 17,

                                fontWeight:
                                    FontWeight
                                        .bold,
                              ),
                            ),

                            const SizedBox(
                                width: 12),

                            const Icon(
                              Icons
                                  .arrow_forward_rounded,

                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    )

                        .animate()
                        .fade(duration: 900.ms)
                        .slideY(begin: 0.2),

                    const SizedBox(height: 18),

                    /// ================= FOOTER =================

                    Text(
                      "Une expérience premium pour les créateurs modernes",

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        color: Colors.white
                            .withOpacity(
                          0.42,
                        ),

                        fontSize: 13,
                      ),
                    ),

                    const SizedBox(height: 6),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget glowCircle(
    Color color,
    double size,
  ) {

    return IgnorePointer(
      child: Container(
        width: size,
        height: size,

        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
        ),
      ),
    );
  }
}

/// ================= ONBOARD PAGE =================

class OnboardPage extends StatelessWidget {

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  const OnboardPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {

    return SingleChildScrollView(

      physics:
          const BouncingScrollPhysics(),

      child: Column(
        mainAxisAlignment:
            MainAxisAlignment.center,

        children: [

          const SizedBox(height: 40),

          /// ================= ICON =================

          Container(
            height: 320,
            width: 320,

            decoration: BoxDecoration(
              shape: BoxShape.circle,

              gradient: RadialGradient(
                colors: [

                  color.withOpacity(0.35),

                  color.withOpacity(0.08),

                  Colors.transparent,
                ],
              ),
            ),

            child: Center(
              child: Container(
                height: 190,
                width: 190,

                decoration: BoxDecoration(

                  shape: BoxShape.circle,

                  gradient:
                      LinearGradient(
                    begin:
                        Alignment.topLeft,
                    end: Alignment
                        .bottomRight,

                    colors: [

                      Colors.white
                          .withOpacity(
                        0.12,
                      ),

                      Colors.white
                          .withOpacity(
                        0.03,
                      ),
                    ],
                  ),

                  border: Border.all(
                    color:
                        Colors.white12,
                  ),

                  boxShadow: [

                    BoxShadow(
                      color:
                          color.withOpacity(
                        0.25,
                      ),

                      blurRadius: 45,
                      spreadRadius: 4,
                    ),
                  ],
                ),

                child: Icon(
                  icon,
                  size: 95,
                  color: color,
                ),
              ),
            ),
          )

              .animate()
              .fade(duration: 700.ms)
              .scale(
                begin:
                    const Offset(0.7, 0.7),
              ),

          const SizedBox(height: 55),

          /// ================= TITLE =================

          Text(
            title,

            textAlign: TextAlign.center,

            style: const TextStyle(
              color: Colors.white,

              fontSize: 34,

              fontWeight: FontWeight.w900,

              letterSpacing: -1.2,

              height: 1.2,
            ),
          )

              .animate()
              .fade(duration: 800.ms)
              .slideY(begin: 0.2),

          const SizedBox(height: 22),

          /// ================= SUBTITLE =================

          Padding(
            padding:
                const EdgeInsets.symmetric(
              horizontal: 12,
            ),

            child: Text(
              subtitle,

              textAlign: TextAlign.center,

              style: TextStyle(
                color:
                    Colors.white.withOpacity(
                  0.70,
                ),

                fontSize: 15.5,

                height: 1.7,
              ),
            ),
          )

              .animate()
              .fade(duration: 1000.ms),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}