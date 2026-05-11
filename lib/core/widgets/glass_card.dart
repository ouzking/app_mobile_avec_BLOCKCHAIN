import 'dart:ui';

import 'package:flutter/material.dart';

class GlassCard extends StatelessWidget {

  final Widget child;
  final double height;

  const GlassCard({
    super.key,
    required this.child,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {

    return ClipRRect(

      borderRadius: BorderRadius.circular(30),

      child: BackdropFilter(

        filter: ImageFilter.blur(
          sigmaX: 20,
          sigmaY: 20,
        ),

        child: Container(

          width: double.infinity,
          height: height,

          decoration: BoxDecoration(

            borderRadius:
                BorderRadius.circular(30),

            color: Colors.white.withOpacity(0.08),

            border: Border.all(
              color: Colors.white.withOpacity(0.12),
              width: 1.5,
            ),

            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [

                Colors.white.withOpacity(0.12),

                Colors.white.withOpacity(0.04),
              ],
            ),

            boxShadow: [

              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),

          child: child,
        ),
      ),
    );
  }
}
