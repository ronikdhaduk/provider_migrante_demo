import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_migrante_demo/utils/routes/routes.dart';
import 'package:provider_migrante_demo/view_model/auth_view_model.dart';
import 'package:provider_migrante_demo/view_model/bottom_menu_view_model.dart';
import 'package:provider_migrante_demo/view_model/first_bottom_view_model.dart';
import 'package:provider_migrante_demo/view_model/login_view_model.dart';
import 'package:provider_migrante_demo/view_model/profile/red_de_emp_view_model.dart';
import 'package:provider_migrante_demo/view_model/second_bottom_view_model.dart';
import 'package:provider_migrante_demo/view_model/third_bottom_view_model.dart';

import 'view_model/profile/user_profile_view_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
      ChangeNotifierProvider(create: (context) => AuthViewModel()),
      ChangeNotifierProvider(create: (context) => LoginViewModel()),
      ChangeNotifierProvider(create: (context) => BottomMenuViewModel()),
      ChangeNotifierProvider(create: (context) => FirstBottomViewModel()),
      ChangeNotifierProvider(create: (context) => SecondBottomViewModel()..countryListApi(text: "")),
      ChangeNotifierProvider(create: (context) => ThirdBottomViewModel()..countryListApi(text: "")),
      ChangeNotifierProvider(create: (context) => UserProfileViewModel()),
      ChangeNotifierProvider(create: (context) => RedDeEmpViewModel()),
    ],
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          hoverColor: Colors.white,
          scaffoldBackgroundColor: Colors.white,
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white,
            )
          ),
          useMaterial3: true,
        ),
        initialRoute: Routes.splashScreen,
        onGenerateRoute: Routes.generateRoute,
      ),
    );
  }
}