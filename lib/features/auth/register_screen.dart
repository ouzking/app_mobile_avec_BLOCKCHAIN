import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/constants/app_texts.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_textfield.dart';

import '../auth/login_screen.dart';
import '../home/home_screen.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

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
            top: -100,
            right: -80,
            child: glowCircle(
              primary.withOpacity(0.16),
              260,
            ),
          ),

          Positioned(
            bottom: -120,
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

              physics:
                  const BouncingScrollPhysics(),

              padding: const EdgeInsets.all(24),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  const SizedBox(height: 20),

                  // BACK BUTTON
                  GestureDetector(

                    onTap: () {

                      Navigator.pop(context);
                    },

                    child: Container(

                      padding:
                          const EdgeInsets.all(14),

                      decoration: BoxDecoration(

                        color: Colors.white
                            .withOpacity(0.06),

                        borderRadius:
                            BorderRadius.circular(
                          18,
                        ),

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

                  const SizedBox(height: 35),

                  // TITLE
                  const Text(
                    "Créer un compte",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 38,
                      fontWeight:
                          FontWeight.bold,
                      letterSpacing: -1,
                    ),
                  )

                      .animate()
                      .fade(duration: 600.ms)
                      .slideY(begin: 0.2),

                  const SizedBox(height: 14),

                  Text(
                    "Créez votre identité numérique sécurisée et protégez vos créations avec une certification moderne.",
                    style: TextStyle(
                      color: Colors.white
                          .withOpacity(0.72),
                      fontSize: 15,
                      height: 1.6,
                    ),
                  )

                      .animate()
                      .fade(duration: 700.ms),

                  const SizedBox(height: 40),

                  // FORM CONTAINER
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
                          icon: Icons.person,
                          hint:
                              AppTexts.fullName,
                        ),

                        const SizedBox(height: 20),

                        premiumInput(
                          icon: Icons.email,
                          hint:
                              AppTexts.email,
                        ),

                        const SizedBox(height: 20),

                        premiumInput(
                          icon: Icons.lock,
                          hint:
                              AppTexts.password,
                          obscure: true,
                        ),

                        const SizedBox(height: 20),

                        premiumInput(
                          icon:
                              Icons.lock_outline,
                          hint: AppTexts
                              .confirmPassword,
                          obscure: true,
                        ),

                        const SizedBox(height: 34),

                        // BUTTON
                        GestureDetector(

                          onTap: () {

                            Navigator.pushReplacement(
                              context,

                              MaterialPageRoute(
                                builder: (_) =>
                                    const HomeScreen(),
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
                                  spreadRadius: 1,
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
                                    "Créer un compte",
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
                            .fade(duration: 800.ms)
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

                  // LOGIN REDIRECTION
                  Center(
                    child: GestureDetector(

                      onTap: () {

                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder: (_) =>
                                const LoginScreen(),
                          ),
                        );
                      },

                      child: RichText(

                        text: TextSpan(

                          children: [

                            TextSpan(
                              text:
                                  "Vous avez déjà un compte ? ",
                              style: TextStyle(
                                color: Colors
                                    .white
                                    .withOpacity(
                                  0.7,
                                ),

                                fontSize: 15,
                              ),
                            ),

                            const TextSpan(
                              text:
                                  "Connexion",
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
                      .fade(duration: 900.ms),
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