import 'package:flutter/material.dart';
import 'package:provider_migrante_demo/res/components/custom_app_bar.dart';
import 'package:provider_migrante_demo/res/theme/base_theme.dart';

class EbookScreen extends StatefulWidget {
  const EbookScreen({super.key});

  @override
  State<EbookScreen> createState() => _EbookScreenState();
}

class _EbookScreenState extends State<EbookScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: "Ebooks", backgroundColor: appTheme.active2, context: context,),
    );
  }
}
