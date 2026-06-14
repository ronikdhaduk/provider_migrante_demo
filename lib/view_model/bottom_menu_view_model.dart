import 'package:flutter/material.dart';
import 'package:provider_migrante_demo/view/chat_data_screen.dart';
import 'package:provider_migrante_demo/view/education/educational_materials_screen.dart';
import 'package:provider_migrante_demo/view/profile/user_profile_screen.dart';
import 'package:provider_migrante_demo/view/profile/red_de_emp_screen.dart';
import '../view/first_bottom_page_screen.dart';
import '../view/second_bottom_page_screen.dart';
import '../view/third_bottom_page_screen.dart';
import '../view/currency_converter_screen.dart';

class BottomMenuViewModel extends ChangeNotifier {
  int _pageIndex = 0;
  int get pageIndex => _pageIndex;

  int _selectedIndex = -1;
  int get selectedIndex => _selectedIndex;

  final List<Widget> _pages = [
    FirstBottomPageScreen(),
    SecondBottomPageScreen(),
    ThirdBottomPageScreen(),

  ];
  List<Widget> get pages => _pages;

  final List<Widget> _selectedPage = [
    CurrencyConverterScreen(),
    RedDeEmpScreen(),
    EducationalMaterialsScreen(),
    ChatDataScreen(),
    UserProfileScreen(),
  ];

  List<Widget> get selectedPage => _selectedPage;

  void updatePageIndex(int index) {
    _pageIndex = index;
    notifyListeners();
  }

  void updateSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }
}
