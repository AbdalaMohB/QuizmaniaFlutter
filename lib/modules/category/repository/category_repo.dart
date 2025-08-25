import 'package:get/get.dart';
import 'package:intro_proj/localization/locale_keys.dart';
import 'package:intro_proj/modules/category/repository/trivia_categories.dart';
import 'package:intro_proj/services/dio_service.dart';

class CategoryRepo {
  final DioService _dioService = DioService();
  Future<List<TriviaCategory>> getCategories() async {
    try {
      final response = await _dioService.get(path: "/api_category.php");
      //throw Exception(LocaleKeys.except.tr);
      return (response['trivia_categories'] as List).map((catData) {
        return TriviaCategory.fromJson(catData);
      }).toList();
    } catch (e) {
      rethrow;
    }
  }
}
