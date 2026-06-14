import 'package:flutter/material.dart';
import 'package:provider_migrante_demo/res/components/custom_app_bar.dart';
import 'package:provider_migrante_demo/res/theme/base_theme.dart';
class ChatDataScreen extends StatefulWidget {
  const ChatDataScreen({super.key});

  @override
  State<ChatDataScreen> createState() => _ChatDataScreenState();
}

class _ChatDataScreenState extends State<ChatDataScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: "Chat", backgroundColor: appTheme.active2, context: context,),
    );
  }
}
