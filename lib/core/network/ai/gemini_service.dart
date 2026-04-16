import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:khatwabekatwa/core/constants/api_constants.dart';

class GeminiService {
  late final GenerativeModel _model;

  GeminiService() {
    _model = GenerativeModel(
      model: 'gemini-2.5-flash', // ← Changed here
      apiKey: ApiConstants.geminiApiKey,
    );
  }

  Future<String?> sendMessage(String message, {required String prompt}) async {
    try {
      final finalMessage = "$prompt\n\nUser Question:\n$message";
      final response = await _model.generateContent([
        Content.text(finalMessage),
      ]);
      return response.text;
    } catch (e) {
      print('Gemini Connection Error: $e');
      return "ERROR TRACE: $e";
    }
  }
}
