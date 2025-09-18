
import 'dart:convert';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:laljee/Manage_Aspirations/feedback.dart';
import 'package:laljee/Modals/add_family.dart';
import 'package:laljee/db_helper/Api.dart';
import 'package:laljee/db_helper/BrandColors.dart';
import '../db_helper/DBConn.dart';

class Familycontroller extends GetxController{

  @override
  void onInit() {
    super.onInit();
    getfamilylist();
  }

final Dio dio = Dio();
/////////////////////////// panchayat list Code //////////////////////////////////////////
  final List<Map<String, dynamic>> panchayets = [
    {"id": "1", "name": "Panchayet A", "type": "1"},
    {"id": "2", "name": "Panchayet B", "type": "2"},
    {"id": "3", "name": "Panchayet C", "type": "3"},
  ];
  IconData getIconForType(String type) {
    switch (type) {
      case '1':
        return Icons.location_city;
      case '2':
        return Icons.location_city;
      case '3':
        return Icons.location_city;
      default:
        return Icons.location_city;
    }
  }
  Widget buildActivityCard({
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Card(
        elevation: 6,
        shadowColor: Colors.black.withOpacity(0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: [color.withOpacity(0.9), color.withOpacity(0.7)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: BrandColors.appColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(12),
                child: Icon(icon, color: Colors.white, size: 26),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 23, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }

////////////////////////// Family List Code ///////////////////////////////////////////////
  String imgg = "https://img.freepik.com/free-photo/bohemian-man-with-his-arms-crossed_1368-3542.jpg";
  RxList<AddFamily> families = <AddFamily>[].obs;
  RxList<AddFamily> viewfamilydata = <AddFamily>[].obs;

  Widget buildDetailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Text(
            "$title: ",
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: Colors.black54,
              ),
            ),
          ),
        ],
      ),
    );
  }
  void showFilterDialog(BuildContext context) {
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

///////////////////////// View Family Code /////////////////////////////////////////////////
  Widget buildDetail(String title, dynamic value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              "$title:",
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value?.toString() ?? "-",
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: Colors.black54,
              ),
            ),
          ),
        ],
      ),
    );
  }

///////////////////////// Aspiration list of a family code /////////////////////////////////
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
      "category": "Water, Health & Sanitation",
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

///////////////////////// Add Aspiration Code //////////////////////////////////////////////
  String? selectedCategory;
  String? selectedSubCategory;
  final TextEditingController descriptionController = TextEditingController();
  // Add Aspiration
  Future<void> asp_submit(BuildContext context) async {
    try {
      bool result = await InternetConnectionChecker().hasConnection;
      final data = {
        "disc": descriptionController.text.trim().toString(),
        "category": selectedCategory.toString(),
        "sub_category": selectedSubCategory.toString(),
      };
      if(result) {
        var response = await dio.post(Api.baseUrl + Api.asp, data: data,);
        if (response.statusCode == 200) {
          var resData = jsonDecode(response.data);
          if (resData["status"] == "1") {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${resData["message"]} (Live)"), backgroundColor: Colors.green,),);
            Get.back();
          } else {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text("${resData["message"]}"),
              backgroundColor: Colors.redAccent,),);
          }
          descriptionController.text = "";
          selectedCategory = "";
          selectedSubCategory = "";
        } else {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text("failed! server down."),
            backgroundColor: Colors.redAccent,),);
        }
      }else{
        int res = await DBConn.instance.insertData(data, 'aspiration');
        if(res > 0){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Aspirations Added Successfully!(Local)"), backgroundColor: Colors.green,),);
          // await controller.getOneFamily(id);
          Get.back();
          descriptionController.text = "";
          selectedCategory = "";
          selectedSubCategory = "";
        }else{
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Failed! something went wrong!(Local)"), backgroundColor: Colors.redAccent,),);
          Get.back();
        }
      }

    }catch(e){
      print(e);
    }
  }
  // category
  final List<Map<String, String>> categories = [
    {
      "title": "Personal Aspirations",
      "icon": "assets/prsnl.png",
    },
    {
      "title": "Family Aspirations",
      "icon": "assets/fmly.png",
    },
    {
      "title": "Social Aspirations",
      "icon": "assets/social.png",
    },
    {
      "title": "Other Aspirations",
      "icon": "assets/other.png",
    },
  ];
  // subcategory
  final List<Map<String, String>> subCategories = [
    {"label": "Livelihoods & Productive Asset Ownership", "image": "assets/goat.png"},
    {"label": "Water, Health & Sanitation", "image": "assets/whs.png"},
    {"label": "Housing & Asset Ownership", "image": "assets/hao.png"},
    {"label": "Knowledge, Awareness & Access to Government Schemes", "image": "assets/card.png"},
  ];

