import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:laljee/Homepage/HomeScreen.dart';
import 'package:laljee/Modals/add_family.dart';
import 'package:laljee/db_helper/DBConn.dart';
import 'package:sqflite/sqflite.dart';

class Logincontroller extends GetxController with GetSingleTickerProviderStateMixin{
  bool isObscure = true;
  final formKey = GlobalKey<FormState>();
  late AnimationController _animationController;
  late Animation<double> fadeAnimation;
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    _animationController = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    fadeAnimation = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeIn));
    _animationController.forward();
  }

  @override
  void onClose() {
    _animationController.dispose();
    super.onClose();
  }

  Future<void> loginsubmit(BuildContext context) async{
    String username = usernameController.text.trim();
    String password = passwordController.text.trim();

    if(username == "lalu" && password == "lalu@321"){
      await get_family_master();

      Get.to(()=>Testdash());
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Login successfully!"),backgroundColor: Colors.green),);
    }else{
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Invalid Crediantial!"),backgroundColor: Colors.redAccent),);
    }
  }

  Future<void> get_family_master() async{
    try {
      var response = await Dio().get("http://traningl.indevconsultancy.in/upendra/lalapi/get_family_master.php");
      if (response.statusCode == 200) {
        final responseData = response.data is String
            ? jsonDecode(response.data)
            : response.data;

        if (responseData['status'] == true) {
          List<dynamic> datalist = responseData['data'];
          print(datalist);

          if (datalist.isNotEmpty) {
            await DBConn.instance.truncateTable("family_data");
            Database db = await DBConn.instance.database;

            await db.transaction((txn) async {
              for (var item in datalist) {
                AddFamily family = AddFamily.fromMap(item);
                await txn.insert(AddFamily.tableName, family.toMap());
              }
          });
        }
            }
      }
    }catch(e){
      debugPrint("Error downloading table family_data: $e");
    }
  }
}