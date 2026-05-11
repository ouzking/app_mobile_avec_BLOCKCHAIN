import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../certificate/certificate_screen.dart';
import '../portofolio/portofolio_screen.dart';
import '../upload/upload_screen.dart';
import '../verification/verification_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color primary = Color(0xFF00D2A0);
  static const Color secondary = Color(0xFF3B82F6);
  static const Color background = Color(0xFF020617);
  static const Color cardColor = Color(0xFF0F172A);

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: background,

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

          Positioned(
            top: -100,
            right: -60,
            child: premiumGlow(
              primary.withOpacity(0.18),
              280,
            ),
          ),

          Positioned(
            bottom: -120,
            left: -60,
            child: premiumGlow(
              secondary.withOpacity(0.16),
              260,
            ),
          ),

          BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 90,
              sigmaY: 90,
            ),
            child: Container(
              color: Colors.black.withOpacity(
                0.05,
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

                      Column(
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                        children: [

                          Text(
                            "Bonjour 👋",
                            style: TextStyle(
                              color: Colors.white
                                  .withOpacity(0.7),
                              fontSize: 15,
                            ),
                          ),

                          const SizedBox(height: 6),

                          const Text(
                            "Ousmane",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 34,
                              fontWeight:
                                  FontWeight.bold,
                              letterSpacing: -1,
                            ),
                          ),
                        ],
                      ),

                      Row(
                        children: [

                          topButton(
                            Icons.search_rounded,
                          ),

                          const SizedBox(width: 14),

                          topButton(
                            Icons.notifications,
                          ),
                        ],
                      ),
                    ],
                  )

                      .animate()
                      .fade(duration: 600.ms)
                      .slideY(begin: -0.2),

                  const SizedBox(height: 35),

                  // HERO CARD
                  Container(

                    width: double.infinity,

                    padding:
                        const EdgeInsets.all(28),

                    decoration: BoxDecoration(

                      borderRadius:
                          BorderRadius.circular(
                        36,
                      ),

                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end:
                            Alignment.bottomRight,
                        colors: [

                          const Color(0xFF111827),

                          primary.withOpacity(
                            0.16,
                          ),

                          const Color(0xFF0F172A),
                        ],
                      ),

                      border: Border.all(
                        color: Colors.white
                            .withOpacity(0.08),
                      ),

                      boxShadow: [

                        BoxShadow(
                          color: primary
                              .withOpacity(0.14),
                          blurRadius: 40,
                          spreadRadius: 4,
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,

                          children: [

                            Container(
                              padding:
                                  const EdgeInsets
                                      .symmetric(
                                horizontal: 16,
                                vertical: 10,
                              ),

                              decoration:
                                  BoxDecoration(
                                borderRadius:
                                    BorderRadius
                                        .circular(
                                  30,
                                ),

                                color: Colors
                                    .white
                                    .withOpacity(
                                  0.08,
                                ),
                              ),

                              child: const Row(
                                children: [

                                  Icon(
                                    Icons
                                        .verified_rounded,
                                    color:
                                        primary,
                                    size: 18,
                                  ),

                                  SizedBox(
                                      width: 8),

                                  Text(
                                    "Blockchain Active",
                                    style:
                                        TextStyle(
                                      color: Colors
                                          .white,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Container(
                              padding:
                                  const EdgeInsets
                                      .all(14),

                              decoration:
                                  BoxDecoration(
                                shape:
                                    BoxShape.circle,

                                color: Colors
                                    .white
                                    .withOpacity(
                                  0.08,
                                ),
                              ),

                              child: const Icon(
                                Icons
                                    .arrow_forward_ios_rounded,
                                color:
                                    Colors.white,
                                size: 18,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 34),

                        Text(
                          "Créations protégées",
                          style: TextStyle(
                            color: Colors.white
                                .withOpacity(0.72),
                            fontSize: 16,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Row(
                          crossAxisAlignment:
                              CrossAxisAlignment.end,

                          children: [

                            const Text(
                              "12",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 82,
                                fontWeight:
                                    FontWeight.bold,
                                height: 1,
                              ),
                            ),

                            const SizedBox(width: 14),

                            Padding(
                              padding:
                                  const EdgeInsets
                                      .only(
                                bottom: 14,
                              ),

                              child: Container(
                                padding:
                                    const EdgeInsets
                                        .symmetric(
                                  horizontal: 14,
                                  vertical: 8,
                                ),

                                decoration:
                                    BoxDecoration(
                                  borderRadius:
                                      BorderRadius
                                          .circular(
                                    30,
                                  ),

                                  color: Colors
                                      .green
                                      .withOpacity(
                                    0.18,
                                  ),
                                ),

                                child: const Row(
                                  children: [

                                    Icon(
                                      Icons
                                          .trending_up,
                                      color: Colors
                                          .green,
                                      size: 18,
                                    ),

                                    SizedBox(
                                        width: 6),

                                    Text(
                                      "+24%",
                                      style:
                                          TextStyle(
                                        color: Colors
                                            .green,
                                        fontWeight:
                                            FontWeight
                                                .bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 24),

                        ClipRRect(
                          borderRadius:
                              BorderRadius.circular(
                            30,
                          ),

                          child:
                              const LinearProgressIndicator(
                            value: 0.78,
                            minHeight: 10,
                            backgroundColor:
                                Colors.white12,
                            valueColor:
                                AlwaysStoppedAnimation(
                              primary,
                            ),
                          ),
                        ),

                        const SizedBox(height: 14),

                        Text(
                          "78% du portofolio sécurisé",
                          style: TextStyle(
                            color: Colors.white
                                .withOpacity(0.72),
                          ),
                        ),
                      ],
                    ),
                  )

                      .animate()
                      .fade(duration: 700.ms)
                      .slideY(begin: 0.3),

                  const SizedBox(height: 38),

                  // TITLE
                  const Text(
                    "Actions rapides",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 22),

                  // GRID
                  GridView.count(

                    physics:
                        const NeverScrollableScrollPhysics(),

                    shrinkWrap: true,

                    crossAxisCount: 2,

                    crossAxisSpacing: 18,

                    mainAxisSpacing: 18,

                    childAspectRatio: 1.02,

                    children: [

                      premiumCard(
                        context,
                        icon:
                            Icons.upload_rounded,
                        title: "Déposer",
                        subtitle:
                            "Ajouter une œuvre",
                        color: primary,
                        page:
                            const UploadScreen(),
                      ),

                      premiumCard(
                        context,
                        icon: Icons
                            .verified_rounded,
                        title: "Vérifier",
                        subtitle:
                            "Authentifier",
                        color: Colors.blue,
                        page:
                            const VerificationScreen(),
                      ),

                      premiumCard(
                        context,
                        icon: Icons
                            .folder_open_rounded,
                        title: "Portofolio",
                        subtitle:
                            "Voir les dépôts",
                        color: Colors.orange,
                        page:
                            const PortfolioScreen(),
                      ),

                      premiumCard(
                        context,
                        icon:
                            Icons.picture_as_pdf,
                        title: "Certificats",
                        subtitle:
                            "Télécharger",
                        color: Colors.purple,
                        page:
                            const CertificateScreen(),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  // ACTIVITY
                  const Text(
                    "Activité récente",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  activityCard(),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget topButton(IconData icon) {

    return Container(

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(

        borderRadius:
            BorderRadius.circular(18),

        color: Colors.white.withOpacity(
          0.07,
        ),

        border: Border.all(
          color: Colors.white12,
        ),
      ),

      child: Icon(
        icon,
        color: Colors.white,
      ),
    );
  }

  Widget premiumCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required Widget page,
  }) {

    return GestureDetector(

      onTap: () {

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => page,
          ),
        );
      },

      child: AnimatedContainer(

        duration:
            const Duration(milliseconds: 250),

        padding: const EdgeInsets.all(22),

        decoration: BoxDecoration(

          borderRadius:
              BorderRadius.circular(32),

          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [

              cardColor,

              color.withOpacity(0.08),
            ],
          ),

          border: Border.all(
            color: Colors.white
                .withOpacity(0.08),
          ),

          boxShadow: [

            BoxShadow(
              color: color.withOpacity(0.10),
              blurRadius: 24,
              spreadRadius: 2,
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            Container(
              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: color.withOpacity(0.14),

                borderRadius:
                    BorderRadius.circular(
                  22,
                ),
              ),

              child: Icon(
                icon,
                color: color,
                size: 34,
              ),
            ),

            const Spacer(),

            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 21,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              subtitle,
              style: TextStyle(
                color: Colors.white
                    .withOpacity(0.72),
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    )
        .animate()
        .fade(duration: 500.ms)
        .scale(
          begin: const Offset(0.94, 0.94),
        );
  }

  Widget activityCard() {

    return Container(

      padding: const EdgeInsets.all(22),

      decoration: BoxDecoration(

        borderRadius:
            BorderRadius.circular(32),

        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [

            const Color(0xFF111827),

            Colors.white.withOpacity(0.03),
          ],
        ),

        border: Border.all(
          color: Colors.white12,
        ),
      ),

      child: Row(
        children: [

          Container(
            padding: const EdgeInsets.all(16),

            decoration: BoxDecoration(
              color: Colors.green
                  .withOpacity(0.14),

              borderRadius:
                  BorderRadius.circular(22),
            ),

            child: const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 34,
            ),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                const Text(
                  "Affiche_Event_2026.png",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  "Certificat généré avec succès",
                  style: TextStyle(
                    color: Colors.white
                        .withOpacity(0.72),
                  ),
                ),
              ],
            ),
          ),

          Text(
            "2 min",
            style: TextStyle(
              color:
                  Colors.white.withOpacity(
                0.6,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget premiumGlow(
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