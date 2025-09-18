import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:laljee/Controllers/familycontroller.dart';
import 'package:laljee/Homepage/HomeScreen.dart';
import 'package:laljee/db_helper/BrandColors.dart';
Familycontroller feedcontroller = Get.find<Familycontroller>();

class FeedbackPage extends StatefulWidget {
  const FeedbackPage({super.key});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BrandColors.appbackgroundColor,
      appBar: AppBar(
        backgroundColor: BrandColors.appColor,
        elevation: 2,
        automaticallyImplyLeading: false,
        leadingWidth: 40,
        titleSpacing: 0,
        title: Row(
          children: [
            IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            const Text(
              'Aspirations Feedback',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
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
      body: Column(
        children: [
          Card(
            color: Colors.white,
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Left side image
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8), // thoda rounded corner
                        child: Image.asset(
                          "assets/man.jpg",
                          width: 84,
                          height: 115,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),

                      // Right side details
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Name: Gobardhan",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(height: 8),

                            // manage large text length
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Icons.public, size: 16, color: BrandColors.appColor),
                                SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    "State : Maharashtra",
                                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                                    softWrap: true,
                                    overflow: TextOverflow.visible,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 4),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Icons.map, size: 16, color: BrandColors.appColor),
                                SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    "District : Nandurbar",
                                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                                    softWrap: true,
                                    overflow: TextOverflow.visible,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 4),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Icons.account_tree, size: 16, color: BrandColors.appColor),
                                SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    "Block : Akkalkuwa",
                                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                                    softWrap: true,
                                    overflow: TextOverflow.visible,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 4),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Icons.home_work, size: 16, color: BrandColors.appColor),
                                SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    "Panchayat : Akkalkuwa",
                                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                                    softWrap: true,
                                    overflow: TextOverflow.visible,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                    ],
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      hintText: "Select Financial Year",
                      isDense: true, // height kam
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.black54, width: 1),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.orange, width: 1.5),
                      ),
                    ),
                    dropdownColor: Colors.white,
                    items: ["Livelihood", "Food", "Health", "Education"]
                        .map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        e,
                        style: TextStyle(fontSize: 14),
                      ),
                    ))
                        .toList(),
                    onChanged: (val) {},
                  ),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      hintText: "Select Month",
                      isDense: true, // height kam
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.black54, width: 1), // halka black
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: BrandColors.apporangeColor, width: 1.5), // focus orange
                      ),
                    ),
                    dropdownColor: Colors.white,
                    items: ["Livelihood", "Food", "Health", "Education"]
                        .map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        e,
                        style: TextStyle(fontSize: 14),
                      ),
                    ))
                        .toList(),
                    onChanged: (val) {},
                  ),
                ],
              ),
            ),
          ),
          // Baaki content scrollable
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(6),
              children: [
                Card(
                  color: Colors.white,
                  elevation: 3,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        feedcontroller.buildCategory("Livelihoods and Productive Asset Ownership", [
                          "To build new house in a year",
                          "Want 4 cows in next 2 months",
                        ]),
                        const SizedBox(height: 20),
                        feedcontroller.buildCategory("Food and Nutrition", [
                          "Two time meals",
                        ]),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.only(bottom: 18.0),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: BrandColors.apporangeColor,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () {
                      // submit logic
                    },
                    child: const Text("Submit", style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

}
