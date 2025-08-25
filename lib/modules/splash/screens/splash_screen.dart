import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intro_proj/components/custom_app_bar.dart';
import 'package:intro_proj/core/app_route_names.dart';
import 'package:intro_proj/resources/app_colors.dart';
import 'package:intro_proj/services/size_service.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: getCustomAppBar(),
      backgroundColor: AppColors.primaryBg,
      body: Column(
        children: [
          Center(
            child: SizedBox(
              height: SizeService.getWidthPercentage(context, percentage: 1.6),
              width: SizeService.getWidthPercentage(context, percentage: 1),
              child: Image.asset("assets/images/quiz.webp", fit: BoxFit.fill),
            ),
          ),
        ],
      ),
    );
  }
}
