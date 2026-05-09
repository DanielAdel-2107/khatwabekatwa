import 'package:flutter/foundation.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:khatwabekatwa/core/constants/api_constants.dart';

class GeminiService {
  late final GenerativeModel _model;

  GeminiService() {
    _model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: ApiConstants.geminiApiKey,
    );
  }

  Future<String?> sendMessage(String message, {required String prompt}) async {
    int retryCount = 0;
    const int maxRetries = 3;

    while (retryCount < maxRetries) {
      try {
        final finalMessage = "$prompt\n\nUser Question:\n$message";
        final response = await _model.generateContent([
          Content.text(finalMessage),
        ]);
        return response.text;
      } catch (e) {
        retryCount++;
        debugPrint('Gemini Attempt $retryCount failed: $e');
        if (retryCount >= maxRetries) {
          debugPrint('Gemini Max Retries reached.');
          return null;
        }
        await Future.delayed(Duration(seconds: retryCount)); // Exponential backoff
      }
    }
    return null;
  }
}
