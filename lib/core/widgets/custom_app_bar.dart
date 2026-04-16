import 'dart:ui';
import 'package:khatwabekatwa/core/utils/extensions/app_extensions.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.shopName,
    this.backgroundColor,
    this.iconColor,
    this.titleStyle,
    this.showBackButton = true,
    this.actions,
  });

  final String shopName;
  final Color? backgroundColor;
  final Color? iconColor;
  final TextStyle? titleStyle;
  final bool showBackButton;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent, // MADE TRANSPARENT FOR PREMIUM LOOK
      elevation: 0,
      flexibleSpace: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              color: (backgroundColor ?? Colors.white).withOpacity(0.5),
              border: Border(
                bottom: BorderSide(
                  color: Colors.white.withOpacity(0.2),
                  width: 1,
                ),
              ),
            ),
          ),
        ),
      ),
      leading: showBackButton 
          ? IconButton(
              icon: Icon(Icons.arrow_back_ios, color: iconColor ?? Colors.black),
              onPressed: () => context.popScreen(),
            )
          : null,
      automaticallyImplyLeading: false,
      title: Text(
        shopName, 
        style: titleStyle ?? AppTextStyles.title20BlackW600.copyWith(letterSpacing: 0.5),
      ),
      centerTitle: true,
      actions: actions,
    );
  }
  
  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
