import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';

class CertificateScreen extends StatelessWidget {
  const CertificateScreen({super.key});

  static const Color primary =
      Color(0xFF00D2A0);

  static const Color secondary =
      Color(0xFF3B82F6);

  static const Color dark =
      Color(0xFF020617);

  @override
  Widget build(BuildContext context) {

    /// 🔥 SUPPRIME LES BANDES JAUNES DEBUG
    ErrorWidget.builder =
        (FlutterErrorDetails details) {
      return const SizedBox();
    };

    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.edgeToEdge,
    );

    return AnnotatedRegion<
        SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness:
            Brightness.light,
        systemNavigationBarColor:
            Colors.transparent,
        systemNavigationBarIconBrightness:
            Brightness.light,
      ),

      child: Scaffold(
        backgroundColor: dark,

        resizeToAvoidBottomInset: false,

        body: Stack(
          children: [

            /// ================= BACKGROUND =================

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

            /// ================= GLOW EFFECTS =================

            Positioned(
              top: -140,
              right: -100,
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

            Positioned(
              top: 280,
              left: -100,
              child: glowCircle(
                Colors.purple.withOpacity(
                  0.10,
                ),
                260,
              ),
            ),

            BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: 120,
                sigmaY: 120,
              ),

              child: Container(
                color: Colors.black
                    .withOpacity(0.03),
              ),
            ),

            /// ================= CONTENT =================

            SafeArea(
              child: SingleChildScrollView(

                physics:
                    const BouncingScrollPhysics(),

                padding:
                    const EdgeInsets.all(22),

                child: Column(
                  children: [

                    /// ================= TOP BAR =================

                    Row(
                      children: [

                        GestureDetector(

                          onTap: () {
                            Navigator.pop(
                              context,
                            );
                          },

                          child: premiumIcon(
                            Icons
                                .arrow_back_ios_new_rounded,
                          ),
                        ),

                        const Spacer(),

                        const Text(
                          "Certificat",

                          style: TextStyle(
                            color:
                                Colors.white,

                            fontSize: 30,

                            fontWeight:
                                FontWeight
                                    .w900,

                            letterSpacing:
                                -1,
                          ),
                        ),

                        const Spacer(),

                        GestureDetector(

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
                                    20,
                                  ),
                                ),

                                content:
                                    const Text(
                                  "Lien du certificat partagé ✨",

                                  style:
                                      TextStyle(
                                    color: Colors
                                        .white,

                                    fontWeight:
                                        FontWeight
                                            .bold,
                                  ),
                                ),
                              ),
                            );
                          },

                          child: premiumIcon(
                            Icons.share,
                          ),
                        ),
                      ],
                    )

                        .animate()
                        .fade(duration: 500.ms)
                        .slideY(begin: -0.2),

                    const SizedBox(height: 30),

                    /// ================= CERTIFICATE CARD =================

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

                        gradient: LinearGradient(
                          begin:
                              Alignment.topLeft,
                          end: Alignment
                              .bottomRight,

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

                        border: Border.all(
                          color:
                              Colors.white12,
                        ),

                        boxShadow: [

                          BoxShadow(
                            color: primary
                                .withOpacity(
                              0.12,
                            ),

                            blurRadius: 40,
                            spreadRadius: 2,
                          ),
                        ],
                      ),

                      child: Column(
                        children: [

                          /// VERIFIED ICON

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
                                    0.30,
                                  ),

                                  blurRadius: 35,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),

                            child: const Icon(
                              Icons
                                  .verified_rounded,

                              color:
                                  Colors.white,

                              size: 86,
                            ),
                          )

                              .animate()
                              .scale(
                                duration:
                                    800.ms,

                                begin:
                                    const Offset(
                                  0.6,
                                  0.6,
                                ),

                                curve: Curves
                                    .elasticOut,
                              ),

                          const SizedBox(
                              height: 30),

                          /// TITLE

                          ShaderMask(

                            shaderCallback:
                                (bounds) {

                              return const LinearGradient(
                                colors: [

                                  Colors.white,

                                  Color(
                                    0xFFB7FFF1,
                                  ),

                                  Color(
                                    0xFFA7DBFF,
                                  ),
                                ],
                              ).createShader(
                                bounds,
                              );
                            },

                            child: const Text(
                              "CERTIFICAT\nBLOCKCHAIN",

                              textAlign:
                                  TextAlign.center,

                              style: TextStyle(
                                color:
                                    Colors.white,

                                fontSize: 32,

                                fontWeight:
                                    FontWeight
                                        .w900,

                                height: 1.1,

                                letterSpacing:
                                    -1,
                              ),
                            ),
                          )

                              .animate()
                              .fade(
                                duration:
                                    700.ms,
                              ),

                          const SizedBox(
                              height: 18),

                          Text(
                            "Document numérique premium sécurisé et authentifié par CreateurProof.",

                            textAlign:
                                TextAlign.center,

                            style: TextStyle(
                              color: Colors.white
                                  .withOpacity(
                                0.70,
                              ),

                              fontSize: 15,

                              height: 1.7,
                            ),
                          ),

                          const SizedBox(
                              height: 35),

                          /// INFO CARDS

                          certificateItem(
                            icon:
                                Icons.person,
                            title:
                                "Créateur",
                            value:
                                "Ousmane",
                            color:
                                primary,
                          ),

                          certificateItem(
                            icon: Icons
                                .calendar_today_rounded,
                            title: "Date",
                            value:
                                "10 Mai 2026",
                            color:
                                Colors.orange,
                          ),

                          certificateItem(
                            icon:
                                Icons.lock,
                            title: "Hash",
                            value:
                                "0x8A45FBC92D...",
                            color:
                                secondary,
                          ),

                          certificateItem(
                            icon: Icons
                                .verified_user_rounded,
                            title:
                                "Statut",
                            value:
                                "Authentifié",
                            color:
                                Colors.green,
                          ),

                          const SizedBox(
                              height: 18),

                          /// QR CARD

                          Container(

                            width:
                                double.infinity,

                            padding:
                                const EdgeInsets
                                    .all(22),

                            decoration:
                                BoxDecoration(

                              borderRadius:
                                  BorderRadius
                                      .circular(
                                28,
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

                            child: Column(
                              children: [

                                Container(

                                  padding:
                                      const EdgeInsets
                                          .all(18),

                                  decoration:
                                      BoxDecoration(

                                    borderRadius:
                                        BorderRadius
                                            .circular(
                                      24,
                                    ),

                                    gradient:
                                        LinearGradient(
                                      colors: [

                                        Colors.white
                                            .withOpacity(
                                          0.10,
                                        ),

                                        Colors.white
                                            .withOpacity(
                                          0.04,
                                        ),
                                      ],
                                    ),
                                  ),

                                  child:
                                      const Icon(
                                    Icons.qr_code_2,

                                    color: Colors
                                        .white,

                                    size: 90,
                                  ),
                                ),

                                const SizedBox(
                                    height:
                                        14),

                                Text(
                                  "QR de vérification sécurisé",

                                  style:
                                      TextStyle(
                                    color: Colors
                                        .white
                                        .withOpacity(
                                      0.65,
                                    ),

                                    fontSize:
                                        14,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(
                              height: 32),

                          /// DOWNLOAD BUTTON

                          GestureDetector(

                            onTap: () {

                              ScaffoldMessenger
                                  .of(context)
                                  .showSnackBar(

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

                                  content:
                                      const Text(
                                    "Téléchargement du PDF lancé ✨",

                                    style:
                                        TextStyle(
                                      color: Colors
                                          .white,

                                      fontWeight:
                                          FontWeight
                                              .bold,
                                    ),
                                  ),
                                ),
                              );
                            },

                            child:
                                Container(

                              width:
                                  double.infinity,

                              height: 70,

                              decoration:
                                  BoxDecoration(

                                borderRadius:
                                    BorderRadius
                                        .circular(
                                  26,
                                ),

                                gradient:
                                    const LinearGradient(
                                  begin:
                                      Alignment
                                          .topLeft,

                                  end:
                                      Alignment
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

                                    blurRadius:
                                        35,

                                    spreadRadius:
                                        2,

                                    offset:
                                        const Offset(
                                      0,
                                      15,
                                    ),
                                  ),
                                ],
                              ),

                              child:
                                  const Row(
                                mainAxisAlignment:
                                    MainAxisAlignment
                                        .center,

                                children: [

                                  Icon(
                                    Icons
                                        .download_rounded,

                                    color: Colors
                                        .white,
                                  ),

                                  SizedBox(
                                      width:
                                          12),

                                  Text(
                                    "Télécharger le PDF",

                                    style:
                                        TextStyle(
                                      color: Colors
                                          .white,

                                      fontSize:
                                          18,

                                      fontWeight:
                                          FontWeight
                                              .bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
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
                            0.95,
                            0.95,
                          ),
                        ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget premiumIcon(
    IconData icon,
  ) {

    return Container(

      padding:
          const EdgeInsets.all(14),

      decoration: BoxDecoration(

        borderRadius:
            BorderRadius.circular(
          18,
        ),

        color:
            Colors.white.withOpacity(
          0.06,
        ),

        border: Border.all(
          color: Colors.white12,
        ),
      ),

      child: Icon(
        icon,
        color: Colors.white,
        size: 20,
      ),
    );
  }

  Widget certificateItem({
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
            const EdgeInsets.all(
          20,
        ),

        decoration: BoxDecoration(

          borderRadius:
              BorderRadius.circular(
            26,
          ),

          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end:
                Alignment.bottomRight,

            colors: [

              Colors.white
                  .withOpacity(
                0.06,
              ),

              Colors.white
                  .withOpacity(
                0.03,
              ),
            ],
          ),

          border: Border.all(
            color: Colors.white10,
          ),
        ),

        child: Row(
          children: [

            Container(

              padding:
                  const EdgeInsets.all(
                14,
              ),

              decoration:
                  BoxDecoration(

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

                    overflow:
                        TextOverflow
                            .ellipsis,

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