import 'package:dio/dio.dart';

class DioService {
  final Dio _apiClient = Dio();

  final String _baseURL = "https://opentdb.com";

  Future<dynamic> get({required String path, String? requestParams}) async {
    final response = await _apiClient.get(
      "$_baseURL$path${requestParams ?? ''}",
    );
    return response.data;
  }
}
