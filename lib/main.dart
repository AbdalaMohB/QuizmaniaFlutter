import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '/core/app_route_names.dart';
import '/core/app_routes.dart';
import 'localization/app_translations.dart';
import '/modules/category/provider/category_provider.dart';
import '/modules/login/providers/login_provider.dart';
import '/modules/quiz/providers/quiz_provider.dart';
import '/services/localization_service.dart';
import '/services/hive_service.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveService.instance.init();
  Get.lazyPut(() {
    return LocalizationService();
  }, fenix: true);

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const App());
}

class _AppState extends State<App> {
  @override
  Widget build(BuildContext context) {
    //return MaterialApp(home: TaskScreen());
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) {
            return CategoryProvider();
          },
        ),
        ChangeNotifierProvider(
          create: (context) {
            return QuizProvider();
          },
        ),
        ChangeNotifierProvider(
          create: (context) {
            return LoginProvider();
          },
        ),
      ],
      child: GetMaterialApp(
        routes: AppRoutes.routes,
        initialRoute: AppRouteNames.initRouteName,
        translations: AppTranslations(),
      ),
    );
  }
}

class App extends StatefulWidget {
  const App({super.key});
  @override
  State<StatefulWidget> createState() {
    return _AppState();
  }
}
