import 'package:flutter/material.dart';
import 'package:khatwabekatwa/core/models/chat_model.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:intl/intl.dart';

class ChatListItem extends StatelessWidget {
  final ChatModel chat;
  final VoidCallback onTap;

  const ChatListItem({
    super.key,
    required this.chat,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.05,
          vertical: SizeConfig.height * 0.015,
        ),
        child: Row(
          children: [
            // Avatar
            Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary,
                    AppColors.primary.withOpacity(0.5),
                  ],
                ),
              ),
              child: CircleAvatar(
                radius: SizeConfig.width * 0.07,
                backgroundColor: Colors.white,
                backgroundImage: chat.otherUserImage != null
                    ? NetworkImage(chat.otherUserImage!)
                    : const NetworkImage('https://api.dicebear.com/7.x/avataaars/png?seed=Felix'),
              ),
            ),
            SizedBox(width: SizeConfig.width * 0.04),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        chat.otherUserName ?? 'Doctor',
                        style: AppTextStyles.title16BlackBold,
                      ),
                      if (chat.lastMessageAt != null)
                        Text(
                          _formatTime(chat.lastMessageAt!),
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey[400],
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: SizeConfig.height * 0.005),
                  Text(
                    chat.lastMessage ?? 'No messages yet',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    if (now.year == time.year && now.month == time.month && now.day == time.day) {
      return DateFormat('hh:mm a').format(time);
    }
    return DateFormat('dd/MM/yy').format(time);
  }
}
