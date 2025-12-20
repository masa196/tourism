import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:flutter/cupertino.dart';

import '../splash/native_service/secure_storage.dart';
import 'signup_controller.dart';
import 'signup_service.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

//QWErty!@#45
class _SignUpState extends State<SignUp> {
  final SignUpController _signUpController = Get.put(SignUpController());
  final formKey = GlobalKey<FormState>();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController country = TextEditingController();
  TextEditingController age = TextEditingController();
  //List<String> phoneNumbers = [];
  String? selectedGender;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.cyan,
        title: Text(
          'Sign Up',
          style: TextStyle(
              color: Colors.cyan, fontFamily: 'Schuyler', fontSize: 24),
        ),
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Container(
                width: double.infinity,
                height: 220,
                decoration: const BoxDecoration(
                  color: Colors.white,
                ),
                child: Image.asset('assets/images/login1.jpg'),
              ),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(70),
                    gradient: const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color.fromARGB(255, 79, 174, 187),
                        Colors.white,
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
              padding: const EdgeInsets.only(top: 180, left: 35, right: 35),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(color: Colors.blue, width: 2),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black,
                      offset: Offset(0, 7),
                      blurRadius: 40,
                    ),
                  ],
                ),
                width: double.infinity,
                height: 500,
                child: SingleChildScrollView(
                  child: GetBuilder<SignUpController>(
                    builder: (_) => Form(
                      key: formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 10,
                          ),
                          SizedBox(
                            width: 250,
                            child: TextFormField(
                              controller: name,
                              decoration: const InputDecoration(
                                  hintText: 'user name ',
                                  hintStyle: TextStyle(
                                      fontSize: 16,
                                      fontStyle: FontStyle.italic),
                                  icon: Icon(
                                    Icons.person_pin_rounded,
                                    size: 20,
                                  )),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return ' enter your name';
                                }
                                // if (!value.startsWith('09')) {
                                //   return 'Phone must start with 09';
                                // }
                                if (value.contains(RegExp(r'\d'))) {
                                  return 'Name should not contain numbers';
                                }
                                if (value.length >= 10) {
                                  return 'user name too long';
                                }
                                return null; //
                              },
                            ),
                          ),
                          SizedBox(
                            width: 250,
                            child: TextFormField(
                              controller: age,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                  hintText: ' age',
                                  hintStyle: TextStyle(
                                      fontSize: 16,
                                      fontStyle: FontStyle.italic),
                                  icon: Icon(
                                    Icons.cake,
                                    size: 20,
                                  )),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return ' enter your age';
                                }
                                final int ageValue = int.tryParse(value) ?? 0;
                                if (ageValue < 18 || ageValue > 90) {
                                  return 'Age must be between 18 and 90';
                                }

                                return null; //
                              },
                            ),
                          ),
                          SizedBox(
                            width: 250,
                            child: TextFormField(
                              controller: email,
                              decoration: const InputDecoration(
                                  hintText: 'Email ',
                                  hintStyle: TextStyle(
                                      fontSize: 16,
                                      fontStyle: FontStyle.italic),
                                  icon: Icon(
                                    Icons.email,
                                    size: 20,
                                  )),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return ' enter email';
                                }

                                if (value.length >= 25) {
                                  return 'email too long';
                                }
                                return null; //
                              },
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          SizedBox(
                            width: 250,
                            child: DropdownButtonFormField(
                              decoration: const InputDecoration(
                                hintText: 'gender',
                                hintStyle: TextStyle(
                                  fontSize: 16,
                                  fontStyle: FontStyle.italic,
                                ),
                                icon: Icon(
                                  Icons.person_2_outlined,
                                  size: 20,
                                ),
                              ),
                              value:
                                  selectedGender, // متغير يخزن القيمة المختارة
                              items: const [
                                DropdownMenuItem(
                                    value: 'female', child: Text('female')),
                                DropdownMenuItem(
                                    value: 'male', child: Text('male')),
                              ],
                              onChanged: (value) {
                                setState(() {
                                  selectedGender = value;
                                });
                              },
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return ' choose your gender ';
                                }
                                return null;
                              },
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          SizedBox(
                            width: 250,
                            child: TextFormField(
                              controller: country,
                              decoration: const InputDecoration(
                                  hintText: 'country ',
                                  hintStyle: TextStyle(
                                      fontSize: 16,
                                      fontStyle: FontStyle.italic),
                                  icon: Icon(
                                    Icons.location_on,
                                    size: 20,
                                  )),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return ' choose a country';
                                }

                                return null; //
                              },
                            ),
                          ),
                          SizedBox(
                            width: 250,
                            child: TextFormField(
                              controller: passwordController,
                              obscureText: _signUpController.obscureText1,
                              decoration: InputDecoration(
                                hintText: 'password',
                                hintStyle: const TextStyle(
                                  fontSize: 16,
                                  fontStyle: FontStyle.italic,
                                ),
                                icon: const Icon(
                                  Icons.key,
                                  size: 20,
                                ),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _signUpController.eyeIcons[
                                        _signUpController.obscureText1 ? 0 : 1],
                                    size: 20,
                                  ),
                                  onPressed:
                                      _signUpController.toggleObscureText1,
                                ),
                                errorMaxLines: 3,
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'password is requierd';
                                }
                                // if (!value.startsWith('09')) {
                                //   return 'Phone must start with 09';
                                // }
                                if (value.length <= 8) {
                                  return 'password too short';
                                }
                                if (!value.contains(RegExp(r'[A-Z]')) ||
                                    !value.contains(RegExp(r'[a-z]')) ||
                                    !value.contains(
                                        RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
                                  return 'contain at least 1 uppercase & 1 lowercase letter & 1 sympol like Ab# ';
                                }
                                // if (!value.contains(
                                //     RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
                                //   return 'Password must contain at least one symbol.';
                                // }
                                return null;
                              },
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          SizedBox(
                            width: 250,
                            child: TextFormField(
                              controller: confirmPasswordController,
                              obscureText: _signUpController
                                  .obscureText2, // This hides the password by default
                              decoration: InputDecoration(
                                hintText: 'confirm password',
                                hintStyle: const TextStyle(
                                  fontSize: 16,
                                  fontStyle: FontStyle.italic,
                                ),
                                icon: const Icon(
                                  Icons.lock,
                                  size: 20,
                                ),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _signUpController.eyeIcons[
                                        _signUpController.obscureText2 ? 0 : 1],
                                    size: 20,
                                  ),
                                  onPressed:
                                      _signUpController.toggleObscureText2,
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return ' enter password';
                                }

                                if (value.length <= 8) {
                                  return 'password too short';
                                }

                                if (value != passwordController.text) {
                                  return 'passwords do not match';
                                }
                                return null; //
                              },
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          SizedBox(
                            width: 250,
                            child: TextFormField(
                              controller: phone,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                  hintText: ' phonenumber',
                                  hintStyle: TextStyle(
                                      fontSize: 16,
                                      fontStyle: FontStyle.italic),
                                  icon: Icon(
                                    Icons.phone,
                                    size: 20,
                                  )),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return ' enter your phonenumber';
                                }
                                if (value.length != 10) {
                                  return 'phonenumber must be 10 digit';
                                }
                                // if (phoneNumbers.contains(value)) {
                                //   return 'This phonenumber already exists';
                                // }
                                // phoneNumbers.add(value);
                                return null;
                              },
                            ),
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              gradient: const LinearGradient(
                                colors: [
                                  Color.fromARGB(255, 93, 168, 190),
                                  Color.fromARGB(255, 131, 88, 211),
                                  Color.fromARGB(255, 207, 134, 86)
                                ],
                              ),
                            ),
                            child: ElevatedButton(
                              onPressed: () async {
                                final form = formKey.currentState;
                                if (form != null && form.validate()) {
                                  try {
                                    dynamic response = await Signupfun(
                                      name.text,
                                      email.text,
                                      passwordController.text,
                                      confirmPasswordController.text,
                                      phone.text,
                                      age.text,
                                      country.text,
                                      selectedGender ?? '',
                                    );
                                    SecureStorage storage = SecureStorage();
                                    String? test = await storage.read('token');
                                    print(test);
                                    // Success case
                                  } catch (e) {
                                    // Error case
                                    // errorMessage = e.toString();
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                            'email or phone number already exist'),
                                        backgroundColor: Colors.red,
                                      ),
                                    );
                                  }
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.cyan,
                                elevation: 20,
                                padding: EdgeInsets.symmetric(
                                    horizontal: 30, vertical: 10),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              child: const Text('Sign Up'),
                            ),
                          ),
                          SizedBox(
                            height: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ))
        ],
      ),
    );
  }
}
