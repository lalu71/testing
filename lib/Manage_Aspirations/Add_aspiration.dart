import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:laljee/Controllers/familycontroller.dart';
import 'package:laljee/Homepage/HomeScreen.dart';
import 'package:laljee/db_helper/BrandColors.dart';
Familycontroller addaspcontroller = Get.find<Familycontroller>();

class AddAspiration extends StatefulWidget {
  const AddAspiration({super.key});

  @override
  State<AddAspiration> createState() => _AddAspirationState();
}

class _AddAspirationState extends State<AddAspiration> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: BrandColors.appColor,
        elevation: 2,
        automaticallyImplyLeading: false,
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
              'Add Aspirations',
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
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Description Input
              TextField(
                controller: addaspcontroller.descriptionController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: "Type something here...",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: BrandColors.apporangeColor), // visible border
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: BrandColors.apporangeColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: BrandColors.apporangeColor, width: 2),
                  ),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                "Select Category",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF45757F),
                ),
              ),
              const SizedBox(height: 12),
              // Category Cards
              Column(
                children: addaspcontroller.categories.map((cat) {
                  return Card(
                    color: Colors.white,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    elevation: 3,
                    shadowColor: Colors.black26,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: BorderSide(
                        color: addaspcontroller.selectedCategory == cat["title"]
                            ? BrandColors.apporangeColor
                            : Colors.grey.shade300,
                        width: 1.5,
                      ),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () {
                        setState(() {
                          addaspcontroller.selectedCategory = cat["title"];
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 6),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Transform.translate(
                                  offset: const Offset(-1, 0),
                                  child: Radio<String>(
                                    materialTapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                    visualDensity: const VisualDensity(
                                        horizontal: -1, vertical: -4),
                                    value: cat["title"]!,
                                    groupValue: addaspcontroller.selectedCategory,
                                    activeColor: BrandColors.apporangeColor,
                                    onChanged: (value) {
                                      setState(() {
                                        addaspcontroller.selectedCategory = value;
                                      });
                                    },
                                  ),
                                ),
                                Text(
                                  cat["title"]!,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(
                              width: 110,
                              height: 100,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  cat["icon"]!,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),
              const Text(
                "Select Sub Category",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF45757F),
                ),
              ),
              const SizedBox(height: 10),
              Column(
                children: addaspcontroller.subCategories.map((subcat) {
                  return Card(
                    color: Colors.white,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    elevation: 2,
                    shadowColor: Colors.black26,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: BorderSide(
                        color: addaspcontroller.selectedSubCategory == subcat["label"]
                            ? BrandColors.apporangeColor
                            : Colors.grey.shade300,
                        width: 1.2,
                      ),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () {
                        setState(() {
                          addaspcontroller.selectedSubCategory = subcat["label"];
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        child: Row(
                          children: [
                            Transform.translate(
                              offset: const Offset(-2, 0),
                              child: Radio<String>(
                                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                visualDensity:
                                const VisualDensity(horizontal: -1, vertical: -4),
                                value: subcat["label"]!,
                                groupValue: addaspcontroller.selectedSubCategory,
                                activeColor: BrandColors.apporangeColor,
                                onChanged: (value) {
                                  setState(() {
                                    addaspcontroller.selectedSubCategory = value;
                                  });
                                },
                              ),
                            ),
                            const SizedBox(width: 8),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.asset(
                                subcat["image"]!,
                                width: 50, // thoda chhota
                                height: 50,
                                fit: BoxFit.contain,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                subcat["label"]!,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 30),
              // Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: BrandColors.apporangeColor,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 4,
                    shadowColor: Colors.black45,
                  ),
                  onPressed: (){
                    addaspcontroller.asp_submit(context);
                  },
                  child: const Text(
                    "Submit",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
