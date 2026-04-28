import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:hocus_pocus/app/data/apis/api_methods/storage_service.dart';
import '../api_constants/api_url_constants.dart';
import '../api_models/coffee_reading_model.dart';
import '../api_models/get_profile_model.dart';
import '../api_models/get_tarot_data_for_selction.dart';
import '../api_models/get_tarot_data_model.dart';
import '../api_models/history_model.dart';
import '../api_models/reading_detail_model.dart';
import '../api_models/home_data_model.dart';
import '../api_models/katrina_deck_model.dart';
import '../api_models/katrina_reading_model.dart';
import '../api_models/notification_unread_model.dart';
import '../api_models/password_reset_otp_model.dart';
import '../api_models/setting_model_.dart';
import '../api_models/sign_up_model.dart';
import '../api_models/tarot_reading_model.dart';
import '../api_models/token_models.dart';
import '../api_models/update_profile_model.dart';
import '../api_models/update_setting_model.dart';
import '../api_models/verify-signup-otp.dart';
import '../api_models/login_model.dart';
import '../api_models/watch_ad_model.dart';
import '../api_models/delete_account_model.dart';
import 'dio_client.dart';

class AuthService {
  final Dio _dio = DioClient().dio;

  Future<SignUpModel> signUp({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String countryCode,
    required String gender,
  }) async {
    try {
      final formData = FormData.fromMap({
        'full_name': name,
        'email': email,
        'password': password,
        'country_code': countryCode,
        'phone_number': phone,
        'gender': gender,
      });

      final response = await _dio.post(
        ApiUrlConstants.endPointOfUserSignup,
        data: formData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return SignUpModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  /// Verify Signup OTP — multipart/form-data POST
  Future<VerifySignupOtpModel> verifySignupOtp({
    required String email,
    required String otp,
  }) async {
    try {
      final formData = FormData.fromMap({'email': email, 'otp': otp});

      final response = await _dio.post(
        ApiUrlConstants.endPointOfOtpVerify,
        data: formData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return VerifySignupOtpModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  /// Login — multipart/form-data POST
  Future<LoginModel> login({
    required String email,
    required String password,
    required String fcmToken,
  }) async {
    try {
      final formData = FormData.fromMap({
        'email': email,
        'password': password,
        'fcm_token': fcmToken,
      });

      final response = await _dio.post(
        ApiUrlConstants.endPointOfLogin,
        data: formData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return LoginModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  /// Central Dio error handler
  Exception _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return Exception('Connection timed out. Please try again.');
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        final message =
            e.response?.data?['message'] ?? 'Something went wrong.';
        return Exception('Error $statusCode: $message');
      case DioExceptionType.connectionError:
        return Exception(
            'No internet connection. Please check your network.');
      default:
        return Exception('An error occurred: ${e.message}');
    }
  }

  /// Request Password Reset OTP — multipart/form-data POST
  Future<PasswordResetOtpModel> requestResetOtp({
    required String email,
  }) async {
    try {
      final formData = FormData.fromMap({'email': email});

      final response = await _dio.post(
        ApiUrlConstants.endPointOfOtpPasswordResend,
        data: formData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return PasswordResetOtpModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  Future<VerifySignupOtpModel> verifyResetOtp({
    required String email,
    required String otp,
  }) async {
    try {
      final formData = FormData.fromMap({'email': email, 'otp': otp});

      final response = await _dio.post(
        ApiUrlConstants.endPointOfOtpPasswordVerify,
        data: formData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return VerifySignupOtpModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  /// Update Password — multipart/form-data POST
  Future<PasswordResetOtpModel> updatePassword({
    required String email,
    required String newPassword,
  }) async {
    try {
      final formData = FormData.fromMap({
        'email': email,
        'new_password': newPassword,
      });

      final response = await _dio.post(
        ApiUrlConstants.endPointOfUpdatePassword,
        data: formData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return PasswordResetOtpModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  Future<ProfileModel> getProfile() async {
    try {
      final response = await _dio.get(ApiUrlConstants.endPointOfProfile);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ProfileModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  Future<UpdateProfileModel> updateProfile({
    String? fullName,
    String? dateOfBirth,
    String? gender,
    String? relationshipStatus,
  }) async {
    try {
      final Map<String, dynamic> body = {};

      if (fullName != null && fullName.isNotEmpty) {
        body['full_name'] = fullName;
      }
      if (dateOfBirth != null && dateOfBirth.isNotEmpty) {
        body['date_of_birth'] = dateOfBirth;
      }
      if (gender != null && gender.isNotEmpty) {
        body['gender'] = gender;
      }
      if (relationshipStatus != null && relationshipStatus.isNotEmpty) {
        body['relationship_status'] = relationshipStatus;
      }

      body['zodiac_sign'] = '';
      body['additional_fields'] = {};

      final token = StorageService().getToken();
      final response = await _dio.put(
        ApiUrlConstants.endPointOfUpdateProfileUpdate,
        data: body,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            "Authorization": "Bearer $token",
          },
        ),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return UpdateProfileModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  Future<Map<String, dynamic>> uploadProfilePicture(
      String imagePath) async {
    try {
      final fileName = imagePath.split('/').last;
      final file =
      await MultipartFile.fromFile(imagePath, filename: fileName);

      final formData = FormData.fromMap({'file': file});

      final token = StorageService().getToken();
      final response = await _dio.post(
        ApiUrlConstants.endPointOfUploadProfilePicture,
        data: formData,
        options: Options(
          headers: {"Authorization": "Bearer $token"},
        ),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data;
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  Future<SettingsModel> getSettings() async {
    try {
      final response = await _dio.get(ApiUrlConstants.endPointOfSettings);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return SettingsModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  /// Update Settings — multipart/form-data POST
  Future<UpdateSettingsModel> updateSettings({
    required String language,
    required bool soundEnabled,
    required bool vibrationEnabled,
    required bool notificationsEnabled,
    required bool autoUpdateEnabled,
  }) async {
    try {
      final formData = FormData.fromMap({
        'language': language,
        'sound_enabled': soundEnabled,
        'vibration_enabled': vibrationEnabled,
        'notifications_enabled': notificationsEnabled,
        'auto_update_enabled': autoUpdateEnabled,
      });

      final response = await _dio.post(
        ApiUrlConstants.endPointOfSettingsUpdate,
        data: formData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return UpdateSettingsModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  // ── GET Token Store ────────────────────────────────────────────────────────
  Future<TokenStoreModel> getTokenStore() async {
    try {
      final response =
      await _dio.get(ApiUrlConstants.endPointOfTokenStore);
      if (response.statusCode == 200) {
        return TokenStoreModel.fromJson(response.data);
      }
      throw Exception('Unexpected status code: ${response.statusCode}');
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  // ── POST Create Purchase Intent ────────────────────────────────────────────
  Future<TokenPurchaseModel> createPurchaseIntent(
      String packageId) async {
    try {
      final response = await _dio.post(
        '${ApiUrlConstants.endPointOfTokenPurchase}?package_id=$packageId',
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return TokenPurchaseModel.fromJson(response.data);
      }
      throw Exception('Unexpected status code: ${response.statusCode}');
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  // ── POST Complete Payment Intent ───────────────────────────────────────────
  Future<CompletePaymentModel> completePaymentIntent(
      String paymentIntentId) async {
    try {
      final response = await _dio.post(
        '${ApiUrlConstants.endPointOfCompletePaymentIntent}/$paymentIntentId',
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return CompletePaymentModel.fromJson(response.data);
      }
      throw Exception('Unexpected status code: ${response.statusCode}');
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  // ── GET Token Balance ──────────────────────────────────────────────────────
  Future<TokenBalanceModel> getTokenBalance() async {
    try {
      final response =
      await _dio.get(ApiUrlConstants.endPointOfTokenBalance);
      if (response.statusCode == 200) {
        return TokenBalanceModel.fromJson(response.data);
      }
      throw Exception('Unexpected status code: ${response.statusCode}');
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  // ── GET Home Data ──────────────────────────────────────────────────────────
  Future<HomeDataModel> getHomeData() async {
    try {
      final response = await _dio.get(ApiUrlConstants.endPointOfHome);

      if (response.statusCode == 200) {
        return HomeDataModel.fromJson(response.data);
      } else {
        throw Exception(
            'Failed to load home data: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Error fetching home data: $e');
    }
  }

  // ── GET Category Detail ────────────────────────────────────────────────────
  Future<GetTarotDataModel> getCategoryDetail(int categoryId) async {
    try {
      final response = await _dio.get(
        '${ApiUrlConstants.endPointOfCategory}/$categoryId',
      );

      if (response.statusCode == 200) {
        return GetTarotDataModel.fromJson(response.data);
      } else {
        throw Exception(
            'Failed to load category: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Error fetching category detail: $e');
    }
  }

  // ── GET Tarot Deck ─────────────────────────────────────────────────────────
  Future<TarotDeckModel> getTarotDeck(int categoryId) async {
    try {
      final response =
      await _dio.get(ApiUrlConstants.endPointOfTarotDeck);

      if (response.statusCode == 200) {
        return TarotDeckModel.fromJson(response.data);
      } else {
        throw Exception('Failed to load deck: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 403) {
        final detail = e.response?.data?['detail'] ??
            'Please complete your profile.';
        throw Exception('403: $detail');
      }
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Error fetching tarot deck: $e');
    }
  }

  // ── POST Tarot Reading ─────────────────────────────────────────────────────
  Future<TarotReadingModel> postTarotReading({
    required int categoryId,
    required String question,
    required String selectedPositions,
    bool useAiInterpretation = true,
  }) async {
    try {
      final formData = FormData.fromMap({
        'category_id': categoryId,
        'question': question,
        'selected_positions': selectedPositions,
        'use_ai_interpretation': useAiInterpretation,
      });

      final response = await _dio.post(
        ApiUrlConstants.endPointOfTarotReading,
        data: formData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return TarotReadingModel.fromJson(response.data);
      } else {
        throw Exception(
            'Failed to get reading: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Error posting tarot reading: $e');
    }
  }

  Future<KatrinaDeckModel> getKatrinaDeck() async {
    final response =
    await _dio.get(ApiUrlConstants.endPointOfKatrinaDeck);
    return KatrinaDeckModel.fromJson(response.data);
  }

  Future<KatrinaReadingModel> postKatrinaReading({
    required int categoryId,
    required String question,
    required String selectedPositions,
    String focusArea = 'general',
  }) async {
    final formData = FormData.fromMap({
      'question': question,
      'focus_area': focusArea,
      'selected_positions': selectedPositions,
    });

    final response = await _dio.post(
      ApiUrlConstants.endPointOfKatrinaDeckFortune,
      data: formData,
      options: Options(contentType: 'multipart/form-data'),
    );
    return KatrinaReadingModel.fromJson(response.data);
  }

  Future<CoffeeReadingModel> postCoffeeReading({
    required String question,
    required List<String> imagePaths,
  }) async {
    try {
      final List<MultipartFile> imageFiles = [];
      for (final path in imagePaths) {
        final fileName = path.split('/').last;
        imageFiles
            .add(await MultipartFile.fromFile(path, filename: fileName));
      }

      final formData = FormData.fromMap({
        'question': question,
        'images': imageFiles,
      });

      final response = await _dio.post(
        ApiUrlConstants.endPointOfCoffeeReading,
        data: formData,
        options: Options(contentType: 'multipart/form-data'),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return CoffeeReadingModel.fromJson(response.data);
      } else {
        throw Exception(
            'Failed to get coffee reading: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Error posting coffee reading: $e');
    }
  }

  Future<WatchAdModel> watchAd() async {
    try {
      final response =
      await _dio.post(ApiUrlConstants.endPointOfWatchAd);
      return WatchAdModel.fromJson(response.data);
    } catch (e) {
      debugPrint('watchAd API error: $e');
      rethrow;
    }
  }

  // ── GET Readings / History ─────────────────────────────────────────────────
  Future<HistoryModel> getReadings({
    int limit = 50,
    String filterType = 'all',
    String filterCategory = '',
  }) async {
    try {
      final response = await _dio.get(
        ApiUrlConstants.endPointOfReadings,
        queryParameters: {
          'limit': limit,
          'filter_type': filterType,
          if (filterCategory != '') 'filter_category': filterCategory,
        },
      );
      if (response.statusCode == 200) {
        return HistoryModel.fromJson(response.data);
      }
      throw Exception('Unexpected status code: ${response.statusCode}');
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  // ── GET Reading Detail ─────────────────────────────────────────────────────
  Future<ReadingDetailModel> getReadingDetail(int id) async {
    try {
      final response = await _dio.get(
        '${ApiUrlConstants.endPointOfReadingDetail}/$id',
      );
      if (response.statusCode == 200) {
        return ReadingDetailModel.fromJson(response.data);
      }
      throw Exception('Unexpected status code: ${response.statusCode}');
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  // ── GET Notifications Unread Count ────────────────────────────────────────
  Future<NotificationUnreadModel> getNotificationsUnreadCount() async {
    try {
      final response = await _dio
          .get(ApiUrlConstants.endPointOfNotificationsUnreadCount);
      if (response.statusCode == 200) {
        return NotificationUnreadModel.fromJson(response.data);
      }
      throw Exception('Unexpected status code: ${response.statusCode}');
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  // ── DELETE Account ─────────────────────────────────────────────────────────
  /// Calls POST /auth/delete-account with password + lang (form-data)
  /// Returns [DeleteAccountModel] on success.
  Future<DeleteAccountModel> deleteAccount({
    required String password,
    String lang = 'en',
  }) async {
    try {
      final formData = FormData.fromMap({
        'password': password,
        'lang': lang,
      });

      final response = await _dio.post(
        ApiUrlConstants.endPointOfDeleteAccount,
        data: formData,
        options: Options(
          contentType: 'application/x-www-form-urlencoded',
        ),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return DeleteAccountModel.fromJson(response.data);
      } else {
        throw Exception(
            'Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      // Surface the detail message from the server for wrong password etc.
      if (e.response?.statusCode != null) {
        final data = e.response?.data;
        final detail = (data is Map<String, dynamic>)
            ? (data['detail'] ?? data['message'] ?? 'Something went wrong.')
            : 'Something went wrong.';
        throw Exception(detail);
      }
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }
}