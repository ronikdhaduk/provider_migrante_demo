import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_migrante_demo/model/login_model_class.dart';
import 'package:provider_migrante_demo/res/app_url.dart';
import 'package:provider_migrante_demo/res/theme/base_theme.dart';
import 'package:provider_migrante_demo/utils/routes/routes.dart';
import 'package:provider_migrante_demo/view_model/login_view_model.dart';
import 'package:provider_migrante_demo/view_model/profile/user_profile_view_model.dart';
class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {

  String? profileImage, email, userName;

  Future<void> getUserData() async {
     await LoginViewModel().getUser().then((value){
       profileImage = value?.data?.profileImage;
       email = value?.data?.email;
       userName = value?.data?.name;

       log("profileImage: $profileImage, email: $email, userName: $userName");
     });
  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Provider.of<UserProfileViewModel>(context, listen: false).getUserData();
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 1.0,
        backgroundColor: appTheme.active2,
        title: Row(
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(15),
              onTap: () {
                Navigator.pop(context);
              },
              child: Image.asset("assets/images/v3/back_details.png", scale: 3.3),
            ),
            SizedBox(width: 15),
            Text(
              "Perfil",
              style: TextStyle(
                fontFamily: "Onest",
                fontWeight: FontWeight.w400,
                color: Colors.white
              ),
            ),
          ],
        ),
        automaticallyImplyLeading: false,
        actions: [
          Row(
            children: [
              InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, Routes.notificationScreen);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8.0, vertical: 8),
                    child: Image.asset(
                      "assets/images/v3/notification.png",
                      scale: 3.5,
                    ),
                  )),
              SizedBox(
                width: 20.0,
              ),
              InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, Routes.configureScreen);
                    },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 4.0, vertical: 8),
                    child: Image.asset(
                      "assets/images/v3/setting.png",
                      scale: 3.5,
                    ),
                  )),


            ],
          ),

          // IconButton(onPressed: () => {
          //   Get.to(NotificationScreen())
          // }, icon: Icon(Icons.notifications,color: appTheme.backGroundColor,)),
          // IconButton(onPressed: () => {
          //   Get.to(NotificationScreen())
          // }, icon: Icon(Icons.notifications,color: appTheme.backGroundColor,)),
          SizedBox(
            width: 10.0,
          ),
        ],
      ),
      body: Consumer<UserProfileViewModel>(builder: (context, value, child) {
        if(value.isLoading){
          return Center(child: CircularProgressIndicator());
        }
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [

              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: double.infinity,
                    height: 180,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("assets/images/v3/banner.png"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  // Profile Image
                  Positioned(
                    bottom: -50,
                    left: 20,
                    child: Container(
                      padding: EdgeInsets.all(3.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: ClipOval(
                        child: value.profileImage == null
                            ? Image.asset(
                          "assets/images/profile_icon_new.png",
                          height: 100,
                          width: 100,
                          fit: BoxFit.cover,
                        )
                            : CachedNetworkImage(
                          height: 100,
                          width: 100,
                          imageUrl: value.profileImage.toString().startsWith("http")
                              ? '${value.profileImage}'
                              : '$baseImageUrl${value.profileImage}',
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Center(
                            child: CircularProgressIndicator(color: appTheme.backGroundColor),
                          ),
                          errorWidget: (context, url, error) => CachedNetworkImage(
                            height: 100,
                            width: 100,
                            imageUrl: value.profileImage.toString().startsWith("http")
                                ? '${value.profileImage}'
                                : '$baseImageUrl${value.profileImage}',
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Center(
                              child: CircularProgressIndicator(color: appTheme.backGroundColor),
                            ),
                            errorWidget: (context, url, error) => Icon(Icons.photo),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 28.0),
                  child: Column(
                    children: [
                      SizedBox(height: 50),
                      Text(
                        value.userName ?? "",
                        style: TextStyle(color: appTheme.black, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 5),
                      Text(
                        value.email ?? "",
                        style: TextStyle(color: appTheme.textColor1, fontSize: 12, fontWeight: FontWeight.w400),
                      ),
                      SizedBox(height: 15),
                    ],
                  ),
                ),
              ),

              Center(
                child: ListView(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    buildMenuItem("assets/images/v3/red_emp.png", 'Red de empleo'),
                    buildMenuItem("assets/images/v3/recursos_guardados.png", 'Recursos Guardados'),
                    buildMenuItem("assets/images/v3/colaboradores.png", 'Colaboradores'),
                    buildMenuItem("assets/images/v3/sobre.png", 'Sobre Migrante app'),
                    buildMenuItem("assets/images/v3/terms.png", 'Términos y condiciones'),
                    buildMenuItem("assets/images/v3/setting.png", 'Configurar'),
                    buildMenuItem("assets/images/v3/cerrar.png", 'Cerrar sesión'),
                  ],
                ),
              )
            ],
          ),
        );
      },),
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
            height: 20,
            fit: BoxFit.contain,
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
            if (title == "Red de empleo") {
              Navigator.pushNamed(context, Routes.redDeEmpScreen);
            } else if (title == "Recursos Guardados") {
              // Get.to(() => FourthBottomNavScreen());
            } else if (title == "Colaboradores") {
              // Get.to(() => CollaboratorsScreen());
            } else if (title == "Sobre Migrante app") {
              // Get.to(() => AboutTheAppScreen());
            } else if (title == "Términos y condiciones") {
              // Get.to(() => TermsAndConditionsScreen());
            } else if (title == "Configurar") {
              Navigator.pushNamed(context, Routes.configureScreen);
            } else if (title == "Cerrar sesión") {
              logOut();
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

  Future<void> logOut()async{
    await LoginViewModel().remove();
    Navigator.pushNamedAndRemoveUntil(context, Routes.login, (route) => false,);
  }
}
