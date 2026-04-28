import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

class TranscriptionApiService {
  static const String baseUrl =
      'https://node.aitechnotech.in/college-nerd/api/v1';

  // Save transcription
  static Future<Map<String, dynamic>?> saveTranscription({
    required String text,
    required String sessionId,
    required String bearerToken,
    required String title,
  }) async {
    try {
      debugPrint('📤 Saving transcription...');

      final response = await http.post(
        Uri.parse('$baseUrl/user/transcript/save'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $bearerToken',
        },
        body: jsonEncode({
          'text': text,
          'sessionId': sessionId,
          'title': title,
        }),
      );

      print("📡 Status Code: ${response.statusCode}");
      print("📡 Status response: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true) {
          debugPrint('✅ Transcription saved successfully');
          return data['data'];
        }
      }

      return null;
    } catch (e) {
      debugPrint('🔥 Error saving transcription: $e');

      return null;
    }
  }

  static Future<Map<String, dynamic>?> aiMedicalScribeTranscription({
    required String text,
    required String bearerToken,
  }) async {
    try {
      debugPrint('📤 Saving transcription...');

      final response = await http.post(
        Uri.parse('$baseUrl/user/medical-scribe/save'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $bearerToken',
        },
        body: jsonEncode({'text': text}),
      );

      print("📡 Status Code: ${response.statusCode}");
      print("📡 Status response: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true) {
          debugPrint('✅ Transcription saved successfully');
          return data['data'];
        }
      }

      return null;
    } catch (e) {
      debugPrint('🔥 Error saving transcription: $e');

      return null;
    }
  }

  // Generate SOAP notes
  static Future<Map<String, dynamic>?> generateSoapNotes({
    required String transcriptionId,
    required String bearerToken,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/user/transcript/soap/$transcriptionId'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $bearerToken',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true) {
          return data['data'];
        }
      }
      return null;
    } catch (e) {
      print('Error generating SOAP notes: $e');
      return null;
    }
  }
}
