import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:intro_proj/core/app_route_names.dart';
import 'package:intro_proj/models/player_model.dart';
import 'package:intro_proj/modules/category/repository/category_repo.dart';
import 'package:intro_proj/modules/category/repository/trivia_categories.dart';
import 'package:intro_proj/modules/quiz/screens/quiz_screen.dart';
import 'package:intro_proj/services/firebase_auth_service.dart';
import 'package:intro_proj/services/firestore_service.dart';

class CategoryProvider with ChangeNotifier {
  final CategoryRepo _repo = CategoryRepo();
  List<TriviaCategory> categories = [];
  String? errorMessage;
  late bool isLoading;

  List<PlayerModel>? topTenPlayers;

  void onCategorySelect(BuildContext context, int i) {
    Navigator.of(context).pushNamed(AppRouteNames.quiz, arguments: i).then((
      v,
    ) async {
      await getTopPlayers();
      notifyListeners();
    });
  }

  Future<void> getTopPlayers() async {
    try {
      topTenPlayers = await FirestoreService.getTopPLayers();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> getPlayerData() async {
    try {
      FirebaseAuthService.currentUser = await FirestoreService.getPlayerById(
        FirebaseAuthService.user?.uid ?? '',
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<void> getCategories() async {
    try {
      categories = await _repo.getCategories();
    } catch (e) {
      errorMessage = e.toString();
    }
    notifyListeners();
  }

  Future<void> getAllData() async {
    try {
      isLoading = true;
      await Future.wait([getCategories(), getPlayerData(), getTopPlayers()]);
      isLoading = false;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> signUserOut() async {
    try {
      await FirebaseAuthService.signOut();
    } catch (e) {
      errorMessage = e.toString();
    }
  }
}
