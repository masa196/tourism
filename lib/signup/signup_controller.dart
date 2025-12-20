import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUpController extends GetxController {
  String? selectedGender;
  String? selectedCountry;

  bool obscureText1 = true;
    bool obscureText2 = true;

  List<IconData> eyeIcons = [Icons.remove_red_eye, Icons.visibility_off];

  void toggleObscureText1() {
    obscureText1 = !obscureText1;
    update();
  }
void toggleObscureText2() {
    obscureText2 = !obscureText2;
    update();
  }

  void selectGender(String? value) {
    selectedGender = value;
    update();
  }

  void selectCountry(String? value) {
    selectedCountry = value;
    update();
  }
}
