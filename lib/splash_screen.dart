import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:quiz_application/gen/assets.gen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image(image: AssetImage(Assets.images.quiz.path), height: 64),
              SizedBox(height: 32),
              SpinKitFadingCube(
                color: const Color.fromARGB(255, 84, 13, 126),
                size: 32.0,
              )
            ],
          ),
        ),
      ),
    );
  }
}
