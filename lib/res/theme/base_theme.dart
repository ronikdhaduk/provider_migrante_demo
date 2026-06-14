import 'package:flutter/material.dart';

class BaseTheme {
  // Color get backGroundColor => fromHex('#6e3e92');
  Color get backGroundColor => fromHex('#009575');

  Color get backGroundColorGreen => fromHex('#4baf67');

  Color get foramTitleGroundColor => fromHex('#b662f5');

  Color get forumBackGround => fromHex('#6c3e91');

  Color get textButton => fromHex('#787878');

  Color get upgradeButton => fromHex('#F08686');

  Color get white => fromHex('#FFFFFFFF');

  Color get black => fromHex('#000000');

  Color get red => fromHex('#FF0000');

  Color get senderColor => fromHex('#d9fdd3');

  Color get chatBragroundColor => fromHex('#efeae2');

  Color get textColorOnBoarding => fromHex('#5D777D');

  Color get notActive => fromHex('#e1d6e6');

  // Color get active => fromHex('#009575');
  Color get active => fromHex('#18332C');

  Color get active2 => fromHex('#005240');

  Color get popUpSelected => fromHex('#00BA93');


  // Color get buttonGreen => fromHex('#3db06d');
  Color get buttonGreen => fromHex('#009575');
  Color get eyeOnOff => fromHex('#1C1B1F');

  Color get textColor1 => fromHex('#383838');

  Color get outLineBorderEditTextColor => fromHex('#D9D9D9');

  Color get editTextBackgroundColor => fromHex('#FFFFFF');

  Color get textColor2 => fromHex('#262F31');

  Color get textColor3 => fromHex('#aeaeae');

  Color get borderColor => fromHex('#8e8e8e');

  Color get textColor4 => fromHex('#5f5f5f');

  Color get textColor5 => fromHex('#FCFCFC');

  Color get chatBorderColr => fromHex('#EEE5E9');

  Color get textColor6 => fromHex('#909090');

  void showCircularDialog(BuildContext context) {
    CircularDialog.showLoadingDialog(context);
  }
}

BaseTheme get appTheme => BaseTheme();

Color fromHex(String hexString) {
  final buffer = StringBuffer();
  if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
  buffer.write(hexString.replaceFirst('#', ''));
  return Color(int.parse(buffer.toString(), radix: 16));
}

class CircularDialog {
  static Future<void> showLoadingDialog(BuildContext context) {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return WillPopScope(
            child: Center(
              child: CircularProgressIndicator(color: appTheme.backGroundColor),
            ),
            onWillPop: () async {
              return false;
            });
      },
      barrierDismissible: false,
    );
  }
}

