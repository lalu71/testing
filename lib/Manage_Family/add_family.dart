
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:laljee/Controllers/familycontroller.dart';
import 'package:laljee/Homepage/HomeScreen.dart';
import 'package:laljee/db_helper/BrandColors.dart';

Familycontroller addfmly = Get.find<Familycontroller>();

class Addfamily extends StatefulWidget {
  const Addfamily({super.key});

  @override
  State<Addfamily> createState() => _AddfamilyState();
}

class _AddfamilyState extends State<Addfamily> {
  String id="";
  String type="";

  @override
  void initState() {
    super.initState();
    addfmly.getPanchayet();
    addfmly.getVill();
  }

  Future<void> _pickImage() async {
    File? _profileImage;
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _profileImage = File(picked.path);
      });
    }
  }
  // Date Picker
  Future<void> _pickDate(TextEditingController controller) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: BrandColors.apporangeColor, // header & selected date
              onPrimary: Colors.white,             // text on selected date
              onSurface: Colors.black,             // default text color
            ),
            dialogBackgroundColor: Colors.white,   // background of date picker
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      controller.text = DateFormat('dd-MM-yyyy').format(picked);
    }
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
        Text('Add Participant',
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
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Form(
          key: addfmly.formKey,
          child: ListView(
            children: [
              buildTextField("Program Participent", "Enter name of the program participent", addfmly.nameController,isRequired: true,),
              const SizedBox(height: 12),
              buildTextField("Participant ID", "Enter Unique Id", addfmly.pidController,inputType: TextInputType.phone,isRequired: true,isPhone: true,minLength: 10,maxLength: 10),
              const SizedBox(height: 12),
              buildTextField("Age of the Project Participant", "Enter age", addfmly.ageController,inputType: TextInputType.number,isRequired: true,minLength: 1,maxLength: 3),
              const SizedBox(height: 12),
              // Relation Dropdown
              SizedBox(
                height: 90,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Label above dropdown
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4, left: 4),
                      child: Row(
                        children: const [
                          Text(
                            "Select Panchayet",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(width: 4),
                          Text(
                            "*",
                            style: TextStyle(color: Colors.red, fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                    // Dropdown field
                    Expanded(
                      child: Obx(()=> DropdownButtonFormField<String>(
                        value: addfmly.selectedPanchayet.value,
                        dropdownColor: Colors.white,
                        decoration: InputDecoration(
                          hintText: "Select panchayet",
                          filled: true,
                          fillColor: Colors.white,
                          hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 14),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: const BorderSide(color: BrandColors.apporangeColor, width: 1.5),
                          ),
                          contentPadding: const EdgeInsets.only(
                              left: 16,
                              right: 16,
                              top: 8,
                              bottom: 8
                          ),
                        ),
                        items: addfmly.panch.map((r) {
                          return DropdownMenuItem<String>(
                            value: r['gp_id'],
                            child: Text(r['gp_name']),
                          );
                        }).toList(),
                        onChanged: (value) => setState(() => addfmly.selectedPanchayet.value = value),
                        validator: (value) =>
                        value == null ? "Please select panchayet" : null,
                      ),
                    ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 75,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Label above dropdown
                    Padding(
                      padding: const EdgeInsets.only(bottom: 2, left: 4),
                      child: Row(
                        children: const [
                          Text(
                            "Select Village",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(width: 4),
                          Text(
                            "*",
                            style: TextStyle(
                              color: Colors.red,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Dropdown field
                    Expanded(
                      child: Obx(()=> DropdownButtonFormField<String>(
                        value: addfmly.selectedVillage.value,
                        dropdownColor: Colors.white,
                        decoration: InputDecoration(
                          hintText: "Select village",
                          filled: true,
                          fillColor: Colors.white,
                          hintStyle: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: const BorderSide(color: BrandColors.apporangeColor, width: 1.5),
                          ),
                          contentPadding: const EdgeInsets.only(
                            left: 16,
                            right: 16,
                            top: 8,
                            bottom: 8,
                          ),
                        ),
                        items: addfmly.vill.map((r) {
                          return DropdownMenuItem<String>(
                            value: r['village_id'],
                            child: Text(r['village_name']),
                          );
                        }).toList(),
                        onChanged: (value) => setState(() => addfmly.selectedVillage.value = value),
                        validator: (value) =>
                        value == null ? "Please select village" : null,
                      ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              buildTextField("Tola/Para", "Enter tola/para", addfmly.tolaController,isRequired: true),
              const SizedBox(height: 12),
              buildTextField("Name of the endorsing Community Institution (VO/CLF/GPLF)", "Enter CLF/VO/GPLF name", addfmly.clfController,isRequired: true),
              const SizedBox(height: 12),
              // Date Picker Field
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Label above field
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      children: const [
                        Text(
                          "Month and Year of Selection",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(width: 4),
                        Text(
                          "*",
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 49,
                    child: TextFormField(
                      controller: addfmly.dateController,
                      readOnly: true,
                      decoration: InputDecoration(
                        hintText: "Select month & year",
                        filled: true,
                        fillColor: Colors.white,
                        hintStyle: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: BrandColors.apporangeColor, width: 1.5),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(Icons.calendar_today, color: BrandColors.apporangeColor),
                          onPressed: ()=> _pickDate(addfmly.dateController),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Label above dropdown
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6, left: 4),
                    child: Row(
                      children: const [
                        Text(
                          "Marital Status of the Project Participant",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(width: 4),
                        Text(
                          "*",
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 49,
                    child: DropdownButtonFormField<String>(
                      dropdownColor: Colors.white,
                      decoration: InputDecoration(
                        hintText: "Select marital status",
                        filled: true,
                        fillColor: Colors.white,
                        hintStyle: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(
                            color: BrandColors.apporangeColor,
                            width: 1.5,
                          ),
                        ),
                      ),
                      items: ["Single","Married","Widowed","Divorced","Separated","Other"]
                          .map((r) => DropdownMenuItem(
                        value: r,
                        child: Text(
                          r,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                        ),
                      ))
                          .toList(),
                      onChanged: (value) => setState(() => addfmly.marriage = value),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              buildTextField("Mobile Number of the Project Participant", "Enter Mobile No.", addfmly.contectController,inputType: TextInputType.phone,isRequired: true,isPhone: true,minLength: 10,maxLength: 10),
              const SizedBox(height: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Fixed label above dropdown
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6, left: 4),
                    child: Row(
                      children: const [
                        Text(
                          "Level of Education",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(width: 4),
                        Text(
                          "*",
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 49,
                    child: DropdownButtonFormField<String>(
                      dropdownColor: Colors.white,
                      decoration: InputDecoration(
                        hintText: "Select qualification",
                        filled: true,
                        fillColor: Colors.white,
                        hintStyle: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(
                            color: BrandColors.apporangeColor,
                            width: 1.5,
                          ),
                        ),
                      ),
                      items: ["No Formal Education", "Primary Education (I-VIII)", "Secondary Education (IX-X)", "Higher Secondary Education (XI-XII)", "Diploma", "Other"]
                          .map((r) => DropdownMenuItem(
                        value: r,
                        child: Text(
                          r,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                        ),
                      ))
                          .toList(),
                      onChanged: (value) => setState(() => addfmly.selectedquali = value),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Fixed label above dropdown
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6, left: 4),
                    child: Row(
                      children: const [
                        Text(
                          "No. of Family Members",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(width: 4),
                        Text(
                          "*",
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 49,
                    child: DropdownButtonFormField<String>(
                      value: addfmly.fmly_mem?.isNotEmpty == true ? addfmly.fmly_mem : null,
                      dropdownColor: Colors.white,
                      decoration: InputDecoration(
                        hintText: "Select members",
                        filled: true,
                        fillColor: Colors.white,
                        hintStyle: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(
                            color: BrandColors.apporangeColor,
                            width: 1.5,
                          ),
                        ),
                      ),
                      items: ["1", "2", "3", "3+"]
                          .map((r) => DropdownMenuItem(
                        value: r,
                        child: Text(
                          r,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                        ),
                      ))
                          .toList(),
                      onChanged: (value) => setState(() => addfmly.fmly_mem = value),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              buildTextField("Name of the Head of the Family", "Enter haed name of family member", addfmly.fmlyheadController,isRequired: true),
              const SizedBox(height: 12),
              // Radio Buttons
              Row(
                children: const [
                  Text("Whether Signature Literate", style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16, color: Colors.black87,),),
                  SizedBox(width: 4),
                  Text("*", style: TextStyle(color: Colors.red, fontSize: 16,),),
                ],
              ),
              Row(
                children: [
                  Radio<String>(
                    value: "yes",
                    activeColor: BrandColors.apporangeColor,
                    groupValue: addfmly.lightrate,
                    onChanged: (value) => setState(() => addfmly.lightrate = value!),
                  ),
                  const Text("Yes"),
                  Radio<String>(
                    value: "no",
                    activeColor: BrandColors.apporangeColor,
                    groupValue: addfmly.lightrate,
                    onChanged: (value) => setState(() => addfmly.lightrate = value!),
                  ),
                  const Text("No"),
                ],
              ),
              const SizedBox(height: 20),
              // Radio Buttons
              Row(
                children: const [
                  Text("Any Differently abled person in the family?", style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16, color: Colors.black87,),),
                  SizedBox(width: 4),
                  Text("*", style: TextStyle(color: Colors.red, fontSize: 16,),),
                ],
              ),
              Row(
                children: [
                  Radio<String>(
                    value: "yes",
                    activeColor: BrandColors.apporangeColor,
                    groupValue: addfmly.abled,
                    onChanged: (value) => setState(() => addfmly.abled = value!),
                  ),
                  const Text("Yes"),
                  Radio<String>(
                    value: "no",
                    activeColor: BrandColors.apporangeColor,
                    groupValue: addfmly.abled,
                    onChanged: (value) => setState(() => addfmly.abled = value!),
                  ),
                  const Text("No"),
                ],
              ),
              const SizedBox(height: 20),
              // Radio Buttons
              Wrap(
                children: const [
                  Text("Are you a member of any SHG in your village?", style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16, color: Colors.black87,),),
                  SizedBox(width: 4),
                  Text("*", style: TextStyle(color: Colors.red, fontSize: 16,),),
                ],
              ),
              Row(
                children: [
                  Radio<String>(
                    value: "yes",
                    activeColor: BrandColors.apporangeColor,
                    groupValue: addfmly.shgm,
                    onChanged: (value) => setState(() => addfmly.shgm = value!),
                  ),
                  const Text("Yes"),
                  Radio<String>(
                    value: "no",
                    activeColor: BrandColors.apporangeColor,
                    groupValue: addfmly.shgm,
                    onChanged: (value) => setState(() => addfmly.shgm = value!),
                  ),
                  const Text("No"),
                ],
              ),
              // Conditional Radio Field
              if (addfmly.shgm == "yes") ...[
                const SizedBox(height: 8),
                const Text(
                  "do you attend any SHG meetings?",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                Row(
                  children: [
                    Radio<String>(
                      value: "yes",
                      activeColor: BrandColors.apporangeColor,
                      groupValue: addfmly.r_shgm,
                      onChanged: (value) =>
                          setState(() => addfmly.r_shgm = value!),
                    ),
                    const Text("Yes"),
                    Radio<String>(
                      value: "no",
                      activeColor: BrandColors.apporangeColor,
                      groupValue: addfmly.r_shgm,
                      onChanged: (value) =>
                          setState(() => addfmly.r_shgm = value!),
                    ),
                    const Text("No"),
                  ],
                ),
              ] else if(addfmly.shgm == "no") ...[
                const SizedBox(height: 8),
                const Text(
                  "would you want to be a SHG member?",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                Row(
                  children: [
                    Radio<String>(
                      value: "yes",
                      activeColor: BrandColors.apporangeColor,
                      groupValue: addfmly.r_shgm,
                      onChanged: (value) =>
                          setState(() => addfmly.r_shgm = value!),
                    ),
                    const Text("Yes"),
                    Radio<String>(
                      value: "no",
                      activeColor: BrandColors.apporangeColor,
                      groupValue: addfmly.r_shgm,
                      onChanged: (value) =>
                          setState(() => addfmly.r_shgm = value!),
                    ),
                    const Text("No"),
                  ],
                ),
              ],
              const SizedBox(height: 20),
              buildTextField("Name of Coach ", "Enter coach name", addfmly.coachnameController,isRequired: true,),
              const SizedBox(height: 12),
              buildTextField("Coach Contact Number", "Enter coach contact no", addfmly.contectcoachController,inputType: TextInputType.phone,isRequired: true,isPhone: true,minLength: 10,maxLength: 10),
              const SizedBox(height: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Label above field
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      children: const [
                        Text(
                          "HH Visit Day",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(width: 4),
                        Text(
                          "*",
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 49,
                    child: TextFormField(
                      controller: addfmly.hhvisitController,
                      readOnly: true,
                      decoration: InputDecoration(
                        hintText: "Select date",
                        filled: true,
                        fillColor: Colors.white,
                        hintStyle: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: BrandColors.apporangeColor, width: 1.5),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(Icons.calendar_today, color: BrandColors.apporangeColor),
                          onPressed: ()=> _pickDate(addfmly.hhvisitController),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Upload Image",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      border: Border.all(color: BrandColors.apporangeColor),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        // Gallery button
                        InkWell(
                          onTap: _pickImage,
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            height: 90,
                            width: 90,
                            decoration: BoxDecoration(
                              color: BrandColors.applightColor,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: BrandColors.appgreenColor,
                                  blurRadius: 4,
                                  offset: const Offset(2, 2),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.image,
                              size: 28,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Image preview with cross button
                        Expanded(
                          child: addfmly.profileImage == null
                              ? const SizedBox()
                              : Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.file(
                                  addfmly.profileImage!,
                                  fit: BoxFit.contain,
                                  height: 80,
                                  width: double.infinity,
                                ),
                              ),
                              Positioned(
                                top: 4,
                                right: 4,
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      addfmly.profileImage = null; // image remove
                                    });
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.black54,
                                      shape: BoxShape.circle,
                                    ),
                                    padding: const EdgeInsets.all(4),
                                    child: const Icon(
                                      Icons.close,
                                      size: 16,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Add Button
              ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: BrandColors.apporangeColor,
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 3,
                    shadowColor: Colors.black.withOpacity(0.3), // optional shadow color
                  ),
                  onPressed: () {
                    // if (addfmly.formKey.currentState!.validate()) {
                      addfmly.insertfamilyData(context);
                    // }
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
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTextField(
      String label,
      String hint,
      TextEditingController controller, {
        TextInputType inputType = TextInputType.text,
        bool isRequired = false,
        bool isPhone = false,
        bool isEmail = false,
        int? minLength,
        int? maxLength,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label with optional red star
        Padding(
          padding: const EdgeInsets.only(bottom: 4, left: 4),
          child: Wrap(
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
              if (isRequired) ...[
                const SizedBox(width: 4),
                const Text(
                  "*",
                  style: TextStyle(color: Colors.red, fontSize: 16),
                ),
              ]
            ],
          ),
        ),

        // TextFormField
        TextFormField(
          controller: controller,
          keyboardType: inputType,
          inputFormatters: [
            if (isPhone) FilteringTextInputFormatter.digitsOnly,
            if (maxLength != null) LengthLimitingTextInputFormatter(maxLength), // limit
          ],
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.white,
            hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(
                color: BrandColors.apporangeColor,
                width: 1.5,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
          ),
        ),
      ],
    );
  }
}
