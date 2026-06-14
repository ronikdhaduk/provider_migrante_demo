
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:provider_migrante_demo/model/login_model_class.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginViewModel with ChangeNotifier{

  Future<bool> saveUser(LoginModelClass user)async{
    final SharedPreferences sp  = await  SharedPreferences.getInstance();
    sp.setString("accessToken", user.data?.accessToken ?? "");
    sp.setString("userData", jsonEncode(user.data));
    notifyListeners();
    return true;
  }

  Future<LoginModelClass?> getUser() async {
    final SharedPreferences sp = await SharedPreferences.getInstance();
    final String? userDataString = sp.getString("userData");

    if (userDataString != null) {
      final Map<String, dynamic> userMap = jsonDecode(userDataString);
      return LoginModelClass.fromJson({'data': userMap});
    } else {
      return null;
    }
  }


  Future<bool> remove()async{
    final SharedPreferences sp = await SharedPreferences.getInstance();
    return sp.clear();
  }

}