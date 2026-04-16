
import 'package:khatwabekatwa/core/models/message_model.dart';
import 'package:khatwabekatwa/core/models/chat_model.dart';

abstract class ChatState {}

class ChatInitial extends ChatState {}

class ChatLoading extends ChatState {}

class ChatCreating extends ChatState {}

class ChatCreated extends ChatState {
  final ChatModel chat;
  ChatCreated(this.chat);
}

class ChatMessagesLoaded extends ChatState {
  final List<MessageModel> messages;
  ChatMessagesLoaded(this.messages);
}

class ChatError extends ChatState {
  final String message;
  ChatError(this.message);
}
