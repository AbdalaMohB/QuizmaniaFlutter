import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:html_unescape/html_unescape_small.dart';
import 'package:intro_proj/components/app_radiobutton.dart';
import 'package:intro_proj/components/auto_expanded.dart';
import 'package:intro_proj/components/custom_app_bar.dart';
import 'package:intro_proj/localization/locale_keys.dart';
import 'package:intro_proj/main.dart';
import 'package:intro_proj/models/question_model.dart';
import 'package:intro_proj/modules/quiz/providers/quiz_provider.dart';
import 'package:intro_proj/modules/quiz/repositroy/quiz_repo.dart';
import 'package:intro_proj/resources/app_colors.dart';
import 'package:intro_proj/services/size_service.dart';
import 'package:provider/provider.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  Widget _successfulBody(QuizProvider value, BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 30),
          child: Text(
            "Question ${value.currentQuestion + 1}: ${HtmlUnescape().convert(value.questions[value.currentQuestion].question ?? "")}",
            textAlign: TextAlign.center,
            style: GoogleFonts.roboto(fontSize: 21),
          ),
        ),
        AppRadioList(
          isForgetful: true,
          isEnabled: value.enabled,
          initialValue: value.chosenAnswer,
          onChanged: (v) {
            value.forgetRadio(v);
          },
          labels: value.answersView[value.answered],
          highlightColor: value.highlight,
          trailing: value.answered == 1
              ? value.getTrailingWithResult(
                  correctIndex: value.correctAnswer,
                  count: 4,
                )
              : [],
        ),
        expandedHorizontal(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: MaterialButton(
            onPressed: () {
              if (value.chosenAnswer != 0) {
                value.onClick(context);
              }
            },
            color: AppColors.highlights,
            child: value.answered != 0
                ? Icon(Icons.arrow_right_alt, size: 30)
                : Text("Submit"),
          ),
        ),
      ],
    );
  }

  Widget _body() {
    return Consumer<QuizProvider>(
      builder: (context, value, child) {
        if (value.isloading) {
          return child!;
        }
        if (value.errorMessage != null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error, size: 50, color: AppColors.error),
                Text(
                  value.errorMessage ?? "",
                  style: GoogleFonts.roboto(
                    color: AppColors.error,
                    fontSize: 27,
                  ),
                ),
              ],
            ),
          );
        } else if (value.questions.isEmpty || value.isOver) {
          return Center();
        } else {
          return _successfulBody(value, context);
        }
      },
      child: Center(child: CircularProgressIndicator()),
    );
  }

  @override
  Widget build(BuildContext context) {
    int categoryIndex = (ModalRoute.of(context)!.settings.arguments) as int;
    context.read<QuizProvider>().getQuestions(categoryIndex);
    return Scaffold(
      appBar: getCustomAppBar(color: AppColors.primaryBg),
      backgroundColor: AppColors.primaryBg,
      body: _body(),
    );
  }
}
