import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_migrante_demo/res/theme/base_theme.dart';
import 'package:provider_migrante_demo/view_model/bottom_menu_view_model.dart';

class BottomMenuScreen extends StatelessWidget {
  BottomMenuScreen({super.key});

  final List<Map<String, String>> menuItems = [
    {"icon": "assets/images/v3/convertidor.png", "title": "Convertidor de monedas"},
    {"icon": "assets/images/v3/read_emp.png", "title": "Red de empleo"},
    {"icon": "assets/images/v3/video.png", "title": "Materiales educativos"},
    {"icon": "assets/images/v3/chat_ai.png", "title": "Chat IA"},
    {"icon": "assets/images/v3/profile_pop.png", "title": "Perfil"},
  ];

  Future<bool> _onWillPop(BuildContext context) async {
    return (await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Advertencia!'),
        content: Text('¿Realmente quieres salir de la aplicación?'),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.0),
        ),
        actionsPadding: EdgeInsets.zero,
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            style: TextButton.styleFrom(
              backgroundColor: appTheme.backGroundColor,
              foregroundColor: Colors.white,
            ),
            child: Text('No'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(
              backgroundColor: appTheme.backGroundColor,
              foregroundColor: Colors.white,
            ),
            child: Text('Yes'),
          ),
          SizedBox(width: 10),
        ],
      ),
    )) ??
        false;
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<BottomMenuViewModel>(
      builder: (context, viewModel, child) {
        return WillPopScope(
          onWillPop: () => _onWillPop(context),
          child: Scaffold(
            backgroundColor: appTheme.white,
            bottomNavigationBar: buildMyNavBar(context, viewModel),
            body: viewModel.pages[viewModel.pageIndex.clamp(0, viewModel.pages.length - 1)],
          ),
        );
      },
    );
  }

  Widget buildMyNavBar(BuildContext context, BottomMenuViewModel viewModel) {
    return SafeArea(
      child: SizedBox(
        height: 70,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            buildNavItem(context, viewModel, 0, 'Noticias', 'assets/images/v3/note_selected.png', 'assets/images/v3/note_selected.png'),
            buildNavItem(context, viewModel, 1, 'Paises', 'assets/images/v3/paises.png', 'assets/images/v3/paises_selected.png'),
            buildNavItem(context, viewModel, 2, 'Organizaciones', 'assets/images/v3/organizaciones.png', 'assets/images/v3/organizaciones_selected.png'),
            buildNavItem(context, viewModel, 3, 'Recursos', 'assets/images/v3/recursos.png', 'assets/images/v3/recursos_selected.png'),
          ],
        ),
      ),
    );
  }

  Widget buildNavItem(
      BuildContext context,
      BottomMenuViewModel viewModel,
      int index,
      String label,
      String icon,
      String iconSelected,
      ) {
    final isSelected = viewModel.pageIndex == index;
    return InkWell(
      onTap: () {
        if (index == 3) {
          _showPopupNearFAB(context, viewModel);
        } else {
          viewModel.updatePageIndex(index);
        }
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.fromLTRB(0, 12, 0, 4),
            child: Image.asset(
              isSelected ? iconSelected : icon,
              height: 20,
              width: 20,
              color: isSelected ? appTheme.black : appTheme.active2.withOpacity(0.5),
            ),
          ),
          if (isSelected)
            Container(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: appTheme.red, width: 2.0),
                ),
              ),
            ),
          Text(label, style: TextStyle(color: isSelected ? appTheme.black : appTheme.active2.withOpacity(0.5))),
        ],
      ),
    );
  }

  void _showPopupNearFAB(BuildContext context, BottomMenuViewModel viewModel) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Stack(
          children: [
            Positioned(
              bottom: 80,
              right: 20,
              child: Material(
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 5,
                child: Container(
                  width: 220,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(menuItems.length, (index) {
                      bool isSelected = viewModel.selectedIndex == index;
                      return InkWell(
                        onTap: () {
                          viewModel.updateSelectedIndex(index);
                          Navigator.of(context).pop();
                          Navigator.push(context, MaterialPageRoute(builder: (context) => viewModel.selectedPage[viewModel.selectedIndex],));

                        },
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                          decoration: BoxDecoration(
                            color: isSelected ? appTheme.popUpSelected : Colors.transparent,
                            borderRadius: index == 0
                                ? BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12))
                                : index == menuItems.length - 1
                                ? BorderRadius.only(bottomLeft: Radius.circular(12), bottomRight: Radius.circular(12))
                                : BorderRadius.zero,
                          ),
                          child: Row(
                            children: [
                              Image.asset(
                                menuItems[index]['icon']!,
                                height: 23,
                                color: isSelected ? appTheme.white : appTheme.active,
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  menuItems[index]['title']!,
                                  style: TextStyle(
                                    color: isSelected ? appTheme.white : appTheme.active,
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                    fontFamily: 'Onest',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
