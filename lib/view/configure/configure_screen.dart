import 'package:flutter/material.dart';
import 'package:provider_migrante_demo/res/components/custom_app_bar.dart';
import 'package:provider_migrante_demo/res/theme/base_theme.dart';
import 'package:provider_migrante_demo/utils/routes/routes.dart';

class ConfigureScreen extends StatefulWidget {
  const ConfigureScreen({super.key});

  @override
  State<ConfigureScreen> createState() => _ConfigureScreenState();
}

class _ConfigureScreenState extends State<ConfigureScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: "Configurar", backgroundColor: appTheme.active2,showNotification: false, context: context),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: ListView(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  buildMenuItem("assets/images/v3/sobre.png", 'Perfil'),
                  buildMenuItem("assets/images/v3/notification.png", 'Notificaciones'),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
  Widget buildMenuItem(String icon, String title) {
    return Column(
      children: <Widget>[
        ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 25),
          leading: Image.asset(
            icon,
            color: appTheme.active,
            scale: 3.5,
          ),
          minLeadingWidth: 20,
          title: Text(
            title,
            style: TextStyle(color: appTheme.textColor2, fontFamily: "Onest", fontSize: 14, fontWeight: FontWeight.w400),
          ),
          trailing: (title == "Cerrar sesión" || title == "Borrar cuenta")
              ? SizedBox.shrink()
              : Image.asset(
            "assets/images/v3/right_arrow.png",
            scale: 3.5,
            color: appTheme.eyeOnOff,
          ),
          onTap: () {
            if (title == "Perfil") {
              Navigator.pushNamed(context, Routes.myProfileScreen);
            } else if (title == "Notificaciones") {
              Navigator.pushNamed(context, Routes.notificationConfigure);
            }
          },
        ),

        Divider(
          thickness: 1,
          height: 1,
          color: appTheme.chatBorderColr,
        ),
        // Divider after each ListTile
      ],
    );
  }
}
