import 'package:dio/dio.dart';
import '../api_methods/storage_service.dart';
import 'notification_model_reponse.dart';

class NotificationService {
  final Dio _dio;
  final StorageService _storage = StorageService();

  static const String _baseUrl = 'https://api.hocuspocusapp.com/api';

  NotificationService()
      : _dio = Dio(
    BaseOptions(
      baseUrl: _baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = _storage.getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          options.headers['accept'] = 'application/json';
          return handler.next(options);
        },
        onError: (error, handler) => handler.next(error),
      ),
    );
  }

  // ── GET /notifications/my-notifications ───────────────────
  Future<NotificationResponse> getMyNotifications({
    bool unreadOnly = false,
  }) async {
    try {
      final response = await _dio.get(
        '/notifications/my-notifications',
        queryParameters: {'unread_only': unreadOnly},
      );
      if (response.statusCode == 200) {
        return NotificationResponse.fromJson(
            response.data as Map<String, dynamic>);
      }
      throw Exception('Unexpected status: ${response.statusCode}');
    } on DioException catch (e) {
      throw Exception(
          e.response?.data?['message'] ?? e.message ?? 'Request failed');
    }
  }

  // ── POST /notifications/mark-as-read/{id} ─────────────────
  Future<ActionResponse> markAsRead(int notificationId) async {
    try {
      final response = await _dio.post(
        '/notifications/mark-as-read/$notificationId',
      );
      if (response.statusCode == 200) {
        return ActionResponse.fromJson(response.data as Map<String, dynamic>);
      }
      throw Exception('Unexpected status: ${response.statusCode}');
    } on DioException catch (e) {
      throw Exception(
          e.response?.data?['message'] ?? e.message ?? 'Request failed');
    }
  }

  // ── DELETE /notifications/delete/{id} ─────────────────────
  Future<ActionResponse> deleteNotification(int notificationId) async {
    try {
      final response = await _dio.delete(
        '/notifications/delete/$notificationId',
      );
      if (response.statusCode == 200) {
        return ActionResponse.fromJson(response.data as Map<String, dynamic>);
      }
      throw Exception('Unexpected status: ${response.statusCode}');
    } on DioException catch (e) {
      throw Exception(
          e.response?.data?['message'] ?? e.message ?? 'Request failed');
    }
  }

  // ── DELETE /notifications/delete-all ──────────────────────
  Future<ActionResponse> deleteAllNotifications() async {
    try {
      final response = await _dio.delete('/notifications/delete-all');
      if (response.statusCode == 200) {
        return ActionResponse.fromJson(response.data as Map<String, dynamic>);
      }
      throw Exception('Unexpected status: ${response.statusCode}');
    } on DioException catch (e) {
      throw Exception(
          e.response?.data?['message'] ?? e.message ?? 'Request failed');
    }
  }
}