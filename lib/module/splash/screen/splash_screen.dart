import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mark_app/module/splash/controller/splash_controller.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final SplashController splashController = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    splashController.openScreen();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child:  Text("WELCOME"),
      ),
    );
  }
}
