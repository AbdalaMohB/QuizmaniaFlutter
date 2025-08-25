import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intro_proj/components/app_radiobutton.dart';
import 'package:intro_proj/components/auto_expanded.dart';
import 'package:intro_proj/components/custom_app_bar.dart';
import 'package:intro_proj/components/text_field.dart';
import 'package:intro_proj/core/app_route_names.dart';
import 'package:intro_proj/core/app_validation.dart';
import 'package:intro_proj/localization/locale_keys.dart';
import 'package:intro_proj/modules/category/screens/category_screen.dart';
import 'package:intro_proj/modules/login/providers/login_provider.dart';
import 'package:intro_proj/resources/app_colors.dart';
import 'package:intro_proj/services/size_service.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  void _errorDialog(Exception e, BuildContext context) {
    Dialog d = Dialog(
      child: SizedBox(
        width: SizeService.getWidthPercentage(context, percentage: 0.4),
        height: SizeService.getWidthPercentage(context, percentage: 0.6),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(15),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error, size: 50, color: AppColors.error),
                Text(
                  e.toString(),
                  style: GoogleFonts.roboto(
                    color: AppColors.error,
                    fontSize: 27,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    showDialog(context: context, builder: (v) => d);
  }

  Widget _bodySuccess(BuildContext context, LoginProvider provider) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Form(
        key: provider.globalKey,
        child: Container(
          color: AppColors.primaryBg,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: SizeService.getWidthPercentage(
                  context,
                  percentage: 0.7,
                ),
                width: SizeService.getWidthPercentage(context, percentage: 0.5),
                child: Image.asset("assets/images/quiz.webp", fit: BoxFit.fill),
              ),
              if (!provider.isRegistered)
                TaskFormField.basic(
                  title: LocaleKeys.userName.tr,
                  maxLines: 1,
                  controller: provider.nameController,
                  prefixIcon: const Icon(Icons.person),
                  value: LocaleKeys.userNameHint.tr,
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  validator: AppValidation.validateUsername,
                  borderColor: AppColors.primaryFg,
                ),
              TaskFormField.basic(
                title: LocaleKeys.email.tr,
                maxLines: 1,
                controller: provider.emailController,
                prefixIcon: const Icon(Icons.mail),
                value: "###@email.com",
                padding: const EdgeInsets.symmetric(horizontal: 15),
                validator: AppValidation.validateEmail,
                borderColor: AppColors.primaryFg,
              ),
              TaskFormField.password(
                title: LocaleKeys.password.tr,
                maxLines: 1,
                controller: provider.passwordController,
                prefixIcon: const Icon(Icons.lock),
                value: "",
                padding: const EdgeInsets.symmetric(horizontal: 15),
                validator: AppValidation.validatePassword,
                borderColor: AppColors.primaryFg,
              ),

              Padding(
                padding: EdgeInsets.all(15),
                child: Row(
                  children: [
                    Text(
                      "${provider.isRegistered ? LocaleKeys.registerQuestionPartOne.tr : LocaleKeys.loginQuestionPart1.tr}",
                    ),
                    GestureDetector(
                      onTap: () async {
                        provider.toggleRegistrationStatus();
                        await Future.delayed(Duration(milliseconds: 90));
                        provider.globalKey.currentState!.validate();
                      },
                      child: Text(
                        "${provider.isRegistered ? LocaleKeys.registerQuestionPartTwo.tr : LocaleKeys.loginQuestionPart2.tr}",
                        style: GoogleFonts.roboto(color: AppColors.primaryFg),
                      ),
                    ),
                  ],
                ),
              ),

              expandedHorizontal(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: MaterialButton(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),

                  onPressed: () {
                    provider.submitForm(context);
                  },
                  color: AppColors.highlights,
                  child: Text(
                    "${provider.isRegistered ? LocaleKeys.login.tr : LocaleKeys.register.tr}",
                    style: GoogleFonts.roboto(color: AppColors.primaryText),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _body() {
    return Consumer<LoginProvider>(
      builder: (context, value, _) {
        if (value.isSuccessful) {
          return _bodySuccess(context, value);
        } else {
          return Center(child: Text("IDK man"));
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    context.read<LoginProvider>().init();
    return Scaffold(
      backgroundColor: AppColors.primaryBg,
      appBar: getCustomAppBarLocalization(),
      body: _body(),
    );
  }
}
