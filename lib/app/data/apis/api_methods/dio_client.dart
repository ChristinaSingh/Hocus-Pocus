// In your DioClient class — add this interceptor

import 'package:dio/dio.dart';
import 'package:hocus_pocus/app/data/apis/api_methods/storage_service.dart';
import '../../../common/blocked_account_dialog.dart';

class DioClient {
  late final Dio dio;

  DioClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: 'https://api.hocuspocusapp.com/api',
        connectTimeout: const Duration(minutes: 5),
        receiveTimeout: const Duration(minutes: 5),
        headers: {'Accept': 'application/json'},
      ),
    );

    // ── Auth interceptor (your existing one) ──────────────────────
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        final token = StorageService().getToken();
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
      onError: (error, handler) {
        // ┌─────────────────────────────────────────────────────────┐
        // │  GLOBAL 403 BLOCKED CHECK — fires before any controller │
        // └─────────────────────────────────────────────────────────┘
        if (error.response?.statusCode == 403) {
          final data = error.response?.data;
          if (data is Map<String, dynamic>) {
            final detail = data['detail']?.toString() ?? '';
            if (detail.toLowerCase().contains('blocked')) {
              BlockedAccountDialog.show(message: detail);
              // Still reject so the caller's catch block runs,
              // but the dialog is already visible.
              handler.reject(error);
              return;
            }
          }
        }
        handler.next(error);
      },
    ));

    // ── Your existing log interceptor ─────────────────────────────
    dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));
  }
}