import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:laljee/Controllers/familycontroller.dart';
import 'package:laljee/Homepage/HomeScreen.dart';
import 'package:laljee/Manage_Aspirations/Add_aspiration.dart';
import 'package:laljee/Manage_Aspirations/feedback.dart';
import 'package:laljee/db_helper/BrandColors.dart';
Familycontroller fmlyaspp = Get.find<Familycontroller>();

class AspirationMonotoring extends StatefulWidget {
  const AspirationMonotoring({super.key});

  @override
  State<AspirationMonotoring> createState() => _AspirationMonotoringState();
}

class _AspirationMonotoringState extends State<AspirationMonotoring> {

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
              'Aspirations',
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
          // Participant Card
          SizedBox(
            width: double.infinity,
            child: Card(
              elevation: 3,
              margin: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              color: Colors.white,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Left side image
                        ClipRRect(
                          borderRadius:
                              BorderRadius.circular(8), // thoda rounded corner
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
                                  Icon(Icons.public,
                                      size: 16, color: BrandColors.appColor),
                                  SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      "State : Maharashtra",
                                      style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500),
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
                                  Icon(Icons.map,
                                      size: 16, color: BrandColors.appColor),
                                  SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      "District : Nandurbar",
                                      style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500),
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
                                  Icon(Icons.account_tree,
                                      size: 16, color: BrandColors.appColor),
                                  SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      "Block : Akkalkuwa",
                                      style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500),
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
                                  Icon(Icons.home_work,
                                      size: 16, color: BrandColors.appColor),
                                  SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      "Panchayat : Akkalkuwa",
                                      style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500),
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
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: fmlyaspp.subcat.length,
              itemBuilder: (context, index) {
                final cat = fmlyaspp.subcat[index];
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    // border: Border.all(
                    //   color: BrandColors.apporangeColor, // Thin colored border
                    //   width: 1,
                    // ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(
                        right: 2, top: 10, left: 10, bottom: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 34,
                              backgroundColor: BrandColors.appColor.withOpacity(0.2),
                              child: (cat["image"] != null && cat["image"]!.isNotEmpty)
                                  ? ClipOval(
                                child: Image.asset(
                                  cat["image"]!,
                                  width: 68, // 2x radius
                                  height: 68,
                                  fit: BoxFit.contain,
                                ),
                              )
                                  : const Icon(
                                Icons.person,
                                color: BrandColors.appColor,
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                cat["category"] ?? "",
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            // 🔹 3-dot action menu
                            PopupMenuButton<String>(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              color: Colors.white,
                              elevation: 8,
                              splashRadius: 28,
                              onSelected: (value) {
                                if (value == "feedback") {
                                  Get.to(()=>FeedbackPage());
                                }
                              },
                              itemBuilder: (context) => [
                                PopupMenuItem(
                                  value: "feedback",
                                  child: Row(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          color: Colors.blue.withOpacity(0.15),
                                          shape: BoxShape.circle,
                                        ),
                                        padding: const EdgeInsets.all(8),
                                        child: const Icon(Icons.visibility,
                                            color: Colors.blue, size: 24),
                                      ),
                                      const SizedBox(width: 12),
                                      const Text(
                                        "Feedback",
                                        style: TextStyle(
                                            fontWeight: FontWeight.w600),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                              icon: const Icon(Icons.more_vert,
                                  color: Colors.black54, size: 32),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 6,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.subdirectory_arrow_right_outlined, color: Colors.black, size: 18,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  cat["description"] ?? "No description available",
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Colors.black54,
                                    fontWeight: FontWeight.w500
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: BrandColors.apporangeColor,
        onPressed: () {
          Get.to(()=>AddAspiration(),duration: Duration(milliseconds: 500),transition: Transition.zoom);
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
