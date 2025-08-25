import 'package:get/get.dart';
import 'package:intro_proj/localization/locale_keys.dart';
import 'package:intro_proj/models/question_model.dart';
import 'package:intro_proj/services/dio_service.dart';

class QuizRepo {
  final DioService _dioService = DioService();

  late int categoryId;

  QuizRepo({required int categoryIndex}) {
    categoryId = categoryIndex + 9;
  }

  Future<List<Results>> getQuestions() async {
    try {
      final response = await _dioService.get(
        path: "/api.php",
        requestParams: "?amount=10&category=$categoryId&type=multiple",
      );

      //throw Exception(LocaleKeys.except.tr);
      return (response['results'] as List).map((qData) {
        return Results.fromJson(qData);
      }).toList();
    } catch (e) {
      rethrow;
    }
  }
}
