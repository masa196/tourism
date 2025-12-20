import 'package:flutter/material.dart';
import 'package:flutter_application_1/login/verify_code_page.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../config/config_server.dart';

class ForgotPasswordPage extends StatefulWidget {
  @override
  _ForgotPasswordPageState createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();

  Future<void> sendCode() async {
    final response = await http.post(
      Uri.parse('${ServerConfiguration.domainNameServer}/api/user/password/email'),
      body: {'email': emailController.text},
    );

    if (response.statusCode == 200) {
      Get.snackbar('Success', 'Code sent to your email.');
      Get.to(() => VerifyCodePage()); // انتقل إلى صفحة التحقق من الكود
    } else {
      Get.snackbar('Error', 'Failed to send code.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Forgot Password'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (formKey.currentState?.validate() ?? false) {
                    sendCode();
                  }
                },
                child: Text('Send Code'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
