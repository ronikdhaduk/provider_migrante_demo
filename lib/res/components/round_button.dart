import 'package:flutter/material.dart';
import 'package:provider_migrante_demo/res/theme/base_theme.dart';

class RoundButton extends StatelessWidget {
  final String title;
  final bool loading;
  final VoidCallback onPress;
  RoundButton({super.key, required this.title, this.loading = false, required this.onPress});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPress,
      child: Container(
        height: 40,
        width: 200,
        decoration: BoxDecoration(
          color: appTheme.buttonGreen,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(child: loading ? CircularProgressIndicator(color: Colors.white,) : Text(title, style: TextStyle(color: appTheme.white),)),
      ),
    );
  }
}
