import 'package:flutter/material.dart';
import 'package:provider_migrante_demo/res/components/custom_app_bar.dart';
import 'package:provider_migrante_demo/res/theme/base_theme.dart';

class NotificationConfigure extends StatefulWidget {
  const NotificationConfigure({super.key});

  @override
  State<NotificationConfigure> createState() => _NotificationConfigureState();
}

class _NotificationConfigureState extends State<NotificationConfigure> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: "Configurar notificaciones", backgroundColor: appTheme.active2, showNotification: false, context: context),
    );
  }
}
