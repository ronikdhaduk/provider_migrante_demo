import 'dart:developer';

import 'package:another_flushbar/flushbar.dart';
import 'package:another_flushbar/flushbar_route.dart';
import 'package:html/dom.dart' as html_dom;
import 'package:html/parser.dart' as html_parser;
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class Utils {


  static double get aspectRatioOfImage => Size(4, 3).aspectRatio;

  static void fieldFocusChange(BuildContext context, FocusNode current, FocusNode nextFocus){
    current.unfocus();
    FocusScope.of(context).requestFocus(nextFocus);
  }


  static toastMessage(String message) {
    Fluttertoast.showToast(msg: message);
  }

  static String convertDateTime(String dateTimeString) {
    DateTime dateTime = DateTime.parse(dateTimeString);
    String formattedDate = DateFormat('dd MMM yyyy').format(dateTime);
    return formattedDate;
  }

  static String parseHtmlString(String htmlString) {
    html_dom.Document document = html_parser.parse(htmlString);
    return document.body?.text ?? '';
  }

  static RichText buildRichText(String htmlText, BuildContext context) {
    List<TextSpan> textSpans = parseHtmlText(htmlText);

    return RichText(
      maxLines: 4,
      text: TextSpan(
        style: DefaultTextStyle.of(context).style,
        children: textSpans,
      ),
    );
  }

  static List<TextSpan> parseHtmlText(String htmlText) {
    List<TextSpan> textSpans = [];
    // Simulate simple parsing by splitting the string at '<' and '>'.
    List<String> parts = htmlText.split(RegExp(r'<\/?p>'));
    bool isBold = false;
    bool isItalic = false;

    for (String part in parts) {
      if (part.isEmpty) continue;

      if (part == '<b>') {
        isBold = true;
      } else if (part == "strong") {
        isBold = true;
      } else if (part == "/strong") {
        isBold = false;
      } else if (part == '</b>') {
        isBold = false;
      } else if (part == '<i>') {
        isItalic = true;
      } else if (part == '</i>') {
        isItalic = false;
      } else {
        // Apply formatting based on the tags.
        TextStyle textStyle = TextStyle(
          fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          fontStyle: isItalic ? FontStyle.italic : FontStyle.normal,
        );
        textSpans.add(TextSpan(text: part, style: textStyle));
      }
    }

    return textSpans;
  }

  static void flushBarErrorMessage(String message, BuildContext context) {
    showFlushbar(
        context: context,
        flushbar: Flushbar(
          forwardAnimationCurve: Curves.decelerate,
          margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          padding: EdgeInsets.all(15),
          duration: Duration(seconds: 3),
          flushbarPosition: FlushbarPosition.TOP,
          borderRadius: BorderRadius.circular(12),
          backgroundColor: Colors.red,
          reverseAnimationCurve: Curves.easeInOut,
          positionOffset: 20,
          icon: Icon(
            Icons.error,
            size: 28,
            color: Colors.white,
          ),
          message: message,

        )..show(context));
  }

  static snackBar(String message, BuildContext context) {
    return ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor: Colors.red, content: Text(message)));
  }


  static void launchEmail(String emailAddress) async {
    final String url = emailAddress.contains('@')
        ? 'mailto:$emailAddress'
        : 'tel:$emailAddress';
    log("My LogData ==> _launchEmail url $emailAddress");
    // final String url = 'mailto:$emailAddress';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  static Future<void> makeEmail(String emailAddress) async {
    final Uri launchUri = Uri(
      scheme: 'mailto',
      path: emailAddress,
    );
    log("emailAddress===> $emailAddress");
    await launchUrl(launchUri);
  }

  static Future<void> makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    log("phoneNumber===> $phoneNumber");
    await launchUrl(launchUri);
  }

  static Future<void> openGoogleMapsApp(String latitude, String longitude) async {
    String googleMapsAppUrl = "geo:$latitude,$longitude?q=$latitude,$longitude";
    Uri uri = Uri.parse(googleMapsAppUrl);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw "Could not launch Google Maps";
    }
  }
}
