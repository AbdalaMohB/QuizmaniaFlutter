import 'package:flutter/material.dart';
import 'package:intro_proj/modules/category/screens/category_screen.dart';
import 'package:intro_proj/modules/landing/screens/landing_screen.dart';
import 'package:intro_proj/modules/login/screens/login_screen.dart';
import 'package:intro_proj/modules/quiz/screens/quiz_screen.dart';
import 'package:intro_proj/modules/splash/screens/splash_screen.dart';
import "app_route_names.dart";

abstract class AppRoutes {
  static Map<String, Widget Function(BuildContext c)> routes = {
    AppRouteNames.initRouteName: (context) => LandingScreen(),
    AppRouteNames.splash: (context) => SplashScreen(),
    AppRouteNames.login: (context) => LoginScreen(),
    AppRouteNames.category: (context) => CategoryScreen(),
    AppRouteNames.quiz: (context) => QuizScreen(),
  };
}
