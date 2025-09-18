import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:laljee/Controllers/familycontroller.dart';
import 'package:laljee/Homepage/HomeScreen.dart';
import 'package:laljee/Manage_Aspirations/feedback.dart';
import 'package:laljee/Manage_Aspirations/remark.dart';
import 'package:laljee/Manage_Family/view_family.dart';
import 'package:laljee/db_helper/BrandColors.dart';
import '../Manage_Aspirations/aspiration_monotoring.dart';
import 'add_family.dart';
Familycontroller fmlycontroller = Get.find<Familycontroller>();

class FamilyList extends StatefulWidget {
  const FamilyList({super.key});

  @override
  State<FamilyList> createState() => _FamilyListState();
}

class _FamilyListState extends State<FamilyList> {

  @override
  void initState() {
    fmlycontroller.getfamilylist();
    super.initState();
  }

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
              'Participant List',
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
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search Name...',
                prefixIcon: const Icon(Icons.search, color: Color(0xFF45757F)),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.filter_list, color: Color(0xFF45757F)),
                  onPressed: () {
                    fmlycontroller.showFilterDialog(context);
                  },
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: BrandColors.apporangeColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: BrandColors.apporangeColor, width: 2),
                ),
                contentPadding:
                const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              ),
            ),
          ),
          Expanded(
            child: Obx(()=> ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: fmlycontroller.families.length,
              itemBuilder: (context, index) {
                final family = fmlycontroller.families[index];
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 24,
                              backgroundColor: BrandColors.appColor.withOpacity(0.2),
                              backgroundImage: fmlycontroller.imgg != null &&
                                  fmlycontroller.imgg!.isNotEmpty
                                  ? NetworkImage(fmlycontroller.imgg!)
                                  : null,
                              child: fmlycontroller.imgg == null || fmlycontroller.imgg!.isEmpty
                                  ? const Icon(Icons.person,
                                  color: BrandColors.appColor, size: 28)
                                  : null,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                family.f_head ?? "",
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            // 3-dot action menu
                            PopupMenuButton<String>(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              color: Colors.white,
                              elevation: 8,
                              splashRadius: 28,
                              onSelected: (value) {
                                switch (value) {
                                  case "view":
                                    Get.to(()=>ViewFamily(id : family.id!),duration: Duration(milliseconds: 500),transition: Transition.zoom);
                                    break;
                                  case "aspiration":
                                    Get.to(()=> AspirationMonotoring(),duration: Duration(milliseconds: 500),transition: Transition.zoom);
                                    break;
                                  case "feedback":
                                    Get.to(()=>FeedbackPage(),duration: Duration(milliseconds: 500),transition: Transition.zoom);
                                    break;
                                  case "remarks":
                                    Get.to(()=>Remark(),duration: Duration(milliseconds: 500),transition: Transition.zoom);
                                    break;
                                }
                              },
                              itemBuilder: (context) => [
                                PopupMenuItem(
                                  value: "view",
                                  child: Row(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          color: Colors.blue.withOpacity(0.15),
                                          shape: BoxShape.circle,
                                        ),
                                        padding: const EdgeInsets.all(8), // thoda zyada padding
                                        child: const Icon(Icons.visibility, color: Colors.blue, size: 24), // bada icon
                                      ),
                                      const SizedBox(width: 12),
                                      const Text(
                                        "View Participant",
                                        style: TextStyle(fontWeight: FontWeight.w600),
                                      ),
                                    ],
                                  ),
                                ),
                                PopupMenuItem(
                                  value: "aspiration",
                                  child: Row(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          color: Colors.orange.withOpacity(0.15),
                                          shape: BoxShape.circle,
                                        ),
                                        padding: const EdgeInsets.all(8),
                                        child: const Icon(Icons.lightbulb_outline, color: Colors.orange, size: 24),
                                      ),
                                      const SizedBox(width: 12),
                                      const Text(
                                        "Add Aspirations",
                                        style: TextStyle(fontWeight: FontWeight.w600),
                                      ),
                                    ],
                                  ),
                                ),
                                PopupMenuItem(
                                  value: "feedback",
                                  child: Row(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          color: Colors.green.withOpacity(0.15),
                                          shape: BoxShape.circle,
                                        ),
                                        padding: const EdgeInsets.all(8),
                                        child: const Icon(Icons.feedback, color: Colors.green, size: 24),
                                      ),
                                      const SizedBox(width: 12),
                                      const Text(
                                        "Feedback",
                                        style: TextStyle(fontWeight: FontWeight.w600),
                                      ),
                                    ],
                                  ),
                                ),
                                PopupMenuItem(
                                  value: "remarks",
                                  child: Row(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          color: Colors.purple.withOpacity(0.15),
                                          shape: BoxShape.circle,
                                        ),
                                        padding: const EdgeInsets.all(8),
                                        child: const Icon(Icons.note_add, color: Colors.purple, size: 24),
                                      ),
                                      const SizedBox(width: 12),
                                      const Text(
                                        "Add Remarks",
                                        style: TextStyle(fontWeight: FontWeight.w600),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                              icon: const Icon(Icons.more_vert, color: Colors.black54, size: 32), // bigger toolbar icon
                            )
                          ],
                        ),
                        const Divider(height: 20, thickness: 1),
                        fmlycontroller.buildDetailRow("Participant Id", family.participant_id ?? ""),
                        fmlycontroller.buildDetailRow("Name", family.full_name ?? ""),
                        fmlycontroller.buildDetailRow("Contact", family.contact_no ?? ""),
                        fmlycontroller.buildDetailRow("Members", family.family_mem ?? ""),
                        fmlycontroller.buildDetailRow("Date", family.date ?? ""),
                      ],
                    ),
                  ),
                );
              },
            ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: BrandColors.apporangeColor,
        onPressed: () async{
          Get.to(()=>Addfamily(),transition: Transition.rightToLeft,duration: Duration(milliseconds: 500));
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
