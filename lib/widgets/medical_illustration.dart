import 'package:flutter/material.dart';
import '../models/app_colors.dart';

class MedicalIllustration extends StatelessWidget {
  const MedicalIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SizedBox(
      height: 192,
      width: 192,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Animated pulse background
          Container(
            height: 192,
            width: 192,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colorScheme.primary.withOpacity(0.05),
              boxShadow: [
                BoxShadow(
                  color: colorScheme.primary.withOpacity(0.05),
                  blurRadius: 60,
                  spreadRadius: 30,
                ),
              ],
            ),
          ),
          // Medical icon
          Container(
            height: 128,
            width: 128,
            decoration: BoxDecoration(
              color: colorScheme.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.heart_broken,
              size: 72,
              color: colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}