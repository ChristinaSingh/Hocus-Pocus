import 'package:dio/dio.dart';

import '../api_models/support_contact_model.dart';
import '../api_models/support_messages_model.dart';
import 'dio_client.dart';

class SupportService {
  final Dio _dio = DioClient().dio;

  static const String _baseUrl =
      'https://api.hocuspocusapp.com/api/support';

  /// POST — Submit a support / contact request
  Future<SupportContactModel> submitContact({
    required String subject,
    required String message,
  }) async {
    try {
      final formData = FormData.fromMap({
        'subject': subject,
        'message': message,
      });

      final response = await _dio.post(
        '$_baseUrl/contact',
        data: formData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return SupportContactModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  /// GET — Fetch all support messages
  Future<SupportMessagesModel> getMessages() async {
    try {
      final response = await _dio.get('$_baseUrl/messages');

      if (response.statusCode == 200) {
        return SupportMessagesModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  /// Common Dio error handler
  Exception _handleDioError(DioException e) {
    if (e.response != null && e.response?.data != null) {
      final data = e.response!.data;
      if (data is Map<String, dynamic> && data.containsKey('message')) {
        return Exception(data['message']);
      }
    }
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return Exception('Connection timeout. Please try again.');
      case DioExceptionType.receiveTimeout:
        return Exception('Server took too long to respond.');
      case DioExceptionType.badResponse:
        return Exception(
            'Server error: ${e.response?.statusCode ?? 'Unknown'}');
      case DioExceptionType.cancel:
        return Exception('Request was cancelled.');
      default:
        return Exception('No internet connection or server unreachable.');
    }
  }
}