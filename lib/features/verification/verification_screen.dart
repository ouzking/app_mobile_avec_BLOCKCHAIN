import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';

class VerificationScreen extends StatelessWidget {
  const VerificationScreen({super.key});

  static const Color primary =
      Color(0xFF00D2A0);

  static const Color secondary =
      Color(0xFF3B82F6);

  static const Color accent =
      Color(0xFF8B5CF6);

  static const Color dark =
      Color(0xFF020617);

  @override
  Widget build(BuildContext context) {
    // SUPPRIME LES BANDES JAUNES
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.edgeToEdge,
    );

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness:
            Brightness.light,
        systemNavigationBarColor:
            Colors.transparent,
        systemNavigationBarIconBrightness:
            Brightness.light,
        systemNavigationBarDividerColor:
            Colors.transparent,
      ),
    );

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,

      resizeToAvoidBottomInset: false,

      backgroundColor: dark,

      body: Container(
        width: double.infinity,
        height: double.infinity,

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

        child: Stack(
          children: [
            // ================= GLOW EFFECTS =================

            Positioned(
              top: -160,
              right: -120,
              child: glowCircle(
                primary.withOpacity(0.18),
                360,
              ),
            ),

            Positioned(
              bottom: -140,
              left: -100,
              child: glowCircle(
                secondary.withOpacity(0.14),
                320,
              ),
            ),

            Positioned(
              top: 260,
              left: -90,
              child: glowCircle(
                accent.withOpacity(0.10),
                240,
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

            // ================= CONTENT =================

            SafeArea(
              bottom: false,

              child: SingleChildScrollView(
                physics:
                    const BouncingScrollPhysics(),

                padding:
                    const EdgeInsets.fromLTRB(
                  22,
                  18,
                  22,
                  40,
                ),

                child: Column(
                  children: [
                    // ================= TOP BAR =================

                    Row(
                      children: [
                        premiumIconButton(
                          icon:
                              Icons
                                  .arrow_back_ios_new_rounded,
                          onTap: () {
                            Navigator.pop(
                              context,
                            );
                          },
                        ),

                        const Spacer(),

                        const Text(
                          "Vérification",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight:
                                FontWeight.w900,
                            letterSpacing: -1,
                          ),
                        ),

                        const Spacer(),

                        premiumIconButton(
                          icon: Icons.qr_code,
                          onTap: () {},
                        ),
                      ],
                    )

                        .animate()
                        .fade(duration: 500.ms)
                        .slideY(begin: -0.2),

                    const SizedBox(height: 35),

                    // ================= MAIN CARD =================

                    Container(
                      width: double.infinity,

                      padding:
                          const EdgeInsets.all(
                        28,
                      ),

                      decoration: BoxDecoration(
                        borderRadius:
                            BorderRadius.circular(
                          42,
                        ),

                        gradient:
                            LinearGradient(
                          begin:
                              Alignment.topLeft,
                          end:
                              Alignment.bottomRight,

                          colors: [
                            Colors.white
                                .withOpacity(
                              0.09,
                            ),
                            Colors.white
                                .withOpacity(
                              0.03,
                            ),
                          ],
                        ),

                        border: Border.all(
                          color:
                              Colors.white10,
                        ),

                        boxShadow: [
                          BoxShadow(
                            color: primary
                                .withOpacity(
                              0.16,
                            ),
                            blurRadius: 50,
                            spreadRadius: 2,
                          ),
                        ],
                      ),

                      child: Column(
                        children: [
                          // ================= VERIFIED ICON =================

                          Container(
                            padding:
                                const EdgeInsets
                                    .all(28),

                            decoration:
                                BoxDecoration(
                              shape:
                                  BoxShape.circle,

                              gradient:
                                  LinearGradient(
                                begin:
                                    Alignment
                                        .topLeft,
                                end:
                                    Alignment
                                        .bottomRight,

                                colors: [
                                  primary
                                      .withOpacity(
                                    0.30,
                                  ),
                                  secondary
                                      .withOpacity(
                                    0.20,
                                  ),
                                ],
                              ),

                              boxShadow: [
                                BoxShadow(
                                  color: primary
                                      .withOpacity(
                                    0.35,
                                  ),
                                  blurRadius: 40,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),

                            child: const Icon(
                              Icons
                                  .verified_rounded,
                              size: 92,
                              color:
                                  Colors.white,
                            ),
                          )

                              .animate()
                              .scale(
                                duration:
                                    800.ms,
                                curve: Curves
                                    .elasticOut,
                                begin:
                                    const Offset(
                                  0.7,
                                  0.7,
                                ),
                              ),

                          const SizedBox(
                              height: 34),

                          // ================= TITLE =================

                          ShaderMask(
                            shaderCallback:
                                (bounds) {
                              return const LinearGradient(
                                colors: [
                                  Colors.white,
                                  Color(
                                    0xFFB8FFF0,
                                  ),
                                  Color(
                                    0xFFAAD7FF,
                                  ),
                                ],
                              ).createShader(
                                bounds,
                              );
                            },

                            child: const Text(
                              "ŒUVRE\nAUTHENTIFIÉE",

                              textAlign:
                                  TextAlign
                                      .center,

                              style: TextStyle(
                                color:
                                    Colors.white,

                                fontSize: 34,

                                fontWeight:
                                    FontWeight
                                        .w900,

                                height: 1.05,

                                letterSpacing:
                                    -1.5,
                              ),
                            ),
                          )

                              .animate()
                              .fade(
                                duration:
                                    700.ms,
                              )
                              .slideY(
                                begin: 0.2,
                              ),

                          const SizedBox(
                              height: 18),

                          Text(
                            "Cette œuvre est officiellement enregistrée et protégée par la technologie blockchain sécurisée de CreateurProof.",

                            textAlign:
                                TextAlign.center,

                            style: TextStyle(
                              color: Colors.white
                                  .withOpacity(
                                0.68,
                              ),

                              fontSize: 15,

                              height: 1.7,
                            ),
                          )

                              .animate()
                              .fade(
                                duration:
                                    900.ms,
                              ),

                          const SizedBox(
                              height: 36),

                          // ================= STATUS BADGE =================

                          Container(
                            padding:
                                const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 12,
                            ),

                            decoration:
                                BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(
                                40,
                              ),

                              color: primary
                                  .withOpacity(
                                0.14,
                              ),

                              border: Border.all(
                                color: primary
                                    .withOpacity(
                                  0.30,
                                ),
                              ),
                            ),

                            child: Row(
                              mainAxisSize:
                                  MainAxisSize
                                      .min,

                              children: [
                                Container(
                                  width: 10,
                                  height: 10,

                                  decoration:
                                      const BoxDecoration(
                                    shape:
                                        BoxShape
                                            .circle,
                                    color:
                                        primary,
                                  ),
                                ),

                                const SizedBox(
                                    width: 10),

                                const Text(
                                  "Protection Blockchain Active",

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

                          const SizedBox(
                              height: 34),

                          // ================= INFOS =================

                          verificationInfo(
                            icon:
                                Icons.security,
                            title:
                                "Sécurité Blockchain",
                            value:
                                "Protection Active",
                            color: primary,
                          ),

                          verificationInfo(
                            icon: Icons.lock,
                            title:
                                "Hash de sécurité",
                            value:
                                "0x8A45FBC92D...",
                            color: secondary,
                          ),

                          verificationInfo(
                            icon:
                                Icons.calendar_month_rounded,
                            title:
                                "Date d’enregistrement",
                            value:
                                "06 Mai 2026",
                            color:
                                Colors.orange,
                          ),

                          verificationInfo(
                            icon:
                                Icons.verified_user_rounded,
                            title:
                                "Statut légal",
                            value:
                                "Certifié",
                            color:
                                Colors.greenAccent,
                          ),

                          const SizedBox(
                              height: 32),

                          // ================= QR CARD =================

                          Container(
                            width:
                                double.infinity,

                            padding:
                                const EdgeInsets
                                    .all(24),

                            decoration:
                                BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(
                                30,
                              ),

                              color: Colors.white
                                  .withOpacity(
                                0.04,
                              ),

                              border: Border.all(
                                color:
                                    Colors.white10,
                              ),
                            ),

                            child: Column(
                              children: [
                                Container(
                                  padding:
                                      const EdgeInsets
                                          .all(20),

                                  decoration:
                                      BoxDecoration(
                                    borderRadius:
                                        BorderRadius.circular(
                                      24,
                                    ),

                                    gradient:
                                        LinearGradient(
                                      colors: [
                                        Colors.white
                                            .withOpacity(
                                          0.08,
                                        ),
                                        Colors.white
                                            .withOpacity(
                                          0.03,
                                        ),
                                      ],
                                    ),
                                  ),

                                  child: const Icon(
                                    Icons.qr_code_2,
                                    size: 100,
                                    color: Colors
                                        .white,
                                  ),
                                ),

                                const SizedBox(
                                    height: 18),

                                Text(
                                  "QR sécurisé pour vérification instantanée",

                                  textAlign:
                                      TextAlign
                                          .center,

                                  style:
                                      TextStyle(
                                    color: Colors
                                        .white
                                        .withOpacity(
                                      0.65,
                                    ),

                                    height: 1.6,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(
                              height: 34),

                          // ================= BUTTONS =================

                          Row(
                            children: [
                              Expanded(
                                child:
                                    premiumButton(
                                  icon:
                                      Icons.share_rounded,
                                  text:
                                      "Partager",
                                  color:
                                      secondary,
                                  onTap: () {},
                                ),
                              ),

                              const SizedBox(
                                  width: 16),

                              Expanded(
                                child:
                                    premiumButton(
                                  icon: Icons
                                      .download_rounded,
                                  text:
                                      "Télécharger",
                                  color:
                                      primary,
                                  onTap: () {},
                                ),
                              ),
                            ],
                          )
                              .animate()
                              .fade(
                                duration:
                                    1000.ms,
                              )
                              .slideY(
                                begin: 0.2,
                              ),
                        ],
                      ),
                    )

                        .animate()
                        .fade(duration: 700.ms)
                        .scale(
                          begin:
                              const Offset(
                            0.96,
                            0.96,
                          ),
                        ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= INFO CARD =================

  Widget verificationInfo({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Padding(
      padding:
          const EdgeInsets.only(
        bottom: 18,
      ),

      child: Container(
        padding:
            const EdgeInsets.all(20),

        decoration: BoxDecoration(
          borderRadius:
              BorderRadius.circular(
            26,
          ),

          color: Colors.white
              .withOpacity(0.04),

          border: Border.all(
            color: Colors.white10,
          ),
        ),

        child: Row(
          children: [
            Container(
              padding:
                  const EdgeInsets.all(
                15,
              ),

              decoration: BoxDecoration(
                borderRadius:
                    BorderRadius.circular(
                  18,
                ),

                color:
                    color.withOpacity(
                  0.14,
                ),
              ),

              child: Icon(
                icon,
                color: color,
                size: 24,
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

                    style: TextStyle(
                      color: Colors
                          .white
                          .withOpacity(
                        0.55,
                      ),

                      fontSize: 13,
                    ),
                  ),

                  const SizedBox(
                      height: 6),

                  Text(
                    value,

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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= BUTTON =================

  Widget premiumButton({
    required IconData icon,
    required String text,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        height: 64,

        decoration: BoxDecoration(
          borderRadius:
              BorderRadius.circular(
            24,
          ),

          gradient: LinearGradient(
            colors: [
              color,
              color.withOpacity(
                0.72,
              ),
            ],
          ),

          boxShadow: [
            BoxShadow(
              color:
                  color.withOpacity(
                0.35,
              ),

              blurRadius: 30,
              spreadRadius: 1,
            ),
          ],
        ),

        child: Row(
          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [
            Icon(
              icon,
              color: Colors.white,
            ),

            const SizedBox(width: 10),

            Text(
              text,

              style: const TextStyle(
                color: Colors.white,

                fontSize: 16,

                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= ICON BUTTON =================

  Widget premiumIconButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        padding:
            const EdgeInsets.all(
          14,
        ),

        decoration: BoxDecoration(
          borderRadius:
              BorderRadius.circular(
            20,
          ),

          color: Colors.white
              .withOpacity(0.06),

          border: Border.all(
            color: Colors.white10,
          ),
        ),

        child: Icon(
          icon,
          color: Colors.white,
          size: 20,
        ),
      ),
    );
  }

  // ================= GLOW =================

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