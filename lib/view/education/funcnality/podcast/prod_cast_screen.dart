import 'package:flutter/material.dart';
import 'package:provider_migrante_demo/res/components/custom_app_bar.dart';
import 'package:provider_migrante_demo/res/theme/base_theme.dart';
class ProdCastScreen extends StatefulWidget {
  const ProdCastScreen({super.key});

  @override
  State<ProdCastScreen> createState() => _ProdCastScreenState();
}

class _ProdCastScreenState extends State<ProdCastScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: "Podcast", backgroundColor: appTheme.active2, context: context,),
    );
  }
}
