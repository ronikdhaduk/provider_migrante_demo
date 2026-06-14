import 'package:flutter/material.dart';
import 'package:provider_migrante_demo/view/bottom_menu_screen.dart';
import 'package:provider_migrante_demo/view/chat_data_screen.dart';
import 'package:provider_migrante_demo/view/configure/configure_screen.dart';
import 'package:provider_migrante_demo/view/configure/my_profile_screen.dart';
import 'package:provider_migrante_demo/view/configure/notification_configure.dart';
import 'package:provider_migrante_demo/view/currency_converter_screen.dart';
import 'package:provider_migrante_demo/view/education/educational_materials_screen.dart';
import 'package:provider_migrante_demo/view/education/funcnality/ebook/ebook_screen.dart';
import 'package:provider_migrante_demo/view/education/funcnality/podcast/prod_cast_screen.dart';
import 'package:provider_migrante_demo/view/education/funcnality/video/video_screen.dart';
import 'package:provider_migrante_demo/view/first_bottom_page_screen.dart';
import 'package:provider_migrante_demo/view/login_screen.dart';
import 'package:provider_migrante_demo/view/notification_screen.dart';
import 'package:provider_migrante_demo/view/profile/user_profile_screen.dart';
import 'package:provider_migrante_demo/view/profile/red_de_emp_screen.dart';
import 'package:provider_migrante_demo/view/register_screen.dart';
import 'package:provider_migrante_demo/view/second_bottom_page_screen.dart';
import 'package:provider_migrante_demo/view/splash_screen.dart';
import 'package:provider_migrante_demo/view/third_bottom_page_screen.dart';

class Routes {
  static const String splashScreen = "splash_screen";
  static const String login = "login_screen";
  static const String register = "register_screen";
  static const String bottomMenuScreen = "bottom_menu_screen";
  static const String firstBottomPageScreen = "first_bottom_page_screen";
  static const String secondBottomPageScreen = "second_bottom_page_screen";
  static const String thirdBottomPageScreen = "third_bottom_page_screen";
  static const String currencyConverterScreen = "currency_converter_screen";
  static const String redDeEmpScreen = "red_de_emp_screen";
  static const String educationalMaterialsScreen = "educational_materials_screen";
  static const String chatDataScreen = "chatData_screen";
  static const String userProfileScreen = "user_profile_screen";
  static const String configureScreen = "configure_screen";
  static const String myProfileScreen = "my_profile_screen";
  static const String notificationConfigure = "notification_configure";
  static const String videoScreen = "video_screen";
  static const String ebookScreen = "ebook_screen";
  static const String prodCastScreen = "prod_cast_screen";

  static const String notificationScreen = "notification_screen";

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splashScreen:
        return MaterialPageRoute(builder: (context) => SplashScreen());
      case login:
        return MaterialPageRoute(builder: (context) => LoginScreen());
      case register:
        return MaterialPageRoute(builder: (context) => RegisterScreen());
      case bottomMenuScreen:
        return MaterialPageRoute(builder: (context) => BottomMenuScreen());
      case firstBottomPageScreen:
        return MaterialPageRoute(builder: (context) => FirstBottomPageScreen());
      case secondBottomPageScreen:
        return MaterialPageRoute(builder: (context) => SecondBottomPageScreen());
      case thirdBottomPageScreen:
        return MaterialPageRoute(builder: (context) => ThirdBottomPageScreen());
      case currencyConverterScreen:
        return MaterialPageRoute(builder: (context) => CurrencyConverterScreen());
      case redDeEmpScreen:
        return MaterialPageRoute(builder: (context) => RedDeEmpScreen());
      case educationalMaterialsScreen:
        return MaterialPageRoute(builder: (context) => EducationalMaterialsScreen());
      case chatDataScreen:
        return MaterialPageRoute(builder: (context) => ChatDataScreen());
      case userProfileScreen:
        return MaterialPageRoute(builder: (context) => UserProfileScreen());
      case configureScreen:
        return MaterialPageRoute(builder: (context) => ConfigureScreen());
      case myProfileScreen:
        return MaterialPageRoute(builder: (context) => MyProfileScreen());
      case notificationConfigure:
        return MaterialPageRoute(builder: (context) => NotificationConfigure());
      case videoScreen:
        return MaterialPageRoute(builder: (context) => VideoScreen());
      case ebookScreen:
        return MaterialPageRoute(builder: (context) => EbookScreen());
      case prodCastScreen:
        return MaterialPageRoute(builder: (context) => ProdCastScreen());

      case notificationScreen:
        return MaterialPageRoute(builder: (context) => NotificationScreen());

      default:
        return MaterialPageRoute(builder: (context) {
          return Scaffold(
            body: Center(
              child: Text("No Route defined"),
            ),
          );
        });
    }
  }
}
