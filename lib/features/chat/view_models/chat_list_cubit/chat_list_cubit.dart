import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/di/dependancy_injection.dart';
import 'package:khatwabekatwa/core/models/chat_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'chat_list_state.dart';

class ChatListCubit extends Cubit<ChatListState> {
  final SupabaseClient _supabase = getIt<SupabaseClient>();
  StreamSubscription? _chatsSubscription;

  ChatListCubit() : super(ChatListInitial());

  String? get currentUserId => _supabase.auth.currentUser?.id;

  Future<void> getChats() async {
    final userId = currentUserId;
    if (userId == null) {
      emit(ChatListError('Please login to view your chats'));
      return;
    }

    emit(ChatListLoading());

    try {
      // 1. Initial Fetch with Joins
      // We join with doctors and their user details
      final response = await _supabase
          .from('chats')
          .select('*, doctor:doctors(*, users(*)), patient:patients(*, users(*))')
          .or('patient_id.eq.$userId,doctor_id.eq.$userId')
          .order('last_message_at', ascending: false);

      final List<ChatModel> chats = (response as List)
          .map((json) => ChatModel.fromJson(json, currentUserId: userId))
          .toList();

      emit(ChatListLoaded(chats));

      // 2. Real-time Subscription for list updates (new messages, etc.)
      _chatsSubscription?.cancel();
      _chatsSubscription = _supabase
          .from('chats')
          .stream(primaryKey: ['id'])
          .listen((data) async {
            // When list changes, we might need to re-fetch to get Joined data
            // Or we just re-trigger getChats for simplicity and metadata consistency
            final freshResponse = await _supabase
                .from('chats')
                .select('*, doctor:doctors(*, users(*)), patient:patients(*, users(*))')
                .or('patient_id.eq.$userId,doctor_id.eq.$userId')
                .order('last_message_at', ascending: false);

            final List<ChatModel> freshChats = (freshResponse as List)
                .map((json) => ChatModel.fromJson(json, currentUserId: userId))
                .toList();

            if (!isClosed) {
              emit(ChatListLoaded(freshChats));
            }
          });

    } catch (e) {
      emit(ChatListError('Failed to load chats: ${e.toString()}'));
    }
  }

  @override
  Future<void> close() {
    _chatsSubscription?.cancel();
    return super.close();
  }
}
