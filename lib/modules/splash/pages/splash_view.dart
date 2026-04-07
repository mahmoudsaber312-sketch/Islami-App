import 'dart:async';

import 'package:flutter/material.dart';
import 'package:islami_app/modules/splash/layout/home_layout.dart';

import '../../../core/gen/assets.gen.dart';

class SplashView extends StatefulWidget {
  static const String routeName = "/";

  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 2), () {
      Navigator.pushNamedAndRemoveUntil(
        context, HomeLayout.routeName, (route) => false,);
    },);
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Assets.images.islamiLogo.image(height: 200, width: 200),
      ),
    );
  }
}
