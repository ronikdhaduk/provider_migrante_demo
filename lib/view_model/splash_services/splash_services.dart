
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:provider_migrante_demo/model/login_model_class.dart';
import 'package:provider_migrante_demo/utils/routes/routes.dart';
import 'package:provider_migrante_demo/view_model/login_view_model.dart';


class SplashServices {
  Future<LoginModelClass?> getUserData() => LoginViewModel().getUser();

  void checkAuthentication(BuildContext context)async{
    getUserData().then((value)async{
      log("token==> ${value?.data?.accessToken}");

      if(value?.data?.accessToken == null || value?.data?.accessToken == ""){
        await Future.delayed(Duration(seconds: 3));
        Navigator.pushNamed(context, Routes.login);
      }else{
        await Future.delayed(Duration(seconds: 3));
        Navigator.pushNamed(context, Routes.bottomMenuScreen);
      }

    }).onError((error, stackTrace){
      log("checkAuthentication Error==> $error");
    });
  }

}