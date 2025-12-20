import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {


  bool obscureText = true;
  
  List<IconData> eyeIcons = [Icons.remove_red_eye, Icons.visibility_off];

  void toggleObscureText() {
    obscureText = !obscureText;
    update();
  }
// void toggleObscureText2() {
//     obscureText2 = !obscureText2;
//     update();
//   }

  // void selectGender(String? value) {
  //   selectedGender = value;
  //   update();
  // }

  // void selectCountry(String? value) {
  //   selectedCountry = value;
  //   update();
  // }
}
