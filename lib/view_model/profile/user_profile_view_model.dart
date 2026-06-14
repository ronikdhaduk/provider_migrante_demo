import 'package:flutter/cupertino.dart';
import 'package:provider_migrante_demo/view_model/login_view_model.dart';

class UserProfileViewModel extends ChangeNotifier{
  String? profileImage;
  String? email;
  String? userName;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  setLoading(bool load) {
    _isLoading = load;
    notifyListeners();
  }

  Future<void> getUserData() async {
    setLoading(true);

    final value = await LoginViewModel().getUser();

    profileImage = value?.data?.profileImage;
    email = value?.data?.email;
    userName = value?.data?.name;

    debugPrint("profileImage: $profileImage, email: $email, userName: $userName");

    setLoading(false);
  }
}