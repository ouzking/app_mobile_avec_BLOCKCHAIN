import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../auth/login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const Color primary =
      Color(0xFF00D2A0);

  static const Color secondary =
      Color(0xFF3B82F6);

  static const Color dark =
      Color(0xFF020617);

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

          // GLOW EFFECTS
          Positioned(
            top: -120,
            right: -80,
            child: glowCircle(
              primary.withOpacity(0.18),
              320,
            ),
          ),

          Positioned(
            bottom: -120,
            left: -80,
            child: glowCircle(
              secondary.withOpacity(0.14),
              280,
            ),
          ),

          BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 100,
              sigmaY: 100,
            ),
            child: Container(
              color: Colors.black.withOpacity(
                0.02,
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(

              physics:
                  const BouncingScrollPhysics(),

              padding: const EdgeInsets.all(22),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  // TOP BAR
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment
                            .spaceBetween,

                    children: [

                      const Text(
                        "Mon Profil",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 34,
                          fontWeight:
                              FontWeight.bold,
                          letterSpacing: -1,
                        ),
                      ),

                      GestureDetector(

                        onTap: () {

                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(

                            SnackBar(

                              backgroundColor:
                                  primary,

                              behavior:
                                  SnackBarBehavior
                                      .floating,

                              shape:
                                  RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius
                                        .circular(
                                  18,
                                ),
                              ),

                              content: const Text(
                                "Notifications ouvertes ✨",
                                style: TextStyle(
                                  color:
                                      Colors.white,
                                  fontWeight:
                                      FontWeight
                                          .bold,
                                ),
                              ),
                            ),
                          );
                        },

                        child: Container(

                          padding:
                              const EdgeInsets.all(
                            14,
                          ),

                          decoration:
                              BoxDecoration(

                            borderRadius:
                                BorderRadius
                                    .circular(
                              18,
                            ),

                            color: Colors.white
                                .withOpacity(
                              0.06,
                            ),

                            border: Border.all(
                              color:
                                  Colors.white12,
                            ),
                          ),

                          child: const Icon(
                            Icons.notifications,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  )

                      .animate()
                      .fade(duration: 500.ms)
                      .slideY(begin: -0.2),

                  const SizedBox(height: 35),

                  // PROFILE CARD
                  Container(

                    width: double.infinity,

                    padding:
                        const EdgeInsets.all(28),

                    decoration: BoxDecoration(

                      borderRadius:
                          BorderRadius.circular(
                        38,
                      ),

                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end:
                            Alignment.bottomRight,
                        colors: [

                          Colors.white
                              .withOpacity(0.08),

                          Colors.white
                              .withOpacity(0.03),
                        ],
                      ),

                      border: Border.all(
                        color: Colors.white12,
                      ),

                      boxShadow: [

                        BoxShadow(
                          color: primary
                              .withOpacity(0.10),
                          blurRadius: 35,
                          spreadRadius: 2,
                        ),
                      ],
                    ),

                    child: Column(
                      children: [

                        // AVATAR
                        Stack(
                          alignment:
                              Alignment.bottomRight,

                          children: [

                            Container(

                              padding:
                                  const EdgeInsets
                                      .all(5),

                              decoration:
                                  BoxDecoration(

                                shape:
                                    BoxShape.circle,

                                gradient:
                                    const LinearGradient(
                                  colors: [

                                    primary,

                                    secondary,
                                  ],
                                ),
                              ),

                              child:
                                  const CircleAvatar(

                                radius: 56,

                                backgroundColor:
                                    Color(
                                  0xFF0F172A,
                                ),

                                child: Icon(
                                  Icons.person,
                                  size: 62,
                                  color:
                                      Colors.white,
                                ),
                              ),
                            ),

                            Container(

                              padding:
                                  const EdgeInsets
                                      .all(10),

                              decoration:
                                  BoxDecoration(

                                shape:
                                    BoxShape.circle,

                                color: primary,

                                boxShadow: [

                                  BoxShadow(
                                    color: primary
                                        .withOpacity(
                                      0.45,
                                    ),
                                    blurRadius: 20,
                                  ),
                                ],
                              ),

                              child: const Icon(
                                Icons.edit,
                                size: 18,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        )

                            .animate()
                            .scale(
                              duration:
                                  700.ms,
                              begin:
                                  const Offset(
                                0.7,
                                0.7,
                              ),
                              curve:
                                  Curves.elasticOut,
                            ),

                        const SizedBox(height: 24),

                        const Text(
                          "Ousmane",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          "Créateur Digital Premium",
                          style: TextStyle(
                            color: Colors.white
                                .withOpacity(0.65),
                            fontSize: 15,
                          ),
                        ),

                        const SizedBox(height: 28),

                        // BADGES
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .center,

                          children: [

                            premiumBadge(
                              Icons.verified,
                              "Vérifié",
                              primary,
                            ),

                            const SizedBox(
                                width: 14),

                            premiumBadge(
                              Icons.workspace_premium,
                              "Premium",
                              Colors.orange,
                            ),
                          ],
                        ),

                        const SizedBox(height: 30),

                        // STATS
                        Row(
                          children: [

                            Expanded(
                              child: statCard(
                                "12",
                                "Créations",
                              ),
                            ),

                            const SizedBox(
                                width: 14),

                            Expanded(
                              child: statCard(
                                "98%",
                                "Sécurité",
                              ),
                            ),

                            const SizedBox(
                                width: 14),

                            Expanded(
                              child: statCard(
                                "24",
                                "Certificats",
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )

                      .animate()
                      .fade(duration: 700.ms)
                      .slideY(begin: 0.2),

                  const SizedBox(height: 35),

                  // OPTIONS
                  const Text(
                    "Préférences",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 22),

                  premiumTile(
                    context,
                    icon: Icons.settings,
                    title: "Paramètres",
                    subtitle:
                        "Personnalisation et sécurité",
                    color: secondary,
                    onTap: () {

                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(

                        SnackBar(

                          backgroundColor:
                              secondary,

                          behavior:
                              SnackBarBehavior
                                  .floating,

                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius
                                    .circular(
                              18,
                            ),
                          ),

                          content: const Text(
                            "Paramètres ouverts ✨",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 18),

                  premiumTile(
                    context,
                    icon: Icons.security,
                    title: "Sécurité",
                    subtitle:
                        "Protection avancée du compte",
                    color: primary,
                    onTap: () {

                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(

                        SnackBar(

                          backgroundColor:
                              primary,

                          behavior:
                              SnackBarBehavior
                                  .floating,

                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius
                                    .circular(
                              18,
                            ),
                          ),

                          content: const Text(
                            "Centre de sécurité ✨",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 18),

                  premiumTile(
                    context,
                    icon: Icons.logout,
                    title: "Déconnexion",
                    subtitle:
                        "Quitter votre session",
                    color: Colors.redAccent,
                    onTap: () {

                      Navigator.pushReplacement(
                        context,

                        MaterialPageRoute(
                          builder: (_) =>
                              const LoginScreen(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget premiumBadge(
    IconData icon,
    String text,
    Color color,
  ) {

    return Container(

      padding:
          const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 12,
      ),

      decoration: BoxDecoration(

        borderRadius:
            BorderRadius.circular(30),

        color: color.withOpacity(0.14),

        border: Border.all(
          color: color.withOpacity(0.25),
        ),
      ),

      child: Row(
        children: [

          Icon(
            icon,
            size: 18,
            color: color,
          ),

          const SizedBox(width: 8),

          Text(
            text,
            style: TextStyle(
              color: color,
              fontWeight:
                  FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget statCard(
    String value,
    String title,
  ) {

    return Container(

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(

        borderRadius:
            BorderRadius.circular(24),

        color: Colors.white.withOpacity(
          0.05,
        ),

        border: Border.all(
          color: Colors.white12,
        ),
      ),

      child: Column(
        children: [

          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            title,
            style: TextStyle(
              color:
                  Colors.white.withOpacity(
                0.6,
              ),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget premiumTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {

    return GestureDetector(

      onTap: onTap,

      child: Container(

        padding: const EdgeInsets.all(22),

        decoration: BoxDecoration(

          borderRadius:
              BorderRadius.circular(30),

          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [

              Colors.white.withOpacity(
                0.06,
              ),

              Colors.white.withOpacity(
                0.03,
              ),
            ],
          ),

          border: Border.all(
            color: Colors.white12,
          ),
        ),

        child: Row(
          children: [

            Container(

              padding:
                  const EdgeInsets.all(16),

              decoration: BoxDecoration(

                borderRadius:
                    BorderRadius.circular(
                  20,
                ),

                color: color.withOpacity(
                  0.14,
                ),
              ),

              child: Icon(
                icon,
                color: color,
                size: 28,
              ),
            ),

            const SizedBox(width: 18),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                children: [

                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.white
                          .withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),

            const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white54,
              size: 18,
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