import 'package:dio/dio.dart';

class ApiMessageException implements Exception {
  final String message;
  const ApiMessageException(this.message);

  @override
  String toString() => message;
}

String extractApiMessage(Object error) {
  if (error is ApiMessageException) return error.message;

  if (error is DioException) {
    final data = error.response?.data;
    // Common Laravel/Lumen style: { status: 4xx, message: "..." }
    if (data is Map && data['message'] is String && (data['message'] as String).isNotEmpty) {
      return data['message'] as String;
    }
    // Fallback to Dio's plain message
    return (error.message ?? 'Something went wrong').toString();
  }

  // Remove "Exception: " prefix if present
  final raw = error.toString();
  return raw.replaceFirst(RegExp(r'^Exception:\s*'), '').trim();
}
