import 'package:countries_app/screens/regions_screen.dart';
import 'package:flutter/material.dart';
import 'package:splash_view/source/presentation/presentation.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SplashView(
        done: Done(const RegionsScreen()),
        logo: Image.asset("assets/images/splash.png"),
        title: const Text(
          "Explore continents \n       and countries",
          style: TextStyle(
            color: Colors.blueGrey,
            fontFamily: "Stickers",
            fontSize: 30,
          ),
        ),
        bottomLoading: true,
        loadingIndicator: LinearProgressIndicator(
          color: Colors.amber,
          backgroundColor: Colors.black,
          minHeight: 4,
        ),
      ),
    );
  }
}
