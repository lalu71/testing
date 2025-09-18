import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:laljee/Homepage/HomeScreen.dart';
import 'package:laljee/Manage_Aspirations/feedback.dart';
import 'package:laljee/db_helper/BrandColors.dart';

class AspirationList extends StatefulWidget {
  const AspirationList({super.key});

  @override
  State<AspirationList> createState() => _AspirationListState();
}

class _AspirationListState extends State<AspirationList> {
  TextEditingController _searchController = TextEditingController();

  List<Map<String, String>> subcat = [
    {
      "image": "assets/f_incul.png",
      "category": "Financial Inclusion",
      "description":
      "Description is any type of communication that aims to make vivid a place, object, person, group, or other physical entity.",
    },
    {
      "image": "assets/hao.png",
      "category": "Housing & Asset Ownership",
      "description":
      "Description is any type of communication that aims to make vivid a place, object, person, group, or other physical entity.",
    },
    {
      "image": "assets/whs.png",
      "category": " Water, Health & Sanitation",
      "description":
      "Description is any type of communication that aims to make vivid a place, object, person, group, or other physical entity.",
    },
    {
      "image": "assets/card.png",
      "category": "Knowledge, Awareness & Access to Government Schemes",
      "description":
      "Description is any type of communication that aims to make vivid a place, object, person, group, or other physical entity.",
    },
  ];

  List<Map<String, String>> filteredAspirations = [];

  @override
  void initState() {
    super.initState();
    // filteredAspirations = aspirations;
    // _searchController.addListener(_filterList);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BrandColors.appbackgroundColor,
      appBar: AppBar(
        backgroundColor: BrandColors.appColor,
        elevation: 2,
        automaticallyImplyLeading: false, // default back button hataya
        leadingWidth: 40,
        titleSpacing: 0,
        title: Row(
          children: [
            IconButton(
              padding: EdgeInsets.zero, // extra padding remove
              constraints: const BoxConstraints(), // extra space remove
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            const Text(
              'Aspirations List',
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
          // Search Box
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search Name...',
                prefixIcon: const Icon(Icons.search, color: Color(0xFF45757F)),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.filter_list, color: Color(0xFF45757F)),
                  onPressed: () {
                    _showFilterDialog(context);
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
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: subcat.length,
              itemBuilder: (context, index) {
                final cat = subcat[index];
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
                              backgroundColor:
                              BrandColors.appColor.withOpacity(0.2),
                              backgroundImage: (cat["image"] != null &&
                                  cat["image"]!.isNotEmpty)
                                  ? AssetImage(cat["image"]!)
                                  : null,
                              child: (cat["image"] == null ||
                                  cat["image"]!.isEmpty)
                                  ? const Icon(
                                Icons.person,
                                color: BrandColors.appColor,
                                size: 28,
                              )
                                  : null,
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
    );
  }

  void _showFilterDialog(BuildContext context) {
    String? selectedOption1;
    String? selectedOption2;
    String? selectedOption3;
    String? selectedOption4;

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              title: Text(
                "Apply Filter",
                style: TextStyle(
                  color: Colors.black,
                ),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButtonFormField<String>(
                      value: selectedOption4,
                      hint: Text("Select Village"),
                      items: [
                        "Chandpur",
                        "Rampur",
                        "Bhawanipur",
                        "Sultanpur",
                        "Nagla Kalan"
                      ]
                          .map(
                              (e) => DropdownMenuItem(child: Text(e), value: e))
                          .toList(),
                      onChanged: (val) => setState(() => selectedOption4 = val),
                    ),
                  ],
                ),
              ),
              actions: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(ctx).pop();

                    setState(() {
                      selectedOption1 = null;
                      selectedOption2 = null;
                      selectedOption3 = null;
                      selectedOption4 = null;
                    });
                  },
                  child: Text(
                    "Clear",
                    style: TextStyle(
                      color: Color(0xFF45757F),
                    ),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: BrandColors.appColor,
                  ),
                  onPressed: () {
                    print(
                        "Apply clicked with filters: $selectedOption1, $selectedOption2, $selectedOption3, $selectedOption4");
                    Navigator.of(ctx).pop();
                  },
                  child: Text(
                    "Apply",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