///////////////////////// Add Feedback Code ///////////////////////////////////////////////
  var selectedOptions = <int, int>{}.obs;
  void selectOption(int questionId, int optIndex) {
    selectedOptions[questionId] = optIndex;
  }
  final List<Map<String, dynamic>> options = [
    {"label": "Achieved", "icon": "assets/ach.png"},
    {"label": "Partially Achieved", "icon": "assets/pa.png"},
    {"label": "Not Achieved", "icon": "assets/na.png"},
  ];

  Widget buildCategory(String title, List<String> questions) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style:
          const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        ...List.generate(questions.length, (qIndex) {
          int questionId = title.hashCode + qIndex; // unique key
          return Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("${qIndex + 1}. ${questions[qIndex]}",
                    style: const TextStyle(fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                Obx(() => Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(feedcontroller.options.length, (optIndex) {
                    bool isSelected = feedcontroller.selectedOptions[questionId] == optIndex;

                    return GestureDetector(
                      onTap: () => selectOption(questionId, optIndex),
                      child: Container(
                        margin: const EdgeInsets.only(right: 16),
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.green.withOpacity(0.2)
                              : Colors.transparent,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected ? Colors.green : Colors.grey,
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        child: Image.asset(
                          feedcontroller.options[optIndex]["icon"],
                          height: 40,
                          width: 40,
                        ),
                      ),
                    );
                  }),
                )),
                const SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: feedcontroller.options
                      .map((o) => Container(
                    width: 70,
                    alignment: Alignment.center,
                    child: Text(
                      o["label"],
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 11),
                    ),
                  ))
                      .toList(),
                )
              ],
            ),
          );
        }),
      ],
    );
  }

///////////////////////// Add Remark Code ////////////////////////////////////////////////
  final TextEditingController challangesController     = TextEditingController();
  final TextEditingController wayforwardController     = TextEditingController();

