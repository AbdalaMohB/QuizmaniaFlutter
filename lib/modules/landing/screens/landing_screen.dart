import 'package:flutter/material.dart';
import 'package:intro_proj/modules/category/screens/category_screen.dart';
import 'package:intro_proj/modules/login/screens/login_screen.dart';
import 'package:intro_proj/modules/splash/screens/splash_screen.dart';
import 'package:intro_proj/services/firebase_auth_service.dart';

class LandingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseAuthService.getAuthStream(),
      builder: (c, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return SplashScreen();
        } else if (snapshot.hasData) {
          FirebaseAuthService.user = snapshot.data;
          return CategoryScreen();
        } else {
          return LoginScreen();
        }
      },
    );
  }
}
