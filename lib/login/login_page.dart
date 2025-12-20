import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../signup/signup_page.dart';
import '../splash/native_service/secure_storage.dart';
import 'forget_password.dart';
import 'login_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();
  TextEditingController password = TextEditingController();

  TextEditingController email = TextEditingController();
  bool _obscureText = true;

  void _toggleObscureText() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor:
      body: Stack(
        children: [
          Column(
            children: [
              Container(
                width: double.infinity,
                height: 250.h,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20)),
                ),
                child: Image.asset('assets/images/login.jpg'),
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
            padding: const EdgeInsets.only(top: 200, left: 35, right: 35),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(70),
                border: Border.all(color: Colors.blue, width: 4),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black,
                    offset: Offset(0, 7),
                    blurRadius: 40,
                  ),
                ],
              ),
              width: double.infinity,
              height: 370.h,
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding:  EdgeInsets.only(top: 30.0.h),
                        child: Text(
                          'Log in',
                          style: TextStyle(
                              color: Colors.cyan,
                              fontFamily: 'Schuyler',
                              fontSize: 24),
                        ),
                      ),
                      SizedBox(
                        height: 10
                        //MediaQuery.of(context).size.height/30
                        ,
                      ),
                      SizedBox(
                        width: 250,
                        child: TextFormField(
                          controller: email,
                          decoration: const InputDecoration(
                              hintText: 'Email',
                              hintStyle: TextStyle(
                                  fontSize: 16, fontStyle: FontStyle.italic),
                              icon: Icon(
                                Icons.email,
                                size: 20,
                              )),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter email';
                            }

                            if (value.length >= 20) {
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
                        child: TextFormField(
                          controller: password,
                          obscureText: _obscureText,
                          decoration: InputDecoration(
                            hintText: ' password',
                            hintStyle: TextStyle(
                                fontSize: 16, fontStyle: FontStyle.italic),
                            icon: Icon(
                              Icons.key,
                              size: 20,
                            ),

                            suffixIcon: GestureDetector(
                              onTap: _toggleObscureText,
                              child: Icon(
                                _obscureText
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                                size: 20,
                              ),
                            ),
                            errorMaxLines: 3,
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter password';
                            }
                            // if (!value.startsWith('09')) {
                            //   return 'Phone must start with 09';
                            // }
                            if (value.length <= 7) {
                              return 'password too short';
                            }
                            if (!value.contains(RegExp(r'[A-Z]')) ||
                                !value.contains(RegExp(r'[a-z]')) ||
                                !value.contains(
                                    RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
                              return 'contain at least 1 uppercase & 1 lowercase letter & 1 sympol like Ab# ';
                            }
                            return null; //
                          },
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),

                      InkWell(

                        onTap: () {
                          Get.to(ForgotPasswordPage());
                        },
                        child: Text(
                          'Forgot Password?',
                          style: TextStyle(
                              color: Colors.cyan,
                              fontFamily: 'Schuyler',
                              fontSize: 16),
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
                              dynamic response = await Loginfun(
                                  context, email.text, password.text);
                              SecureStorage storage = SecureStorage();
                              String? test = await storage.read('token');
                              print(test);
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
                          child: const Text('Log in'),
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [

                          const Text('Need an account '),
                          InkWell(
                            onTap: () {
                              Get.to(SignUp());
                            },
                            child: Text(
                              'Sign up',
                              style: TextStyle(
                                  color: Colors.cyan,
                                  fontFamily: 'Schuyler',
                                  fontSize: 24),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
