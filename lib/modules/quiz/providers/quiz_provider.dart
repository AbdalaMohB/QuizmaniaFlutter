import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:html_unescape/html_unescape.dart';
import 'package:intro_proj/localization/locale_keys.dart';
import 'package:intro_proj/models/question_model.dart';
import 'package:intro_proj/modules/quiz/repositroy/quiz_repo.dart';
import 'package:intro_proj/resources/app_colors.dart';
import 'package:intro_proj/services/firebase_auth_service.dart';
import 'package:intro_proj/services/firestore_service.dart';
import 'package:intro_proj/services/size_service.dart';

class QuizProvider with ChangeNotifier {
  late int currentQuestion;
  late int chosenAnswer;
  late int answered;
  late Color highlight;
  late bool enabled;
  late QuizRepo _repo;
  late bool isloading;
  late List<Results> questions;
  late List<String> answers;
  final List<List<Widget>> answersView = [[], []];
  late int correctAnswer;
  bool isOver = false;

  int score = 0;
  String? errorMessage;

  List<String> makeAnswers({
    required String correct,
    required List<String> incorrect,
  }) {
    HtmlUnescape unescape = HtmlUnescape();
    List<String> res = ["", "", "", ""];
    List<int> indices = List.generate(4, (i) => i);
    indices.shuffle();
    res[indices[0]] = unescape.convert(correct);
    correctAnswer = indices[0];
    for (var i = 1; i < 4; i++) {
      res[indices[i]] = unescape.convert(incorrect[i - 1]);
    }
    return res;
  }

  void forgetRadio(int? value) {
    chosenAnswer = (value ?? 1);
    notifyListeners();
  }

  void _reset() {
    answered = 0;
    enabled = true;
    highlight = AppColors.primaryFg;
    chosenAnswer = 0;
    currentQuestion += 1;
    answers = makeAnswers(
      correct: questions[currentQuestion].correctAnswer ?? "",
      incorrect: questions[currentQuestion].incorrectAnswers ?? [],
    );
    answersView[0] = getAnswers(answers);
    answersView[1] = getAnswersWithResult(answers, correctIndex: correctAnswer);
  }

  List<Widget> getAnswers(List<String> answers) {
    List<Widget> res = [];
    for (var i = 0; i < answers.length; i++) {
      res.add(
        Expanded(
          child: Text(
            answers[i],
            style: GoogleFonts.roboto(fontSize: 14),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      );
    }
    return res;
  }

  List<Widget> getAnswersWithResult(
    List<String> answers, {
    required int correctIndex,
  }) {
    List<Widget> res = [];
    for (var i = 0; i < answers.length; i++) {
      res.add(
        Expanded(
          child: Text(
            answers[i],
            style: GoogleFonts.roboto(fontSize: 14),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      );
    }
    return res;
  }

  List<Widget> getTrailingWithResult({
    required int correctIndex,
    required int count,
  }) {
    List<Widget> res = [];
    for (var i = 0; i < count; i++) {
      IconData data = correctIndex == i ? Icons.check : Icons.error;
      Color c = correctIndex == i ? AppColors.good : AppColors.error;
      res.add(Icon(data, color: c));
    }
    return res;
  }

  List<ShapeBorder> getBordersWithResult({
    required int correctIndex,
    required int count,
  }) {
    List<ShapeBorder> res = [];
    for (var i = 0; i < count; i++) {
      Color c = i == correctIndex ? AppColors.good : AppColors.error;
      RoundedRectangleBorder border = RoundedRectangleBorder(
        side: BorderSide(color: c, width: 10, style: BorderStyle.solid),
      );
      res.add(border);
    }
    return res;
  }

  void onClick(BuildContext context) {
    if (answered == 0) {
      answered = 1;
      enabled = false;
      if (chosenAnswer == correctAnswer + 1) {
        highlight = Colors.green;
        score += 1;
      } else {
        highlight = Colors.red;
      }
    } else {
      if (currentQuestion == 9) {
        isOver = true;
        FirebaseAuthService.currentUser?.totalAnswered += 10;
        FirebaseAuthService.currentUser?.bestScore =
            score > (FirebaseAuthService.currentUser?.bestScore ?? 0)
            ? score
            : FirebaseAuthService.currentUser?.bestScore ?? 0;
        FirebaseAuthService.currentUser?.totalMistakes += 10 - score;
        FirestoreService.updatePlayerById(
          FirebaseAuthService.user?.uid ?? "",
          FirebaseAuthService.currentUser!,
        );
        Dialog d = Dialog(
          child: SizedBox(
            width: SizeService.getWidthPercentage(context, percentage: 0.4),
            height: SizeService.getWidthPercentage(context, percentage: 0.4),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      "${LocaleKeys.congratsPartOne.tr} $score ${LocaleKeys.congratsPartTwo.tr}",
                    ),
                  ),
                  MaterialButton(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                      isOver = false;
                    },
                    color: AppColors.primaryFg,
                    child: Text("Exit"),
                  ),
                ],
              ),
            ),
          ),
        );
        showDialog(
          context: context,
          builder: (v) => d,
          barrierDismissible: false,
        );
        return;
      }
      _reset();
    }
    notifyListeners();
  }

  void getQuestions(int categoryIndex) {
    _repo = QuizRepo(categoryIndex: categoryIndex);
    isloading = true;
    answered = 0;
    currentQuestion = 0;
    chosenAnswer = 0;
    _repo.getQuestions().then((v) {
      questions = v;
      answers = makeAnswers(
        correct: questions[currentQuestion].correctAnswer ?? "",
        incorrect: questions[currentQuestion].incorrectAnswers ?? [],
      );
      answersView[0] = getAnswers(answers);
      answersView[1] = getAnswersWithResult(
        answers,
        correctIndex: correctAnswer,
      );
      isloading = false;
      enabled = true;
      highlight = AppColors.primaryFg;
      notifyListeners();
    });
  }
}
