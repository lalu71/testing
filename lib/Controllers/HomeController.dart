import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:laljee/Login/loginscreen.dart';
import 'package:laljee/Modals/add_asp.dart';
import 'package:laljee/Modals/add_family.dart';
import 'package:laljee/db_helper/Api.dart';
import 'package:laljee/db_helper/BrandColors.dart';
import 'package:laljee/db_helper/DBConn.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sqflite/sqflite.dart';

class Homecontroller extends GetxController {
  final Dio dio = Dio();
  var synccount = 0.obs;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  ScrollController scrollController = ScrollController();
  final List<Map<String, dynamic>> cards = [
    {
      "title": "Samaveshi Ajeevika Yojana",
      "subtitle": "Hamare Sapne steps towards a better future",
      "color": Color(0xFFFDB932)
    },
    {
      "title": "Women Empowerment",
      "subtitle": "Creating opportunities for rural women",
      "color": Color(0xFF1E9092)
    },
    {
      "title": "Skill Development Program",
      "subtitle": "Training for better livelihood",
      "color": Color(0xFF5E50A1)
    },
  ];

  @override
  void onInit() {
    super.onInit();
    startAutoScroll();
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  @override
  void onReady() {
    super.onReady();
    count_sync();
  }

  // Sync data here
  void upload_pending_data(BuildContext context) async {
    SmartDialog.showLoading(backDismiss: false, clickMaskDismiss: false);
    int data1 = 0,data2 = 0;

    // push data on live of aspiration
    String query1 = "Select * from aspiration where status = 0";
    List<AddAsp> resultt1 = await DBConn.instance.SelectData(query1,(map) => AddAsp.fromMap(map),);
    data1 = resultt1.length;

    // push data on live of participant
    String query2 = "Select * from family_data where status = 0";
    List<AddFamily> resultt2 = await DBConn.instance.SelectData(query2,(map) => AddFamily.fromMap(map),);
    data2 = resultt2.length;
    // if no any data for sync the exit here
    if(data1 < 1 && data2 < 1){
      SmartDialog.dismiss();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("You have no any data for sync"),backgroundColor: Colors.redAccent),);
      return;
    }

