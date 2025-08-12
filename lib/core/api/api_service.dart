import 'package:dio/dio.dart';
import '../constants/app_constants.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(baseUrl: AppConstants.baseUrl),
  );

  Future<Response> get(String endpoint, {Map<String, dynamic>? params}) async {
    final response = await _dio.get(
      endpoint,
      queryParameters: {
        'api_key': AppConstants.apiKey,
        ...?params,
      },
    );
    return response;
  }
}
