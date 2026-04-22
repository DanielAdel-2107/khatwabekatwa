import 'package:flutter/material.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/models/chat_model.dart';
import 'package:khatwabekatwa/core/models/doctor_model.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/chat/view_models/chat_cubit/chat_cubit.dart';
import 'package:khatwabekatwa/features/chat/view_models/chat_cubit/chat_state.dart';
import 'package:khatwabekatwa/features/chat/views/widgets/message_bubble.dart';
import 'package:khatwabekatwa/core/helpers/zego_services.dart';

class ChatDetailScreen extends StatefulWidget {
  final ChatModel chat;
  final String otherUserName;

  const ChatDetailScreen({
    super.key,
    required this.chat,
    required this.otherUserName,
  });

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<ChatCubit>().listenToMessages(widget.chat.id);
  }

  void _startCall({required bool isVideo}) {
    final otherZegoId = widget.chat.otherUserZegoId;
    if (otherZegoId == null) {
      CustomQuickAlert.error(
        message: 'Cannot start the call because the recipient has not configured ZegoCloud yet or their session is invalid.',
      );
      return;
    }
    
    ZegoServices.callWithZego(
      isVideoCall: isVideo,
      userId: otherZegoId,
      userName: widget.otherUserName,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: Text(
          widget.otherUserName,
          style: AppTextStyles.title18BlackBold,
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: ColorFiltered(
          colorFilter: const ColorFilter.mode(
            AppColors.textPrimary,
            BlendMode.srcIn,
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.call, color: AppColors.primary),
            onPressed: () => _startCall(isVideo: false),
          ),
          IconButton(
            icon: const Icon(Icons.videocam, color: AppColors.primary),
            onPressed: () => _startCall(isVideo: true),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<ChatCubit, ChatState>(
              builder: (context, state) {
                if (state is ChatLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ChatMessagesLoaded) {
                  return ListView.builder(
                    controller: _scrollController,
                    reverse: true,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    itemCount: state.messages.length,
                    itemBuilder: (context, index) {
                      final message = state.messages[index];
                      final isMe = message.isMe(
                        context.read<ChatCubit>().currentUserId ?? '',
                      );
                      return MessageBubble(message: message, isMe: isMe);
                    },
                  );
                } else if (state is ChatError) {
                  return Center(child: Text(state.message));
                }
                return const SizedBox();
              },
            ),
          ),
          _buildMessageInput(),
        ],
      ),
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            offset: const Offset(0, -2),
            blurRadius: 5,
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: AppColors.divider),
                ),
                child: TextField(
                  controller: _messageController,
                  decoration: InputDecoration(
                    hintText: 'Type your message...',
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () {
                if (_messageController.text.trim().isNotEmpty) {
                  context.read<ChatCubit>().sendMessage(
                    widget.chat.id,
                    _messageController.text.trim(),
                  );
                  _messageController.clear();
                }
              },
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.send_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}
