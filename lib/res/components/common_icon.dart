import 'package:flutter/material.dart';

import '../theme/base_theme.dart';

class CommonIcon {

  static loadingWidget() {
    return Center(child: CircularProgressIndicator(),);
  }

  static shareIcon({required VoidCallback onTap, Color color = Colors.white, bool icon = false, double borderWidth = 0.6, double size = 30.0, String image = "images/v3/share.png"}){
    return InkWell(
      borderRadius: BorderRadius.circular(100),
      onTap: onTap,
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: color, width: borderWidth)
        ),
        child: Align(
            alignment: Alignment.center,
            child: icon ? Icon(Icons.share, size: 15, color: color,) : Image.asset(image, scale: 3,height: 13,color: color,)
        ),
      ),
    );
  }

  static callIcon({required VoidCallback onTap, Color color = Colors.black, bool icon = true, double borderWidth = 0.6, double size = 30.0, String image = "images/v3/call.png"}){
    return InkWell(
      borderRadius: BorderRadius.circular(100),
      onTap: onTap,
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: color, width: borderWidth)
        ),
        child: Align(
            alignment: Alignment.center,
            child: icon ? Icon(Icons.call, size: 15, color: color,) : Image.asset(image, scale: 3,height: 13,color: color,)
        ),
      ),
    );
  }

  static eMailIcon({required VoidCallback onTap, Color color = Colors.black, bool icon = true, double borderWidth = 0.6, double size = 30.0, String image = "images/v3/mail.png"}){
    return InkWell(
      borderRadius: BorderRadius.circular(100),
      onTap: onTap,
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: color, width: borderWidth)
        ),
        child: Align(
            alignment: Alignment.center,
            child: icon ? Icon(Icons.email, size: 15, color: color,) : Image.asset(image, scale: 3,height: 13,color: color,)
        ),
      ),
    );
  }

  static editIcon({required VoidCallback onTap, Color color = Colors.white, bool icon = true, double borderWidth = 0.6, double size = 39.0, String image = "images/v3/mail.png"}){
    return InkWell(
      borderRadius: BorderRadius.circular(100),
      onTap: onTap,
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: Color(0xFF00BA93),
            border: Border.all(color: color, width: borderWidth)
        ),
        child: Align(
            alignment: Alignment.center,
            child: icon ? Icon(Icons.edit_rounded, size: 17, color: color,) : Image.asset(image, scale: 3,color: color,)
        ),
      ),
    );
  }

  static favIcon({required VoidCallback onTap, required bool icon, double borderWidth = 0.6}){
    return InkWell(
      borderRadius: BorderRadius.circular(100),
      onTap: onTap,
      child: Container(
        height: 30,
        width: 30,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: icon ? appTheme.buttonGreen : Colors.white.withOpacity(0.8), width: borderWidth)
        ),
        child: Align(
            alignment: Alignment.center,
            child: Icon(icon ? Icons.bookmark : Icons.bookmark_border, size: 15, color: icon ? appTheme.buttonGreen : Colors.white.withOpacity(0.8),)),
      ),
    );
  }


  static favDetailsIcon({required VoidCallback onTap, double iconSize = 30, required bool icon, double borderWidth = 0.6}){
    return InkWell(
      borderRadius: BorderRadius.circular(100),
      onTap: onTap,
      child: Container(
        height: iconSize,
        width: iconSize,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: icon ? appTheme.buttonGreen : appTheme.active.withOpacity(0.5), width: borderWidth)
        ),
        child: Align(
            alignment: Alignment.center,
            child: Icon(icon ? Icons.bookmark : Icons.bookmark_border, size: iconSize / 2, color: icon ? appTheme.buttonGreen : appTheme.active.withOpacity(0.5),)),
      ),
    );
  }

  static playIcon({required VoidCallback onTap, double iconSize = 40, required bool icon, double borderWidth = 0.6}){
    return InkWell(
      borderRadius: BorderRadius.circular(100),
      onTap: onTap,
      child: Container(
        height: iconSize,
        width: iconSize,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: appTheme.buttonGreen,
          // border: Border.all(color: icon ? appTheme.buttonGreen : appTheme.active.withOpacity(0.5), width: borderWidth)
        ),
        child: Align(
            alignment: Alignment.center,
            child: Icon(icon ? Icons.stop_rounded : Icons.play_arrow_rounded, size: iconSize / 2 + 5, color: Colors.white)),
      ),
    );
  }

  static favISDetailsIcon({required VoidCallback onTap, double iconSize = 30, required bool icon, double borderWidth = 0.6}){
    return InkWell(
      borderRadius: BorderRadius.circular(100),
      onTap: onTap,
      child: Container(
        height: iconSize,
        width: iconSize,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color:icon ? appTheme.buttonGreen : appTheme.active.withOpacity(0.5), width: borderWidth)
        ),
        child: Align(
            alignment: Alignment.center,
            child: Icon(icon ? Icons.favorite : Icons.favorite_border, size: iconSize / 2 , color: icon ? appTheme.buttonGreen : appTheme.active.withOpacity(0.5),)),
      ),
    );
  }



}