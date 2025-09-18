import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:laljee/Controllers/HomeController.dart';
import 'package:laljee/db_helper/BrandColors.dart';
import 'HomeScreen.dart';

Homecontroller dashcontroller = Get.find<Homecontroller>();

class Dashboardscreen extends StatefulWidget {
  const Dashboardscreen({super.key});

  @override
  State<Dashboardscreen> createState() => _DashboardscreenState();
}
class _DashboardscreenState extends State<Dashboardscreen> {

  @override
  void initState() {
    super.initState();
    dashcontroller.fetchDataFromApi();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: BrandColors.appbackgroundColor,
      backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: BrandColors.appColor,
          elevation: 2,
          automaticallyImplyLeading: false,
          leadingWidth: 40,
          titleSpacing: 0,
          title: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              const Text(
                'Dashboard',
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
        body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text("Welcome! Laljee",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold,),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Container(
              height: 40,
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 0),
              decoration: BoxDecoration(
                color: Colors.white, // dropdown background
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: BrandColors.appColor, width: 1),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  hint: Text(
                    "Select Village",
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                  value: dashcontroller.selectedVillage,
                  isExpanded: true,
                  icon: Icon(Icons.arrow_drop_down, color: BrandColors.appColor),
                  dropdownColor: Colors.white,
                  onChanged: (String? newValue) {
                    setState(() {
                      dashcontroller.selectedVillage = newValue;
                    });
                  },
                  items: dashcontroller.vill.map((r) {
                    return DropdownMenuItem<String>(
                      value: r['village_id'],
                      child: Text(r['village_name']),
                    );
                  }).toList(),
                ),
              ),
            ),

            const SizedBox(height: 20),
            SizedBox(
              height: 180,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  double maxY = 40;
                  return Stack(
                    children: [
                      // Chart
                      BarChart(
                        BarChartData(
                          alignment: BarChartAlignment.spaceAround,
                          maxY: maxY,
                          minY: 0,
                          gridData: FlGridData(
                            show: true,
                            drawVerticalLine: false,
                            horizontalInterval: 5,
                          ),
                          borderData: FlBorderData(
                            show: true,
                            border: Border(
                              left: BorderSide(color: Colors.black.withOpacity(0.5)),
                              bottom: BorderSide(color: Colors.black.withOpacity(0.5)),
                            ),
                          ),
                          titlesData: FlTitlesData(
                            leftTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                reservedSize: 30,
                                interval: 10,
                                getTitlesWidget: (value, meta) {
                                  return Text(
                                    value.toInt().toString(),
                                    style: const TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  );
                                },
                              ),
                            ),
                            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          ),
                          barGroups: List.generate(dashcontroller.chartData.length, (index) {
                            return BarChartGroupData(
                              x: index,
                              barRods: [
                                BarChartRodData(
                                  toY: dashcontroller.chartData[index]["value"].toDouble(),
                                  color: dashcontroller.chartData[index]["color"],
                                  width: 35,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ],
                            );
                          }),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 2),
            const Text(
              "Current Status",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            // Legend below Pie Chart
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                dashcontroller.buildLegend(Colors.blue, "Assigned"),
                dashcontroller.buildLegend(Colors.green, "Completed"),
                dashcontroller.buildLegend(Colors.orange, "Partially Completed"),
                dashcontroller.buildLegend(Colors.red, "Pending"),
              ],
            ),

            const SizedBox(height: 20),
            dashcontroller.buildCard("Participant Assigned", "34", Colors.blue),
            const SizedBox(height: 6),
            dashcontroller.buildCard("Aspiration identification & bucketing, feedback collected", "12", Colors.green),
            const SizedBox(height: 6),
            dashcontroller.buildCard(" Aspirations identification done but feedback pending", "20", Colors.orange),
            const SizedBox(height: 6),
            dashcontroller.buildCard("All actions pending", "15", Colors.red),
            SizedBox(height: 33),
            // Baar Chart (outside card)

          ],
        ),
      ),
    );
  }

}
