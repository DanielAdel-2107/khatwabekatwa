import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/di/dependancy_injection.dart';
import 'package:khatwabekatwa/core/models/message_model.dart';
import 'package:khatwabekatwa/core/models/chat_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final SupabaseClient _supabase = getIt<SupabaseClient>();
  StreamSubscription? _messagesSubscription;

  ChatCubit() : super(ChatInitial());

  String? get currentUserId => _supabase.auth.currentUser?.id;

  Future<void> getOrCreateChat({required String patientId, required String doctorId}) async {
    final userId = currentUserId;
    if (userId == null) {
      emit(ChatError('Please login to start a chat'));
      return;
    }

    emit(ChatCreating());

    try {
      // 1. Check if chat exists specifically for these two participants
      final existingChat = await _supabase
          .from('chats')
          .select('*, doctor:doctors(*, users(*)), patient:patients(*, users(*))')
          .eq('patient_id', patientId)
          .eq('doctor_id', doctorId)
          .maybeSingle();

      if (existingChat != null) {
        emit(ChatCreated(ChatModel.fromJson(existingChat, currentUserId: userId)));
        return;
      }

      // 2. Create new chat
      final newChat = await _supabase.from('chats').insert({
        'patient_id': patientId,
        'doctor_id': doctorId,
      }).select('*, doctor:doctors(*, users(*)), patient:patients(*, users(*))').single();

      emit(ChatCreated(ChatModel.fromJson(newChat, currentUserId: userId)));
    } catch (e) {
      emit(ChatError('Failed to start chat: ${e.toString()}'));
    }
  }

  void listenToMessages(String chatId) {
    emit(ChatLoading());

    _messagesSubscription?.cancel();

    _messagesSubscription = _supabase
        .from('messages')
        .stream(primaryKey: ['id'])
        .eq('chat_id', chatId)
        .order('created_at', ascending: false)
        .listen((data) {
          final List<MessageModel> messages = data
              .map((json) => MessageModel.fromJson(json))
              .toList();
          emit(ChatMessagesLoaded(messages));
        }, onError: (error) {
          emit(ChatError('Failed to load messages: ${error.toString()}'));
        });
  }

  Future<void> sendMessage(String chatId, String content) async {
    final userId = currentUserId;
    if (userId == null || content.trim().isEmpty) return;

    try {
      // 1. Insert message
      await _supabase.from('messages').insert({
        'chat_id': chatId,
        'sender_id': userId,
        'content': content.trim(),
      });

      // 2. Update chat last message
      await _supabase.from('chats').update({
        'last_message': content.trim(),
        'last_message_at': DateTime.now().toIso8601String(),
      }).eq('id', chatId);

    } catch (e) {
      // We could emit a specific error for sending, but often we just log it
      print('Error sending message: $e');
    }
  }

  @override
  Future<void> close() {
    _messagesSubscription?.cancel();
    return super.close();
  }
}
