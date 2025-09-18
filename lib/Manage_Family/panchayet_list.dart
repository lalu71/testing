import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:laljee/Controllers/familycontroller.dart';
import 'package:laljee/Homepage/HomeScreen.dart';
import 'package:laljee/Manage_Family/family_list.dart';
import 'package:laljee/db_helper/BrandColors.dart';
Familycontroller pnchcontroller = Get.find<Familycontroller>();

class PanchayetList extends StatefulWidget {
  const PanchayetList({super.key});

  @override
  State<PanchayetList> createState() => _PanchayetListState();
}
class _PanchayetListState extends State<PanchayetList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BrandColors.appbackgroundColor,
      appBar: AppBar(
        backgroundColor: BrandColors.appColor,
        elevation: 2,
        automaticallyImplyLeading: false, // Remove default back button
        leadingWidth: 40,
        titleSpacing: 0,
        title: Row(
          children: [
            IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                Navigator.pop(context); // Back action
              },
            ),
            const Text(
              'Panchayet List',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 20,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.home, color: Colors.white),
            onPressed: () {
              Get.offAll(()=>Testdash());
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.only(top: 16,left: 10,right: 10),
        itemCount: pnchcontroller.panchayets.length,
        itemBuilder: (context, index) {
          final p = pnchcontroller.panchayets[index];
          return Column(
            children: [
              pnchcontroller.buildActivityCard(
                title: p['name'],
                icon: pnchcontroller.getIconForType(p['type']),
                color: BrandColors.applightColor,
                onTap: () {
                  Get.to(()=>FamilyList(),duration: Duration(milliseconds: 500),transition: Transition.rightToLeft);
                },
              ),
            ],
          );
        },
      ),
    );
  }

}
