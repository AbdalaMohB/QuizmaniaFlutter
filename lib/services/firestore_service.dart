import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intro_proj/models/player_model.dart';
import 'package:intro_proj/services/firebase_auth_service.dart';

abstract class FirestoreService {
  static const String _collectionKey = 'players';
  static final FirebaseFirestore _instance = FirebaseFirestore.instance;
  static Future<void> createNewPlayer(
    PlayerModel player,
    String playerId,
  ) async {
    try {
      await _instance
          .collection(_collectionKey)
          .doc(playerId)
          .set(player.toJson());
    } catch (e) {
      rethrow;
    }
  }

  static Future<void> setCurrentPlayer(PlayerModel player) async {
    try {
      await _instance
          .collection(_collectionKey)
          .doc(FirebaseAuthService.user?.uid)
          .set(player.toJson());
      FirebaseAuthService.currentUser = await getPlayerById(
        FirebaseAuthService.user?.uid ?? '',
      );
    } catch (e) {
      rethrow;
    }
  }

  static Future<PlayerModel?> getPlayerById(String playerId) async {
    try {
      final response = await _instance
          .collection(_collectionKey)
          .doc(playerId)
          .get();
      final PlayerModel player = PlayerModel.fromJson(response.data()!);
      return player;
    } catch (e) {
      rethrow;
    }
  }

  static Future<void> updatePlayerById(
    String playerId,
    PlayerModel player,
  ) async {
    try {
      await _instance
          .collection(_collectionKey)
          .doc(playerId)
          .update(player.toJson());
    } catch (e) {
      rethrow;
    }
  }

  static Future<List<PlayerModel>> getTopPLayers() async {
    try {
      final response = await _instance
          .collection(_collectionKey)
          .limit(10)
          .get();
      final topPlayers = response.docs.map((player) {
        return PlayerModel.fromJson(player.data());
      }).toList();
      topPlayers.sort();
      return topPlayers;
    } catch (e) {
      rethrow;
    }
  }
}
