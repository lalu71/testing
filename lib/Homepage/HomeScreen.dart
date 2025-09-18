import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:laljee/Controllers/HomeController.dart';
import 'package:laljee/Feedback/feedback_list.dart';
import 'package:laljee/Homepage/dashboardscreen.dart';
import 'package:laljee/Login/loginscreen.dart';
import 'package:laljee/Manage_Aspirations/aspiration_list.dart';
import 'package:laljee/Manage_Family/panchayet_list.dart';
import 'package:laljee/Profile/profile.dart';
import 'package:laljee/db_helper/BrandColors.dart';

Homecontroller hmcontroller = Get.find<Homecontroller>();


class Testdash extends StatefulWidget {
  const Testdash({super.key});

  @override
  State<Testdash> createState() => _TestdashState();
}

class _TestdashState extends State<Testdash> {
  String fullname = "laljee";

  // late StreamSubscription<List<ConnectivityResult>> connectivitySubscription;
  // ConnectivityResult connectionStatus = ConnectivityResult.none;
  // final Connectivity connectivity = Connectivity();

  @override
  void initState() {
    super.initState();
    hmcontroller.count_sync();

    // connectivitySubscription = connectivity.onConnectivityChanged.listen((List<ConnectivityResult> results) {
    //       final result = results.isNotEmpty ? results.first : ConnectivityResult.none;
    //       setState(() {connectionStatus = result;});
    //
    //       if (result != ConnectivityResult.none) {
    //         hmcontroller.upload_pending_data(); // function name here
    //       }
    //     });
  }

  // @override
  // void dispose() {
  //   connectivitySubscription.cancel();
  //   super.dispose();
  // }

  @override
  void didChangeDependencies() { // live changes for count
    super.didChangeDependencies();
    hmcontroller.count_sync();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop:  () => hmcontroller.onWillPop(context),
      child: Scaffold(
        key: hmcontroller.scaffoldKey,
        backgroundColor: Colors.white,
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: const BoxDecoration(
                  color: Color(0xFF1E9092),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // CircleAvatar(
                        //   radius: 35,
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.18,
                          height: MediaQuery.of(context).size.width * 0.18,
                          child: CircleAvatar(
                            radius: 30,
                            backgroundImage: AssetImage("assets/man.jpg"),
                            backgroundColor: Colors.transparent,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Coach',
                                style: TextStyle(
                                  fontSize: 22, // fixed size for all titles
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                  height: 1.3,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Govindpuri,Delhi',
                                style: TextStyle(
                                  fontSize: 12, // fixed size for all titles
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                  height: 1.3,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: Icon(Icons.account_circle, color: Color(0xFF1E9092)),
                title: Text('Profile'),
                onTap: () { Get.to(()=>Profile());},
              ),
              ListTile(
                leading: Icon(Icons.language, color: Color(0xFF1E9092)),
                title: Text('Language'),
                onTap: () {
                  print('profile clicked');
                },
              ),
              ListTile(
                leading: Icon(Icons.power_settings_new, color: Color(0xFF1E9092)),
                title: Text('Log Out'),
                onTap: () {
                  hmcontroller.showLogoutPopup(context);
                },
              ),
            ],
          ),
        ),
        appBar: AppBar(
          backgroundColor: Color(0xFF1E9092),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              IconButton(
                icon: Icon(Icons.menu, color: Colors.white),
                onPressed: () {
                  hmcontroller.scaffoldKey.currentState!.openDrawer();
                },
              ),
              const Text(
                'Hamare Sapne',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
              ),
            ],
          ),
      
          automaticallyImplyLeading: false,
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white, // sirf button ka background
                  shape: BoxShape.circle, // circular button
                ),
                child: IconButton(
                  icon: Icon(
                    Icons.power_settings_new,
                    color: Colors.red,
                  ),
                  onPressed: () {
                    hmcontroller.showLogoutPopup(context);
                  },
                ),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Column(
                  children: [
                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        // Right side: Circular profile image
                        CircleAvatar(
                          radius: 30,
                          backgroundImage: AssetImage("assets/man.jpg"),
                          backgroundColor: Colors.transparent,
                        ),
                        SizedBox(width: 20,),
                        // Left side: Texts
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Welcome, $fullname",
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 8),
                            Row(
                              children: [
                                TextButton(
                                  onPressed: () async {
                                    String path = await hmcontroller.exportFamilyDataCSVPublic();
                                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$path"),backgroundColor: Colors.green),);
                                  },
                                  child: Text("Click Me"),
                                  style: TextButton.styleFrom(
                                    foregroundColor: Colors.blue,
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              Container(
                height: 140,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  controller: hmcontroller.scrollController,
                  itemCount: hmcontroller.cards.length,
                  itemBuilder: (context, index) {
                    final card = hmcontroller.cards[index];
                    return hmcontroller.buildInfoCard(
                      title: card["title"],
                      subtitle: card["subtitle"],
                      color: card["color"],
                    );
                  },
                ),
              ),
              // body part
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(25),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Activities",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 20)),
                        ],
                      ),
                      SizedBox(height: 10,),
                      // First Row
                      Row(
                        children: [
                          buildMenuBox(title: "Dashboard",icon: Image.asset("assets/layout.png", width: 50, height: 50,),onTap: () {Get.to(()=>Dashboardscreen(),duration: Duration(milliseconds: 500),transition: Transition.rightToLeft);},),
                          SizedBox(width: 10,),
                          buildMenuBox(title: "Get Participant",icon: Image.asset("assets/family.png", width: 50, height: 50,),onTap: () {Get.to(()=>PanchayetList(),duration: Duration(milliseconds: 500),transition: Transition.rightToLeft);},),
                        ],
                      ),
                      const SizedBox(height: 15),
                      // second row
                      Row(
                        children: [
                          Obx(()=>buildMenuBox(title: "Sync",icon: Image.asset("assets/cycle.png", width: 50, height: 50,), count: hmcontroller.synccount.value,onTap: () async {
                            bool result = await InternetConnectionChecker().hasConnection;
                            if(!result){
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please check your internet connection!"), backgroundColor: Colors.redAccent,),);
                            }else{
                              hmcontroller.upload_pending_data(context);
                            }
                          },),
                          ),
                          SizedBox(width: 10,),
                          buildMenuBox(title: "Exit",icon: Image.asset("assets/exit.png", width: 50, height: 50,),onTap: () {hmcontroller.onWillPop(context);},),
                        ],
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget buildMenuBox({required String title, required Widget icon, int? count, VoidCallback? onTap,}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 5),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              constraints: const BoxConstraints(
                minWidth: 150,
                maxWidth: 150,
                minHeight: 160,
                maxHeight: 160,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFE0E5EC),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                  topRight: Radius.circular(10),
                  bottomLeft: Radius.circular(10),
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.white,
                    offset: Offset(-6, -6),
                    blurRadius: 10,
                    spreadRadius: 1,
                  ),
                  BoxShadow(
                    color: Color(0xFFA3B1C6),
                    offset: Offset(6, 6),
                    blurRadius: 12,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      icon,
                      if (count != null && count > 0)
                        Positioned(
                          right: -26,
                          top: -26,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            constraints: const BoxConstraints(
                              minWidth: 20,
                              minHeight: 20,
                            ),
                            child: Center(
                              child: Text(
                                '$count',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

}