    // aspiration data sync
    if(data1 > 0){
      for (var asp in resultt1) {
        try {
          var response = await dio.post(Api.baseUrl + Api.asp, data: asp.toJson(),);
          var resdata = jsonDecode(response.data);
          if (response.statusCode == 200 && resdata["status"] == "1") {
            String updquery = "UPDATE aspiration SET status = 1 WHERE id = ${asp.id}";
            await DBConn.instance.RunQuery(updquery);
            count_sync();
          }
        } catch (e) {
          print("Error uploading ID ${asp.id}: $e");
        }
      }
    }
    // family_data data sync
    if(data2 > 0){
      for (var fml in resultt2) {
        try {
          var data = fml.toJson();
          data["status"] = 1;
          var response = await dio.post(Api.baseUrl + Api.addfamiy, data: data,);
          var resdata = response.data;
          print(resdata);
          print("resp ${response.statusCode}");
          print("status ${resdata["status"]}");
          if (response.statusCode == 200 && resdata["status"] == "1") {
            String updquery = "UPDATE family_data SET status = 1 WHERE id = ${fml.id}";
            await DBConn.instance.RunQuery(updquery);
            count_sync();
          }
        } catch (e) {
          print("Error uploading ID ${fml.id}: $e");
        }
      }
    }
    SmartDialog.dismiss();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("All data sync successfully!"),backgroundColor: Colors.green),);

  }

  // count data for sync
  void count_sync() async{
    int totalCount = 0;

    String query1 = "Select * from aspiration where status = 0";
    List<AddAsp> res1 = await DBConn.instance.SelectData(query1,(map) => AddAsp.fromMap(map),);
    totalCount += res1.length;

    String query2 = "Select * from family_data where status = 0";
    List<AddFamily> res2 = await DBConn.instance.SelectData(query2,(map) => AddFamily.fromMap(map),);
    totalCount += res2.length;

    synccount.value = totalCount;
  }

  // auto scroll code
  void startAutoScroll() {
    double cardWidth = 360.0;
    Timer.periodic(const Duration(seconds: 2), (timer) {
      if (scrollController.hasClients) {
        double maxScroll = scrollController.position.maxScrollExtent;
        double currentScroll = scrollController.offset + cardWidth;

        if (currentScroll >= maxScroll) {
          // Last card ke baad direct start se scroll
          scrollController.jumpTo(0);
        } else {
          scrollController.animateTo(
            currentScroll,
            duration: const Duration(milliseconds: 500), // smooth scroll
            curve: Curves.easeInOut,
          );
        }
      }
    });
  }

  // activity cards
  Widget buildActivityCard(String imagePath, String title, VoidCallback onTap,{int? count}) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 130,
          padding: EdgeInsets.symmetric(vertical: 1, horizontal: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: BrandColors.appColor),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // Center vertically
            crossAxisAlignment:
            CrossAxisAlignment.center, // Center horizontally
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "${count ?? ''}",
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  imagePath,
                  height: 50,
                  width: 50,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 6),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Colors.black,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // bottom exit code
  Widget buildBottomButton(String emoji, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.blue[600],
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.all(8),
          child: Text(
            emoji,
            style: const TextStyle(fontSize: 35), // emoji size
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
      ],
    );
  }

  // logout popup
  Future<void> showLogoutPopup(BuildContext context) async {
    // Show actual logout dialog if no pending sync
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(Icons.power_settings_new, size: 40, color: Colors.red),
                SizedBox(height: 10),
                Text('Log Out',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black)),
                SizedBox(height: 8),
                Text('Are you sure you want to log out?',
                    style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                    textAlign: TextAlign.center),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.black,
                        backgroundColor: Colors.grey[300],
                        padding:
                        EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () => Get.back(),
                      child: Text('Cancel'),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.red,
                        padding:
                        EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () async {
                        Get.offAll(()=>Loginscreen());
                      },
                      child: const Text('Log Out'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // last screen
  Future<bool> onWillPop(BuildContext context) async {
    return await showModalBottomSheet<bool>(
      context: context,
      isDismissible: false,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(16.0),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15),
              topRight: Radius.circular(15),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Text('Exit App?',
                  style:
                  TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Text('Are you sure you want to exit?',
                  style: TextStyle(fontSize: 16, color: Colors.grey[700])),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.black,
                      backgroundColor: Colors.grey[300],
                    ),
                    onPressed: () {
                      Navigator.of(context).pop(false);
                    },
                    child: const Text('No'),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.red,
                    ),
                    onPressed: () {

                    },
                    child: const Text('Yes'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    ) ??
        false;
  }

  // scroll images card code
  Widget buildInfoCard({
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Container(
      width: 344,
      margin: EdgeInsets.only(right: 12),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.star, color: Colors.white), // placeholder icon
          ),
          SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: Colors.white,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 4),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: Colors.white,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

    //////////////////////////////////  Dashboard Code  ////////////////////////////////////////

  final List<Map<String, dynamic>> chartData = [
    {"title": "Feedback", "value": 34, "color": Colors.blue},
    {"title": "Aspiration", "value": 12, "color": Colors.green},
    {"title": "Participant", "value": 20, "color": Colors.orange},
    {"title": "Pending", "value": 15, "color": Colors.red},
  ];
  List<Map<String, dynamic>> vill = [];
  String? selectedVillage;

  //   get village
  Future<void> fetchDataFromApi() async {
    try {
      final uri = Uri.parse('http://traningl.indevconsultancy.in/upendra/lalapi/getvillage.php');
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data['data'] != null && data['data'] is List) {
          vill = List<Map<String, dynamic>>.from(data['data']);
        } else {
          vill = [];
        }
      } else {
        print("Failed to fetch data. Status code: ${response.statusCode}");
        vill = [];
      }
    } catch (e) {
      print("Error fetching data: $e");
      vill = [];
    }
    update();
  }

  // Card builder function
  Widget buildCard(String title, String subtitle, Color color) {
    return SizedBox(
      width: double.infinity,
      height: 70,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: color,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(width: 20,),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Legend builder function
  Widget buildLegend(Color color, String text) {
    return Row(
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 10,
          ),
        ),
      ],
    );
  }

  // export excel
  // Future<String> exportFamilyDataCSV() async {
  //   String query2 = "Select * from family_data";
  //   List<AddFamily> dataList = await DBConn.instance.SelectData(query2,(map) => AddFamily.fromMap(map),);
  //
  //   List<Map<String, dynamic>> mappedList = dataList.map((e) => e.toMap()).toList();
  //
  //   // CSV header
  //   if (dataList.isEmpty) {
  //     throw Exception("No data available to export");
  //   }
  //
  //   List<String> headers = mappedList.first.keys.map((key) => key.toString()).toList();
  //
  //   StringBuffer csvBuffer = StringBuffer();
  //   csvBuffer.writeln(headers.join(','));
  //
  //   for (var row in mappedList) {
  //     List<String> values = [];
  //     for (var h in headers) {
  //       var val = row[h];
  //       // Escape commas or quotes if needed
  //       String cell = val != null ? val.toString() : '';
  //       // Optional: wrap cell in quotes if it contains comma or new line
  //       if (cell.contains(',') || cell.contains('\n') || cell.contains('"')) {
  //         cell = '"${cell.replaceAll('"', '""')}"';
  //       }
  //       values.add(cell);
  //     }
  //     csvBuffer.writeln(values.join(','));
  //   }
  //
  //   Directory dir = await getApplicationDocumentsDirectory();
  //   String path = '${dir.path}/family_data_export.csv';
  //   File file = File(path);
  //   await file.writeAsString(csvBuffer.toString());
  //
  //   return path;
  // }

  Future<String> exportFamilyDataCSVPublic() async {
    bool granted = await requestStoragePermission();
    if (!granted) {
      throw Exception("Storage permission denied");
    }

    String query2 = "Select * from family_data";
    List<AddFamily> dataList = await DBConn.instance.SelectData(
        query2, (map) => AddFamily.fromMap(map));

    if (dataList.isEmpty) throw Exception("No data available to export");

    List<Map<String, dynamic>> mappedList =
    dataList.map((e) => e.toMap()).toList();
    List<String> headers = mappedList.first.keys.map((e) => e.toString()).toList();

    StringBuffer csvBuffer = StringBuffer();
    csvBuffer.writeln(headers.join(','));
    for (var row in mappedList) {
      List<String> values = [];
      for (var h in headers) {
        String cell = row[h]?.toString() ?? '';
        if (cell.contains(',') || cell.contains('\n') || cell.contains('"')) {
          cell = '"${cell.replaceAll('"', '""')}"';
        }
        values.add(cell);
      }
      csvBuffer.writeln(values.join(','));
    }

    // Get Downloads folder
    Directory? downloadsDir;
    if (Platform.isAndroid) {
      downloadsDir = Directory('/storage/emulated/0/Download');
    } else {
      downloadsDir = await getApplicationDocumentsDirectory(); // iOS fallback
    }

    String path = '${downloadsDir.path}/dump_data.csv';
    File file = File(path);
    await file.writeAsString(csvBuffer.toString());

    return path;
  }

  Future<bool> requestStoragePermission() async {
    var status = await Permission.storage.status;
    if (!status.isGranted) {
      status = await Permission.storage.request();
    }
    return status.isGranted;
  }
}