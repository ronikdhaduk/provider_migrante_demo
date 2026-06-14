import 'package:flutter/material.dart';
import 'package:provider_migrante_demo/res/theme/base_theme.dart';
import 'package:provider_migrante_demo/utils/routes/routes.dart';

PreferredSizeWidget customAppBar({
  required BuildContext context,
  required String title,
  VoidCallback? onBack,
  bool showNotification = true,
  bool showBack = true,
  Color backgroundColor = Colors.white,
}) {
  return AppBar(
    elevation: 1.0,
    backgroundColor: backgroundColor,
    automaticallyImplyLeading: false,
    title: Row(
      children: [
        if (showBack) ...[
          InkWell(
            borderRadius: BorderRadius.circular(15),
            onTap: onBack ?? () => Navigator.pop(context),
            child: Image.asset("assets/images/v3/back_details.png", scale: 3.3),
          ),
          const SizedBox(width: 15),
        ],
        Text(
          title,
          style: TextStyle(
            fontFamily: "Onest",
            color: backgroundColor == Colors.white ? appTheme.black : Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
    actions: [
      if (showNotification)
        InkWell(
          onTap: () {
            Navigator.pushNamed(context, Routes.notificationScreen);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8),
            child: Image.asset("assets/images/v3/notification.png", scale: 3.5, color: backgroundColor == Colors.white ? Colors.black : Colors.white,),
          ),
        ),
      const SizedBox(width: 10.0),
    ],
  );
}
