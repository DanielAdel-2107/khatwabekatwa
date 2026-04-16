import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/features/chat/view_models/chat_list_cubit/chat_list_cubit.dart';
import 'package:khatwabekatwa/features/chat/view_models/chat_list_cubit/chat_list_state.dart';
import 'package:khatwabekatwa/features/chat/views/widgets/chat_list_item.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ChatListCubit>().getChats();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('My Conversations', style: AppTextStyles.title18BlackBold),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: BlocBuilder<ChatListCubit, ChatListState>(
        builder: (context, state) {
          if (state is ChatListLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ChatListLoaded) {
            if (state.chats.isEmpty) {
              return _buildEmptyState();
            }
            return ListView.separated(
              padding: EdgeInsets.symmetric(vertical: SizeConfig.height * 0.01),
              itemCount: state.chats.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final chat = state.chats[index];
                return ChatListItem(
                  chat: chat,
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      RouteNames.chatDetailScreen,
                      arguments: {
                        'chat': chat,
                        'otherUserName': chat.otherUserName ?? 'Doctor',
                      },
                    );
                  },
                );
              },
            );
          } else if (state is ChatListError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox();
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.chat_bubble_outline_rounded,
            size: SizeConfig.width * 0.2,
            color: Colors.grey[300],
          ),
          SizedBox(height: SizeConfig.height * 0.02),
          Text(
            'No conversations yet',
            style: AppTextStyles.title16Grey,
          ),
          SizedBox(height: SizeConfig.height * 0.01),
          Text(
            'Start a chat with a doctor to see it here',
            style: TextStyle(color: Colors.grey[400], fontSize: 13),
          ),
        ],
      ),
    );
  }
}
