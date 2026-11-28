import 'package:dio/dio.dart';

String errorMessage(dynamic e) {
  if (e is DioException) {
    if (e.response != null) {
      final data = e.response!.data;
      if (data is Map && data['message'] != null) return data['message'].toString();
      return 'Server error: ${e.response!.statusCode}';
    }
    return e.message ?? 'Network error';
  }
  return e.toString();
}
