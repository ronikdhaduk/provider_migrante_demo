import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_migrante_demo/res/components/round_button.dart';
import 'package:provider_migrante_demo/utils/routes/routes.dart';
import 'package:provider_migrante_demo/utils/utils.dart';
import 'package:provider_migrante_demo/view_model/auth_view_model.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  ValueNotifier<bool> hidePassword = ValueNotifier<bool>(true);

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  FocusNode emailFocusNode = FocusNode();
  FocusNode passwordFocusNode = FocusNode();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();

    emailController.dispose();
    passwordController.dispose();

    emailFocusNode.dispose();
    passwordFocusNode.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authViewModel = Provider.of<AuthViewModel>(context);
    final height = MediaQuery.of(context).size.height * 1;
    return Scaffold(
      appBar: AppBar(
        title: Text("Login"),
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        centerTitle: true,
      ),
      body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextFormField(
                  controller: emailController,
                  focusNode: emailFocusNode,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(labelText: "Email", prefixIcon: Icon(Icons.email_outlined)),
                  onFieldSubmitted: (value) {
                    Utils.fieldFocusChange(context, emailFocusNode, passwordFocusNode);
                  },
                ),
                ValueListenableBuilder(
                  valueListenable: hidePassword,
                  builder: (context, value, child) {
                    return TextFormField(
                      controller: passwordController,
                      focusNode: passwordFocusNode,
                      obscureText: hidePassword.value,
                      obscuringCharacter: "*",
                      decoration: InputDecoration(
                          labelText: "Password",
                          prefixIcon: Icon(Icons.lock_open),
                          suffixIcon: IconButton(
                              onPressed: () {
                                hidePassword.value = !hidePassword.value;
                              },
                              icon: Icon(hidePassword.value ? Icons.visibility_off_outlined : Icons.visibility))),
                    );
                  },
                ),
                SizedBox(height: height * .1),

                RoundButton(
                  title: 'Login',
                  loading: authViewModel.loading,
                  onPress: () {
                    if(emailController.text.isEmpty){
                      Utils.flushBarErrorMessage("Please enter email", context);
                    }else if(passwordController.text.isEmpty){
                      Utils.flushBarErrorMessage("Please enter password", context);
                    }else if(passwordController.text.length < 6){
                      Utils.flushBarErrorMessage("Please enter 6 digit password", context);
                    }else{
                      log("api hit");
                      Map data = {
                        "email" : emailController.text.toString(),
                        "password" : passwordController.text.toString(),
                      };
                      authViewModel.loginApi(data, context);
                    }
                  },
                ),

                SizedBox(height: height * .05),
                InkWell(
                  onTap: (){
                    Navigator.pushNamed(context, Routes.register);
                  },
                  child: Text("Don't have an account? Sign Up"),
                )

              ],
            ),
          )),
    );
  }
}
