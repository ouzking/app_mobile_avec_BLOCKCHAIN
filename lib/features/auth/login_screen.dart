import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../navigation/bottom_navbar.dart';
import 'register_screen.dart';
import 'forgot_password_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
            bottom: -120,
            left: -80,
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

              padding: const EdgeInsets.all(24),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  const SizedBox(height: 30),

                  // LOGO
                  Center(
                    child: Container(

                      height: 110,
                      width: 110,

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
                            spreadRadius: 5,
                          ),
                        ],
                      ),

                      child: const Icon(
                        Icons.verified_rounded,
                        color: Colors.white,
                        size: 52,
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
                    "Connexion",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 40,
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
                    "Bienvenue sur CreateurProof.\nAccédez à votre espace sécurisé et gérez vos créations numériques.",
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

                  // FORM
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

                        premiumInput(
                          icon: Icons.email,
                          hint: "Adresse email",
                        ),

                        const SizedBox(height: 22),

                        premiumInput(
                          icon: Icons.lock,
                          hint: "Mot de passe",
                          obscure: true,
                        ),

                        const SizedBox(height: 18),

                        Align(
                          alignment:
                              Alignment.centerRight,

                          child: GestureDetector(

                            onTap: () {

  Navigator.push(
    context,

    MaterialPageRoute(
      builder: (_) =>
          const ForgotPasswordScreen(),
    ),
  );
},

                            child: Text(
                              "Mot de passe oublié ?",
                              style: TextStyle(
                                color: primary
                                    .withOpacity(
                                  0.9,
                                ),

                                fontWeight:
                                    FontWeight.w600,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 34),

                        // LOGIN BUTTON
                        GestureDetector(

                          onTap: () {

                            Navigator.pushReplacement(
                              context,

                              MaterialPageRoute(
                                builder: (_) =>
                                    const BottomNavbar(),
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
                                    "Connexion",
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
                                    Icons
                                        .arrow_forward_rounded,
                                    color: Colors
                                        .white,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )

                            .animate()
                            .fade(duration: 900.ms)
                            .slideY(begin: 0.2),
                      ],
                    ),
                  )

                      .animate()
                      .fade(duration: 700.ms)
                      .scale(
                        begin:
                            const Offset(0.96, 0.96),
                      ),

                  const SizedBox(height: 34),

                  // REGISTER
                  Center(
                    child: GestureDetector(

                      onTap: () {

                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder: (_) =>
                                const RegisterScreen(),
                          ),
                        );
                      },

                      child: RichText(

                        text: TextSpan(

                          children: [

                            TextSpan(
                              text:
                                  "Vous n'avez pas de compte ? ",
                              style: TextStyle(
                                color: Colors
                                    .white
                                    .withOpacity(
                                  0.72,
                                ),

                                fontSize: 15,
                              ),
                            ),

                            const TextSpan(
                              text:
                                  "Créer un compte",
                              style: TextStyle(
                                color: primary,
                                fontSize: 16,
                                fontWeight:
                                    FontWeight
                                        .bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )

                      .animate()
                      .fade(duration: 1000.ms),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget premiumInput({
    required IconData icon,
    required String hint,
    bool obscure = false,
  }) {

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

        obscureText: obscure,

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

          prefixIcon: Icon(
            icon,
            color: primary,
          ),

          hintText: hint,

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