import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_migrante_demo/model/login_model_class.dart';
import 'package:provider_migrante_demo/utils/routes/routes.dart';
import 'package:provider_migrante_demo/utils/utils.dart';
import 'package:provider_migrante_demo/view_model/login_view_model.dart';

import '../repository/auth_repository.dart';

class AuthViewModel with ChangeNotifier{
  final authRepo = AuthRepository();

  bool isLoading = false;
  bool get loading => isLoading;

  setLoading(bool load) {
    isLoading = load;
    notifyListeners();
  }


  Future<void> loginApi(dynamic data, BuildContext context) async {
    setLoading(true);
    authRepo.loginApi(data).then((value) {
      setLoading(false);
      final userPreference = Provider.of<LoginViewModel>(context, listen: false);
      userPreference.saveUser(
        LoginModelClass(
          result: value['result'],
          message: value['message'],
          data: Data.fromJson(value['data']),
        ),
      );

      Utils.flushBarErrorMessage("Login Successfully", context);
      Navigator.pushNamedAndRemoveUntil(context, Routes.bottomMenuScreen, (route) => false,);

      log("loginApi Response===> $value");
    }).onError((error, stackTrace) {
      setLoading(false);
      Utils.flushBarErrorMessage("Login Failed", context);
      log("loginApi Error===> $error");
    });
  }

}