///////////////////////// Add Family Code ////////////////////////////////////////////////
  var panch = <Map<String, dynamic>>[].obs;
  var vill = <Map<String, dynamic>>[].obs;
  var selectedPanchayet = RxnString();
  var selectedVillage = RxnString();
  File? profileImage;

  final formKey = GlobalKey<FormState>();
  final TextEditingController nameController     = TextEditingController();
  final TextEditingController pidController     = TextEditingController();
  final TextEditingController ageController      = TextEditingController();
  final TextEditingController tolaController     = TextEditingController();
  final TextEditingController clfController      = TextEditingController();
  final TextEditingController dateController     = TextEditingController();
  final TextEditingController contectController  = TextEditingController();
  final TextEditingController fmlyheadController = TextEditingController();
  final TextEditingController coachnameController= TextEditingController();
  final TextEditingController contectcoachController= TextEditingController();
  final TextEditingController hhvisitController= TextEditingController();

  final String coach_id = "123";

  final String photo = "parsong.jpg";
  // Dropdown values
  String? selectedquali;
  String? marriage;
  String? fmly_mem;
  // Radio value
  String shgm = "";
  String r_shgm = "";
  String lightrate = "";
  String abled = "";

  Future<void> insertfamilyData(BuildContext context) async {
    bool result = await InternetConnectionChecker().hasConnection;

    // id = await SharedPreferHelper.getPrefString('id', '');
    // type = await SharedPreferHelper.getPrefString('type', '');
    try {
      final dataa = {
        "full_name": nameController.text.toString(),
        "participant_id": pidController.text.toString(),
        "age": ageController.text.toString(),
        "panchayat": selectedPanchayet.value ?? "",
        "village": selectedVillage.value ?? "",
        "tola": tolaController.text.toString(),
        "clf_Name": clfController.text.toString(),
        "date": dateController.text.toString(),
        "marriage": marriage ?? "",
        "contact_no": contectController.text,
        "qualification": selectedquali ?? "",
        "family_mem": fmly_mem ?? "",
        "f_head": fmlyheadController.text,
        "literate": lightrate,
        "abled": abled,
        "m_of_shg": shgm,
        "r_of_shg": r_shgm,
        "coach_name": coachnameController.text.toString(),
        "coach_contact_no": contectcoachController.text.toString(),
        "hh_visit_day": hhvisitController.text.toString(),
        "image": photo,
        "status": 0
      };
      // if internet then send server
      if(result) {
        dataa["status"] = 1;
        var response = await dio.post(Api.baseUrl+Api.addfamiy,data: dataa);
        if (response.statusCode == 200) {
          var resData = response.data;
          if (resData["status"] == "1") {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${resData["message"]} (Live)"), backgroundColor: Colors.green,),);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${resData["message"]}"), backgroundColor: Colors.redAccent,),);
          }
        } else {
          dataa["status"] = 0;
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("failed! server down."), backgroundColor: Colors.redAccent,),);
        }
      }
      // its always send local
        final int res = await DBConn.instance.insertData(dataa, 'family_data');

      nameController.text = "";
      pidController.text = "";
      ageController.text = "";
      selectedPanchayet.value = "";
      selectedVillage.value = "";
      tolaController.text = "";
      clfController.text = "";
      dateController.text = "";
      marriage = "";
      contectController.text = "";
      selectedquali = "";
      fmly_mem = "";
      fmlyheadController.text = "";
      lightrate = "";
      abled = "";
      shgm = "";
      r_shgm = "";
      coachnameController.text = "";
      contectcoachController.text = "";
      hhvisitController.text = "";
      await getfamilylist();
      Get.back();
    }
    catch(e){
      print(e);
    }
  }

  Future<void> getPanchayet() async {
    var data = await fetchDataFromApi('http://traningl.indevconsultancy.in/upendra/lalapi/panchayet.php');
    panch.assignAll(data);
    selectedPanchayet.value = null;
  }
  Future<void> getVill() async{
    var data = await fetchDataFromApi('http://traningl.indevconsultancy.in/upendra/lalapi/getvillage.php');
    vill.assignAll(data);
    selectedVillage.value = null;
  }
  Future<void> getfamilylist() async{
    String qry = "Select * from family_data";
    List<AddFamily> res = await DBConn.instance.SelectData(qry, (map) => AddFamily.fromMap(map),);
    families.assignAll(res);
  }

  Future<List<Map<String, dynamic>>> fetchDataFromApi(String url) async {
    try {
      final uri = Uri.parse(url);
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        // Ensure 'data' exists and is a List
        if (data['data'] != null && data['data'] is List) {
          return List<Map<String, dynamic>>.from(data['data']);
        } else {
          return []; // Empty list if no data
        }
      } else {
        print("Failed to fetch data. Status code: ${response.statusCode}");
        return [];
      }
    } catch (e) {
      print("Error fetching data: $e");
      return [];
    }
  }

//////////////////////////////// View Family /////////////////////////////////////
Future<void> getFamily(int id) async{
  String qry = "Select * from family_data where id = $id";
  List<AddFamily> res = await DBConn.instance.SelectData(qry, (map) => AddFamily.fromMap(map),);
  viewfamilydata.assignAll(res);
}

}