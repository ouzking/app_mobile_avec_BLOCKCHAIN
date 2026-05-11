import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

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
            right: -70,
            child: glowCircle(
              primary.withOpacity(0.16),
              280,
            ),
          ),

          Positioned(
            bottom: -100,
            left: -60,
            child: glowCircle(
              secondary.withOpacity(0.14),
              240,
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

              padding: const EdgeInsets.all(24),

              physics:
                  const BouncingScrollPhysics(),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  const SizedBox(height: 10),

                  // BACK BUTTON
                  GestureDetector(

                    onTap: () {

                      Navigator.pop(context);
                    },

                    child: Container(

                      padding:
                          const EdgeInsets.all(14),

                      decoration: BoxDecoration(

                        borderRadius:
                            BorderRadius.circular(
                          18,
                        ),

                        color: Colors.white
                            .withOpacity(0.06),

                        border: Border.all(
                          color: Colors.white12,
                        ),
                      ),

                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  )

                      .animate()
                      .fade(duration: 500.ms)
                      .slideX(begin: -0.2),

                  const SizedBox(height: 40),

                  // ICON
                  Center(
                    child: Container(

                      height: 120,
                      width: 120,

                      decoration: BoxDecoration(

                        shape: BoxShape.circle,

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
                            blurRadius: 40,
                            spreadRadius: 4,
                          ),
                        ],
                      ),

                      child: const Icon(
                        Icons.lock_reset_rounded,
                        color: Colors.white,
                        size: 58,
                      ),
                    ),
                  )

                      .animate()
                      .fade(duration: 700.ms)
                      .scale(
                        begin:
                            const Offset(0.7, 0.7),
                      ),

                  const SizedBox(height: 40),

                  // TITLE
                  const Text(
                    "Mot de passe oublié",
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

                  const SizedBox(height: 14),

                  Text(
                    "Entrez votre adresse email pour recevoir un lien sécurisé de réinitialisation.",
                    style: TextStyle(
                      color: Colors.white
                          .withOpacity(0.72),
                      fontSize: 15,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // CARD
                  Container(

                    padding:
                        const EdgeInsets.all(26),

                    decoration: BoxDecoration(

                      borderRadius:
                          BorderRadius.circular(
                        34,
                      ),

                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end:
                            Alignment.bottomRight,
                        colors: [

                          Colors.white
                              .withOpacity(0.07),

                          Colors.white
                              .withOpacity(0.03),
                        ],
                      ),

                      border: Border.all(
                        color: Colors.white
                            .withOpacity(0.08),
                      ),

                      boxShadow: [

                        BoxShadow(
                          color: primary
                              .withOpacity(0.08),
                          blurRadius: 30,
                          spreadRadius: 2,
                        ),
                      ],
                    ),

                    child: Column(
                      children: [

                        premiumInput(),

                        const SizedBox(height: 30),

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
                                  "Lien envoyé avec succès ✨",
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

                            width: double.infinity,
                            height: 64,

                            decoration:
                                BoxDecoration(

                              borderRadius:
                                  BorderRadius
                                      .circular(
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
                                      .withOpacity(
                                    0.35,
                                  ),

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

                                  Text(
                                    "Envoyer le lien",
                                    style:
                                        TextStyle(
                                      color: Colors
                                          .white,
                                      fontSize: 18,
                                      fontWeight:
                                          FontWeight
                                              .bold,
                                    ),
                                  ),

                                  SizedBox(width: 12),

                                  Icon(
                                    Icons.send_rounded,
                                    color: Colors
                                        .white,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )

                      .animate()
                      .fade(duration: 800.ms)
                      .scale(
                        begin:
                            const Offset(0.96, 0.96),
                      ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget premiumInput() {

    return Container(

      decoration: BoxDecoration(

        borderRadius:
            BorderRadius.circular(22),

        color: Colors.white.withOpacity(
          0.05,
        ),

        border: Border.all(
          color: Colors.white12,
        ),
      ),

      child: TextField(

        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
        ),

        decoration: InputDecoration(

          border: InputBorder.none,

          contentPadding:
              const EdgeInsets.symmetric(
            vertical: 22,
          ),

          prefixIcon: const Icon(
            Icons.email,
            color: primary,
          ),

          hintText: "Adresse email",

          hintStyle: TextStyle(
            color: Colors.white
                .withOpacity(0.45),
          ),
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