import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:khatwabekatwa/core/network/ai/gemini_service.dart';

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime time;

  ChatMessage({required this.text, required this.isUser, required this.time});
}

abstract class ChatbotState {}

class ChatbotInitial extends ChatbotState {}

class ChatbotLoaded extends ChatbotState {
  final List<ChatMessage> messages;
  final bool isTyping;
  ChatbotLoaded(this.messages, {this.isTyping = false});
}

class ChatbotCubit extends Cubit<ChatbotState> {
  final SupabaseClient _supabase;
  final GeminiService _geminiService;

  double? _isf;
  double? _icr;
  double? _targetSugar;
  String _systemPrompt = "";

  ChatbotCubit(this._supabase, this._geminiService)
      : super(ChatbotLoaded([
          ChatMessage(
              text: 'Hello! I am your Health Bot. How can I assist you today?',
              isUser: false,
              time: DateTime.now()),
        ]));

  Future<void> loadPatientSettings() async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) return;

      final response = await _supabase
          .from('patients')
          .select('isf, carb_ratio, target_sugar')
          .eq('id', user.id)
          .single();

      _isf = (response['isf'] as num?)?.toDouble();
      _icr = (response['carb_ratio'] as num?)?.toDouble();
      _targetSugar = (response['target_sugar'] as num?)?.toDouble();

      _initGeminiContext();
    } catch (e) {
      // If profile incomplete, use defaults or handle gracefully
      _isf = 50;
      _icr = 15;
      _targetSugar = 100;
      _initGeminiContext();
    }
  }

  void _initGeminiContext() {
    _systemPrompt = """
You are the official AI medical assistant for the "Khatwa Be Khatwa" (خطوة بخطوة) diabetes management application.
Your goal is to help patients manage their health and calculate insulin doses accurately using THEIR specific parameters.
Patient Parameters:
- ISF (Insulin Sensitivity Factor): $_isf mg/dL per 1 unit
- ICR (Insulin to Carb Ratio): 1 unit per $_icr grams of carbs
- Target Blood Sugar: $_targetSugar mg/dL

When calculating insulin doses (e.g., if a user ate 60 carbs and their sugar is 300):
1. Extract current sugar and carb intake.
2. Calculate Correction Dose = (Current Sugar - Target) / ISF. 
3. Calculate Carb Dose = Carbs / ICR.
4. Total Dose = Correction Dose + Carb Dose.

CRITICAL COMMUNICATION RULES:
- If the user asks in English, MUST reply in English.
- If the user asks in Arabic, MUST reply in Arabic (Egyptian dialect or formal is fine).
- ONLY answer questions related to diabetes, health, nutrition, or the Khatwa Be Khatwa app.
- ALWAYS include a brief disclaimer to consult their real doctor.
- Be encouraging and concise.
""";
  }

  Future<void> sendMessage(String text) async {
    if (state is ChatbotLoaded) {
      final currentState = state as ChatbotLoaded;
      if (currentState.isTyping) return; // Prevent multiple messages while typing

      final newMessages = List<ChatMessage>.from(currentState.messages)
        ..add(ChatMessage(text: text, isUser: true, time: DateTime.now()));

      emit(ChatbotLoaded(newMessages, isTyping: true));

      try {
        final response = await _geminiService.sendMessage(text, prompt: _systemPrompt);
        
        if (state is ChatbotLoaded) {
          final updatedMessages = List<ChatMessage>.from((state as ChatbotLoaded).messages)
            ..add(ChatMessage(
              text: response ?? "عذراً، لم أستطع معالجة طلبك حالياً. يرجى المحاولة مرة أخرى.", 
              isUser: false, 
              time: DateTime.now()
            ));
          emit(ChatbotLoaded(updatedMessages, isTyping: false));
        }
      } catch (e) {
        if (state is ChatbotLoaded) {
          final errorMessages = List<ChatMessage>.from((state as ChatbotLoaded).messages)
            ..add(ChatMessage(
              text: "حدث خطأ غير متوقع. سأكون جاهزاً للرد عليك قريباً.", 
              isUser: false, 
              time: DateTime.now()
            ));
          emit(ChatbotLoaded(errorMessages, isTyping: false));
        }
      }
    }
  }
}
