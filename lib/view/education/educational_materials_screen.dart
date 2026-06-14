import 'package:flutter/material.dart';
import 'package:provider_migrante_demo/res/components/custom_app_bar.dart';
import 'package:provider_migrante_demo/res/theme/base_theme.dart';
class EducationalMaterialsScreen extends StatefulWidget {
  const EducationalMaterialsScreen({super.key});

  @override
  State<EducationalMaterialsScreen> createState() => _EducationalMaterialsScreenState();
}

class _EducationalMaterialsScreenState extends State<EducationalMaterialsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: "Materiales educativos", backgroundColor: appTheme.active2, context: context,),
    );
  }
}
