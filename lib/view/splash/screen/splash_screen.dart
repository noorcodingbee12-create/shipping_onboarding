import 'dart:async';
import 'package:flutter/material.dart';
import 'package:review1/core/res/color_managers.dart';
import 'package:review1/core/res/utils.dart';

import '../../../core/res/font_size_managers.dart';
import '../../on_boarding/screen/onbourding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  _startDelay() {
    _timer = Timer(const Duration(seconds: 3), _nextStep);
  }

  _nextStep() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const OnbourdingScreen()),
    );
  }

  @override
  void initState() {
    super.initState();
    _startDelay();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.primary,
      body: Center(
        child: Row(
      ش    mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              Utils.appName,
              style:  TextStyle(
                color: Colors.white,
                fontSize: FontSizeManager.f35,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}