// import 'package:flutter/material.dart';
// import 'package:flutter_application_1/logout/logout_controller.dart';

// import 'package:get/get.dart';

// class Reserve extends StatelessWidget {
//   LogoutController controller = Get.put(LogoutController());

//   Reserve({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       leading: const Icon(Icons.exit_to_app),
//       title: const Text('log out'),
//       onTap: () {
//         onClickLogout();
//       },
//     );
//   }

//   void onClickreservie() async {
//     await controller.logoutOnClick();
//     if (controller.logoutStatus) {
//       Get.offAllNamed('/logIn'); // Navigate to the splash screen
//     }
//   }
// }
