import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:laljee/Controllers/HomeController.dart';
import 'package:laljee/Controllers/familycontroller.dart';
import 'package:laljee/Controllers/loginController.dart';
import 'package:laljee/Login/loginscreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
      initialBinding: BindingsBuilder(() {
        Get.put(Homecontroller());
        Get.put(Familycontroller());
        Get.put(Logincontroller());
      }),
        home: const Loginscreen(),
      builder: (BuildContext context, Widget? child) {
        // Initialize SmartDialog
        return FlutterSmartDialog(child: child);
      },
    );
  }
}

