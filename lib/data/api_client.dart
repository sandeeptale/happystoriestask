import 'package:dio/dio.dart';
import '../core/constants.dart';

class ApiClient {
  final Dio dio;

  ApiClient._(this.dio);

  factory ApiClient() {
    final dio = Dio(BaseOptions(
      baseUrl: kApiBase,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
      headers: {
        'Accept': 'application/json',
      },
    ));
    dio.interceptors.add(LogInterceptor(
      requestBody: true,
      requestHeader: false,
      responseHeader: false,
      responseBody: false, // don't print full bodies
      error: true,
    ));
    return ApiClient._(dio);
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
    String deviceId = '12345',
    String deviceType = 'android',
    String deviceToken = 'dhsbchsbhsadsaded',
    String acceptLanguage = 'en',
  }) async {
    final formData = FormData.fromMap({
      'email': email,
      'password': password,
      'device_id': deviceId,
      'device_type': deviceType,
      'device_token': deviceToken,
    });
    final res = await dio.post(
      kLoginPath,
      data: formData,
      options: Options(headers: {'Accept-Language': acceptLanguage}),
    );
    return (res.data as Map).cast<String, dynamic>();
  }
}
