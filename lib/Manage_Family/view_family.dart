import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:laljee/Controllers/familycontroller.dart';
import 'package:laljee/Homepage/HomeScreen.dart';
import 'package:laljee/Manage_Family/add_family.dart';
import 'package:laljee/db_helper/BrandColors.dart';
Familycontroller viewcontroller = Get.find<Familycontroller>();

class ViewFamily extends StatefulWidget {
  final int id;
  const ViewFamily({Key? key, required this.id}) : super(key: key);

  @override
  State<ViewFamily> createState() => _ViewFamilyState();
}

class _ViewFamilyState extends State<ViewFamily> {

  @override
  void initState() {
    viewcontroller.getFamily(widget.id);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // final family = widget.family;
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
                Navigator.pop(context); // Custom back action
              },
            ),
            const Text(
              'Family Details',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 22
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
        body: Obx(() {
          if(viewcontroller.viewfamilydata.isEmpty){
            return const Center(child: CircularProgressIndicator());
          }
          final family = viewcontroller.viewfamilydata.first;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(8),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Row (Title + Edit Button)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        family.f_head ?? "Unknown",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: BrandColors.apporangeColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(7),
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 6),
                          minimumSize: const Size(60, 26),
                        ),
                        onPressed: () {
                          Get.to(() => Addfamily());
                        },
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "Edit",
                              style: TextStyle(color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(width: 6),
                            Icon(Icons.edit, color: Colors.white, size: 16),
                          ],
                        ),
                      )
                    ],
                  ),
                  const Divider(),
                  const SizedBox(height: 16),
                  // All Details
                  viewcontroller.buildDetail("Full Name", family.full_name),
                  viewcontroller.buildDetail("Age", family.age),
                  viewcontroller.buildDetail("Village", family.village),
                  viewcontroller.buildDetail("Panchayat", family.panchayat),
                  viewcontroller.buildDetail("Tola/Pura", family.tola),
                  viewcontroller.buildDetail("Contact No", family.contact_no),
                  viewcontroller.buildDetail("Qualification", family.qualification),
                  viewcontroller.buildDetail("Literate", family.literate),
                  viewcontroller.buildDetail("Marriage Status", family.marriage),
                  viewcontroller.buildDetail("Family Members", family.family_mem),
                  viewcontroller.buildDetail("Abled", family.abled),
                  viewcontroller.buildDetail("Coach Name", family.coach_name),
                  viewcontroller.buildDetail("Coach Contact", family.coach_contact_no),
                  viewcontroller.buildDetail("HH Visit day", family.hh_visit_day),
                ],
              ),
            ),
          );
        }
        ),
    );
  }
}