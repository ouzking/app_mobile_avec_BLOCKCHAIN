import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../features/home/home_screen.dart';
import '../features/upload/upload_screen.dart';
import '../features/portofolio/portofolio_screen.dart';
import '../features/profile/profile_screen.dart';

class BottomNavbar extends StatefulWidget {
  const BottomNavbar({super.key});

  @override
  State<BottomNavbar> createState() =>
      _BottomNavbarState();
}

class _BottomNavbarState
    extends State<BottomNavbar> {

  int currentIndex = 0;

  final List<Widget> pages = [

    const HomeScreen(),

    const UploadScreen(),

    const PortfolioScreen(),

    const ProfileScreen(),
  ];

  final List<IconData> icons = [

    Icons.home_rounded,

    Icons.cloud_upload_rounded,

    Icons.grid_view_rounded,

    Icons.person_rounded,
  ];

  final List<String> labels = [

    "Accueil",

    "Dépôt",

    "Portfolio",

    "Profil",
  ];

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

      extendBody: true,

      body: AnimatedSwitcher(

        duration: const Duration(
          milliseconds: 500,
        ),

        switchInCurve:
            Curves.easeOutQuart,

        switchOutCurve:
            Curves.easeInQuart,

        child: pages[currentIndex],
      ),

      bottomNavigationBar: Padding(

        padding: const EdgeInsets.only(
          left: 18,
          right: 18,
          bottom: 22,
        ),

        child: ClipRRect(

          borderRadius:
              BorderRadius.circular(
            34,
          ),

          child: BackdropFilter(

            filter: ImageFilter.blur(
              sigmaX: 20,
              sigmaY: 20,
            ),

            child: Container(

              height: 88,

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
                        .withOpacity(0.10),

                    Colors.white
                        .withOpacity(0.04),
                  ],
                ),

                border: Border.all(
                  color: Colors.white12,
                ),

                boxShadow: [

                  BoxShadow(
                    color: primary
                        .withOpacity(0.12),
                    blurRadius: 30,
                    spreadRadius: 2,
                    offset:
                        const Offset(0, 15),
                  ),
                ],
              ),

              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment
                        .spaceAround,

                children: List.generate(
                  icons.length,
                  (index) {

                    final bool isSelected =
                        currentIndex ==
                            index;

                    return GestureDetector(

                      onTap: () {

                        setState(() {

                          currentIndex =
                              index;
                        });
                      },

                      child: AnimatedContainer(

                        duration:
                            const Duration(
                          milliseconds: 350,
                        ),

                        curve:
                            Curves.easeOutExpo,

                        padding:
                            const EdgeInsets
                                .symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),

                        decoration:
                            BoxDecoration(

                          borderRadius:
                              BorderRadius
                                  .circular(
                            24,
                          ),

                          gradient:
                              isSelected

                                  ? const LinearGradient(
                                      colors: [

                                        primary,

                                        secondary,
                                      ],
                                    )

                                  : null,

                          color:
                              isSelected

                                  ? null

                                  : Colors
                                      .transparent,

                          boxShadow:
                              isSelected

                                  ? [

                                      BoxShadow(
                                        color: primary
                                            .withOpacity(
                                          0.35,
                                        ),

                                        blurRadius:
                                            25,

                                        spreadRadius:
                                            1,
                                      ),
                                    ]

                                  : [],
                        ),

                        child: Row(
                          children: [

                            Icon(
                              icons[index],

                              color:
                                  isSelected

                                      ? Colors
                                          .white

                                      : Colors
                                          .white54,

                              size: 26,
                            ),

                            AnimatedSize(

                              duration:
                                  const Duration(
                                milliseconds:
                                    250,
                              ),

                              curve:
                                  Curves.easeOut,

                              child:
                                  isSelected

                                      ? Row(
                                          children: [

                                            const SizedBox(
                                              width:
                                                  10,
                                            ),

                                            Text(
                                              labels[
                                                  index],

                                              style:
                                                  const TextStyle(
                                                color:
                                                    Colors.white,

                                                fontWeight:
                                                    FontWeight.bold,

                                                fontSize:
                                                    15,
                                              ),
                                            ),
                                          ],
                                        )

                                      : const SizedBox(),
                            ),
                          ],
                        ),
                      )

                          .animate(
                            target:
                                isSelected
                                    ? 1
                                    : 0,
                          )

                          .scale(
                            begin:
                                const Offset(
                              0.92,
                              0.92,
                            ),

                            end:
                                const Offset(
                              1,
                              1,
                            ),
                          ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}