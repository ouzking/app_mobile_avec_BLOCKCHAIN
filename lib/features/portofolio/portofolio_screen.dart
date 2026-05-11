import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key});

  static const Color primary = Color(0xFF00D2A0);
  static const Color secondary = Color(0xFF3B82F6);
  static const Color dark = Color(0xFF020617);

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> portfolio = [
      {
        "title": "Affiche Événement Premium",
        "date": "15 Avril 2026",
        "type": "Design",
        "icon": Icons.image_rounded,
        "color": primary,
      },
      {
        "title": "Vidéo Publicitaire Motion",
        "date": "21 Avril 2026",
        "type": "Vidéo",
        "icon": Icons.play_circle_fill_rounded,
        "color": secondary,
      },
      {
        "title": "Identité Visuelle Startup",
        "date": "28 Avril 2026",
        "type": "Branding",
        "icon": Icons.palette_rounded,
        "color": Colors.orange,
      },
      {
        "title": "Projet UI/UX Mobile App",
        "date": "02 Mai 2026",
        "type": "UI Design",
        "icon": Icons.phone_android_rounded,
        "color": Colors.purpleAccent,
      },
      {
        "title": "Animation Réseaux Sociaux",
        "date": "07 Mai 2026",
        "type": "Animation",
        "icon": Icons.auto_awesome_rounded,
        "color": Colors.pinkAccent,
      },
    ];

    return Scaffold(
      backgroundColor: dark,

      body: Stack(
        children: [
          // ================= BACKGROUND =================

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

          Positioned(
            top: -160,
            right: -90,
            child: glowCircle(
              primary.withOpacity(0.18),
              340,
            ),
          ),

          Positioned(
            bottom: -140,
            left: -90,
            child: glowCircle(
              secondary.withOpacity(0.16),
              320,
            ),
          ),

          BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 120,
              sigmaY: 120,
            ),
            child: Container(
              color: Colors.black.withOpacity(0.03),
            ),
          ),

          // ================= CONTENT =================

          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),

              padding: const EdgeInsets.fromLTRB(
                22,
                16,
                22,
                40,
              ),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [
                  // ================= HEADER =================

                  Row(
                    children: [
                      // BACK BUTTON
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },

                        child: Container(
                          height: 56,
                          width: 56,

                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius.circular(
                              20,
                            ),

                            gradient: LinearGradient(
                              colors: [
                                Colors.white
                                    .withOpacity(0.08),
                                Colors.white
                                    .withOpacity(0.03),
                              ],
                            ),

                            border: Border.all(
                              color: Colors.white10,
                            ),
                          ),

                          child: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),

                      const SizedBox(width: 18),

                      // TITLE CENTERED
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.center,

                          children: [
                            const Text(
                              "Portofolio",

                              textAlign: TextAlign.center,

                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 34,
                                fontWeight:
                                    FontWeight.w900,
                                letterSpacing: -1,
                              ),
                            ),

                            const SizedBox(height: 6),

                            Text(
                              "Vos créations premium sécurisées",

                              textAlign: TextAlign.center,

                              style: TextStyle(
                                color: Colors.white
                                    .withOpacity(0.65),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 18),

                      // SEARCH
                      GestureDetector(
                        onTap: () {
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(
                            SnackBar(
                              backgroundColor: primary,

                              behavior:
                                  SnackBarBehavior
                                      .floating,

                              shape:
                                  RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(
                                  18,
                                ),
                              ),

                              content: const Text(
                                "Recherche ouverte ✨",

                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),
                            ),
                          );
                        },

                        child: Container(
                          height: 56,
                          width: 56,

                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius.circular(
                              20,
                            ),

                            gradient: LinearGradient(
                              colors: [
                                Colors.white
                                    .withOpacity(0.08),
                                Colors.white
                                    .withOpacity(0.03),
                              ],
                            ),

                            border: Border.all(
                              color: Colors.white10,
                            ),
                          ),

                          child: const Icon(
                            Icons.search_rounded,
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

                  // ================= HERO CARD =================

                  Container(
                    width: double.infinity,

                    padding: const EdgeInsets.all(28),

                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(36),

                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,

                        colors: [
                          primary.withOpacity(0.22),
                          secondary.withOpacity(0.12),
                          Colors.white.withOpacity(0.04),
                        ],
                      ),

                      border: Border.all(
                        color: Colors.white12,
                      ),

                      boxShadow: [
                        BoxShadow(
                          color:
                              primary.withOpacity(0.16),
                          blurRadius: 40,
                          spreadRadius: 2,
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,

                          children: [
                            Container(
                              padding:
                                  const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 10,
                              ),

                              decoration: BoxDecoration(
                                color: Colors.white10,
                                borderRadius:
                                    BorderRadius.circular(
                                  30,
                                ),
                              ),

                              child: const Row(
                                children: [
                                  Icon(
                                    Icons.workspace_premium,
                                    color: Colors.white,
                                    size: 18,
                                  ),

                                  SizedBox(width: 8),

                                  Text(
                                    "Portofolio Premium",

                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight:
                                          FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Container(
                              padding:
                                  const EdgeInsets.all(12),

                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white10,
                              ),

                              child: const Icon(
                                Icons.auto_awesome_rounded,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 28),

                        const Text(
                          "24",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 62,
                            fontWeight: FontWeight.w900,
                            height: 1,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          "Créations numériques protégées sur blockchain",

                          style: TextStyle(
                            color:
                                Colors.white.withOpacity(
                              0.70,
                            ),

                            height: 1.5,
                          ),
                        ),

                        const SizedBox(height: 24),

                        ClipRRect(
                          borderRadius:
                              BorderRadius.circular(20),

                          child: LinearProgressIndicator(
                            value: 0.92,
                            minHeight: 10,

                            backgroundColor:
                                Colors.white12,

                            valueColor:
                                const AlwaysStoppedAnimation(
                              primary,
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        Text(
                          "92% du portofolio certifié",

                          style: TextStyle(
                            color:
                                Colors.white.withOpacity(
                              0.65,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                      .animate()
                      .fade(duration: 700.ms)
                      .slideY(begin: 0.2),

                  const SizedBox(height: 32),

                  // ================= STATS =================

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,

                    physics:
                        const BouncingScrollPhysics(),

                    child: Row(
                      children: [
                        statCard(
                          "24",
                          "Créations",
                          Icons.folder_rounded,
                          primary,
                        ),

                        const SizedBox(width: 16),

                        statCard(
                          "98%",
                          "Sécurité",
                          Icons.security_rounded,
                          secondary,
                        ),

                        const SizedBox(width: 16),

                        statCard(
                          "12",
                          "Certifiés",
                          Icons.verified_rounded,
                          Colors.orange,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 38),

                  // ================= TITLE =================

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,

                    children: [
                      const Text(
                        "Créations récentes",

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "Voir tout",

                        style: TextStyle(
                          color:
                              primary.withOpacity(0.9),

                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // ================= LIST =================

                  ListView.builder(
                    shrinkWrap: true,

                    physics:
                        const NeverScrollableScrollPhysics(),

                    itemCount: portfolio.length,

                    itemBuilder: (_, index) {
                      final item = portfolio[index];

                      return GestureDetector(
                        onTap: () {
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(
                            SnackBar(
                              backgroundColor:
                                  item["color"],

                              behavior:
                                  SnackBarBehavior
                                      .floating,

                              shape:
                                  RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(
                                  18,
                                ),
                              ),

                              content: Text(
                                "${item["title"]} ouvert ✨",

                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),
                            ),
                          );
                        },

                        child: Container(
                          margin:
                              const EdgeInsets.only(
                            bottom: 20,
                          ),

                          padding:
                              const EdgeInsets.all(22),

                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius.circular(
                              32,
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
                              color: Colors.white10,
                            ),
                          ),

                          child: Row(
                            children: [
                              // ICON
                              Container(
                                height: 74,
                                width: 74,

                                decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.circular(
                                    24,
                                  ),

                                  color:
                                      item["color"]
                                          .withOpacity(
                                    0.15,
                                  ),
                                ),

                                child: Icon(
                                  item["icon"],

                                  color: item["color"],
                                  size: 38,
                                ),
                              ),

                              const SizedBox(width: 18),

                              // CONTENT
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment
                                          .start,

                                  children: [
                                    Text(
                                      item["title"],

                                      style:
                                          const TextStyle(
                                        color:
                                            Colors.white,

                                        fontSize: 18,

                                        fontWeight:
                                            FontWeight
                                                .bold,
                                      ),
                                    ),

                                    const SizedBox(
                                        height: 10),

                                    Row(
                                      children: [
                                        Icon(
                                          Icons
                                              .calendar_month_rounded,

                                          color:
                                              Colors.white54,

                                          size: 16,
                                        ),

                                        const SizedBox(
                                            width: 6),

                                        Text(
                                          item["date"],

                                          style:
                                              TextStyle(
                                            color: Colors
                                                .white
                                                .withOpacity(
                                              0.6,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),

                                    const SizedBox(
                                        height: 12),

                                    Container(
                                      padding:
                                          const EdgeInsets.symmetric(
                                        horizontal: 14,
                                        vertical: 8,
                                      ),

                                      decoration:
                                          BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(
                                          30,
                                        ),

                                        color:
                                            item["color"]
                                                .withOpacity(
                                          0.14,
                                        ),
                                      ),

                                      child: Text(
                                        item["type"],

                                        style: TextStyle(
                                          color:
                                              item["color"],

                                          fontWeight:
                                              FontWeight
                                                  .bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(width: 10),

                              // ACTION
                              Container(
                                padding:
                                    const EdgeInsets.all(
                                  14,
                                ),

                                decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.circular(
                                    18,
                                  ),

                                  color: Colors.white
                                      .withOpacity(0.05),
                                ),

                                child: const Icon(
                                  Icons
                                      .arrow_forward_ios_rounded,

                                  color: Colors.white54,
                                  size: 18,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                          .animate()
                          .fade(duration: 600.ms)
                          .slideY(begin: 0.15);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget statCard(
    String value,
    String title,
    IconData icon,
    Color color,
  ) {
    return Container(
      width: 120,

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        borderRadius:
            BorderRadius.circular(28),

        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.08),
            Colors.white.withOpacity(0.03),
          ],
        ),

        border: Border.all(
          color: Colors.white10,
        ),

        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.14),
            blurRadius: 24,
            spreadRadius: 1,
          ),
        ],
      ),

      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(
              shape: BoxShape.circle,

              color: color.withOpacity(0.15),
            ),

            child: Icon(
              icon,
              color: color,
            ),
          ),

          const SizedBox(height: 14),

          Text(
            value,

            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w900,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            title,

            textAlign: TextAlign.center,

            style: TextStyle(
              color:
                  Colors.white.withOpacity(0.65),

              fontSize: 12,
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