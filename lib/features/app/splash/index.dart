import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/style/repo.dart';

import 'controller.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SplashPageController());

    return Scaffold(
      backgroundColor: StyleRepo.green,
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF6BC287),
              StyleRepo.green,
            ],
          ),
        ),
        child: Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 1500),
            curve: Curves.easeOutBack,
            builder: (context, value, child) {
              return Transform.scale(
                scale: value,
                child: Opacity(
                  opacity: value.clamp(0.0, 1.0), 
                  child: child,
                ),
              );
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.all_inclusive_rounded, 
                  size: 90,
                  color: StyleRepo.white,
                ),
                const SizedBox(height: 20),
                Text(
                  'Focusify',
                  style: TextStyle(
                    fontSize: StyleRepo.h1 * 1.8,
                    fontWeight: FontWeight.w900,
                    color: StyleRepo.white,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}