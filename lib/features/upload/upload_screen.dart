import 'dart:ui';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class UploadScreen extends StatelessWidget {
  const UploadScreen({super.key});

  static const Color primary = Color(0xFF00D2A0);
  static const Color secondary = Color(0xFF3B82F6);
  static const Color background = Color(0xFF020617);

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
            top: -120,
            right: -80,
            child: glowCircle(
              primary.withOpacity(0.16),
              280,
            ),
          ),

          Positioned(
            bottom: -100,
            left: -70,
            child: glowCircle(
              secondary.withOpacity(0.14),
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
                0.04,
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
                    children: [

                      GestureDetector(

                        onTap: () {

                          Navigator.pop(context);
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
                                    .circular(18),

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
                            Icons
                                .arrow_back_ios_new,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),

                      const Spacer(),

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
                              .withOpacity(0.06),

                          border: Border.all(
                            color: Colors.white12,
                          ),
                        ),

                        child: const Row(
                          children: [

                            Icon(
                              Icons.security,
                              color: primary,
                              size: 18,
                            ),

                            SizedBox(width: 8),

                            Text(
                              "Protection Active",
                              style: TextStyle(
                                color:
                                    Colors.white,
                                fontWeight:
                                    FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )

                      .animate()
                      .fade(duration: 500.ms)
                      .slideY(begin: -0.2),

                  const SizedBox(height: 40),

                  // TITLE
                  const Text(
                    "Déposer une œuvre",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 38,
                      fontWeight:
                          FontWeight.bold,
                      letterSpacing: -1,
                    ),
                  )

                      .animate()
                      .fade(duration: 700.ms)
                      .slideY(begin: 0.2),

                  const SizedBox(height: 12),

                  Text(
                    "Importez et sécurisez vos créations numériques avec certification blockchain avancée.",
                    style: TextStyle(
                      color: Colors.white
                          .withOpacity(0.72),
                      fontSize: 15,
                      height: 1.6,
                    ),
                  )

                      .animate()
                      .fade(duration: 800.ms),

                  const SizedBox(height: 40),

                  // UPLOAD AREA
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
                            "Sélecteur de fichier ouvert ✨",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    },

                    child: DottedBorder(

                      color: primary,

                      strokeWidth: 2,

                      dashPattern: const [
                        10,
                        6,
                      ],

                      radius:
                          const Radius.circular(
                        36,
                      ),

                      borderType:
                          BorderType.RRect,

                      child: Container(

                        width: double.infinity,
                        height: 340,

                        decoration: BoxDecoration(

                          borderRadius:
                              BorderRadius.circular(
                            36,
                          ),

                          gradient: LinearGradient(
                            begin:
                                Alignment.topLeft,
                            end: Alignment
                                .bottomRight,
                            colors: [

                              Colors.white
                                  .withOpacity(
                                0.07,
                              ),

                              Colors.white
                                  .withOpacity(
                                0.03,
                              ),
                            ],
                          ),

                          border: Border.all(
                            color: Colors.white
                                .withOpacity(
                              0.08,
                            ),
                          ),
                        ),

                        child: Column(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .center,

                          children: [

                            Container(

                              padding:
                                  const EdgeInsets
                                      .all(26),

                              decoration:
                                  BoxDecoration(

                                shape:
                                    BoxShape.circle,

                                gradient:
                                    LinearGradient(
                                  colors: [

                                    primary
                                        .withOpacity(
                                      0.25,
                                    ),

                                    secondary
                                        .withOpacity(
                                      0.18,
                                    ),
                                  ],
                                ),
                              ),

                              child: const Icon(
                                Icons
                                    .cloud_upload_rounded,
                                color:
                                    Colors.white,
                                size: 74,
                              ),
                            ),

                            const SizedBox(
                                height: 30),

                            const Text(
                              "Importer votre création",
                              style: TextStyle(
                                color:
                                    Colors.white,
                                fontSize: 24,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),

                            const SizedBox(
                                height: 12),

                            Text(
                              "PNG • JPG • MP4 • PDF • AI",
                              style: TextStyle(
                                color: Colors.white
                                    .withOpacity(
                                  0.65,
                                ),

                                fontSize: 15,
                              ),
                            ),

                            const SizedBox(
                                height: 28),

                            Container(

                              padding:
                                  const EdgeInsets
                                      .symmetric(
                                horizontal: 22,
                                vertical: 12,
                              ),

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

                              child: const Row(
                                mainAxisSize:
                                    MainAxisSize.min,

                                children: [

                                  Icon(
                                    Icons.add,
                                    color:
                                        Colors.white,
                                  ),

                                  SizedBox(width: 10),

                                  Text(
                                    "Choisir un fichier",
                                    style:
                                        TextStyle(
                                      color: Colors
                                          .white,
                                      fontWeight:
                                          FontWeight
                                              .bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )

                      .animate()
                      .fade(duration: 900.ms)
                      .scale(
                        begin:
                            const Offset(0.95, 0.95),
                      ),

                  const SizedBox(height: 34),

                  // STATS
                  Row(
                    children: [

                      Expanded(
                        child: infoCard(
                          icon:
                              Icons.verified_user,
                          title: "Blockchain",
                          value: "Active",
                          color: primary,
                        ),
                      ),

                      const SizedBox(width: 18),

                      Expanded(
                        child: infoCard(
                          icon: Icons.lock,
                          title: "Hash",
                          value: "SHA-256",
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  Row(
                    children: [

                      Expanded(
                        child: infoCard(
                          icon:
                              Icons.speed_rounded,
                          title: "Vitesse",
                          value: "Ultra Fast",
                          color: Colors.blue,
                        ),
                      ),

                      const SizedBox(width: 18),

                      Expanded(
                        child: infoCard(
                          icon:
                              Icons.workspace_premium,
                          title: "Niveau",
                          value: "Premium",
                          color: Colors.purple,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  // BUTTON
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
                            "Certificat généré avec succès ✨",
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

                      width: double.infinity,
                      height: 68,

                      decoration: BoxDecoration(

                        borderRadius:
                            BorderRadius.circular(
                          24,
                        ),

                        gradient:
                            const LinearGradient(
                          colors: [

                            primary,

                            secondary,
                          ],
                        ),

                        boxShadow: [

                          BoxShadow(
                            color: primary
                                .withOpacity(0.35),
                            blurRadius: 30,
                            spreadRadius: 2,
                          ),
                        ],
                      ),

                      child: const Center(
                        child: Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .center,

                          children: [

                            Icon(
                              Icons
                                  .verified_rounded,
                              color: Colors.white,
                            ),

                            SizedBox(width: 12),

                            Text(
                              "Générer le certificat",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )

                      .animate()
                      .fade(duration: 1000.ms)
                      .slideY(begin: 0.2),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget infoCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {

    return Container(

      padding: const EdgeInsets.all(22),

      decoration: BoxDecoration(

        borderRadius:
            BorderRadius.circular(30),

        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [

            Colors.white.withOpacity(0.06),

            Colors.white.withOpacity(0.03),
          ],
        ),

        border: Border.all(
          color: Colors.white12,
        ),
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Container(
            padding: const EdgeInsets.all(14),

            decoration: BoxDecoration(
              color: color.withOpacity(0.14),

              borderRadius:
                  BorderRadius.circular(18),
            ),

            child: Icon(
              icon,
              color: color,
            ),
          ),

          const SizedBox(height: 20),

          Text(
            title,
            style: TextStyle(
              color:
                  Colors.white.withOpacity(
                0.65,
              ),
            ),
          ),

          const SizedBox(height: 8),

          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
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