import 'package:flutter/cupertino.dart';

import '../../modules/splash/layout/home_layout.dart';
import '../../modules/splash/pages/splash_view.dart';

abstract class AppRoutes {

  static Map<String, WidgetBuilder> routes ={
  SplashView.routeName:(context)=>SplashView(),
  HomeLayout.routeName: (context)=> HomeLayout()
};
}