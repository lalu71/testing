class AddFamily {
  int? id;
  String? full_name;
  String? participant_id;
  String? age;
  String? panchayat;
  String? village;
  String? tola;
  String? clf_name;
  String? date;
  String? marriage;
  String? contact_no;
  String? qualification;
  String? family_mem;
  String? f_head;
  String? literate;
  String? abled;
  String? m_of_shg;
  String? r_of_shg;
  String? coach_name;
  String? coach_contact_no;
  String? hh_visit_day;
  String? image;
  String? status;

  AddFamily({
    this.id,
    this.full_name,
    this.participant_id,
    this.age,
    this.panchayat,
    this.village,
    this.tola,
    this.clf_name,
    this.date,
    this.marriage,
    this.contact_no,
    this.qualification,
    this.family_mem,
    this.f_head,
    this.literate,
    this.abled,
    this.m_of_shg,
    this.r_of_shg,
    this.coach_name,
    this.coach_contact_no,
    this.hh_visit_day,
    this.image,
    this.status = "0",
  });

  static const String tableName = "family_data";

  // Columns
  static const String columnId = "id";
  static const String columnFullName = "full_name";
  static const String columnParticipantId = "participant_id";
  static const String columnAge = "age";
  static const String columnPanchayat = "panchayat";
  static const String columnVillage = "village";
  static const String columnTola = "tola";
  static const String columnClfName = "clf_name";
  static const String columnDate = "date";
  static const String columnMarriage = "marriage";
  static const String columnContactNo = "contact_no";
  static const String columnQualification = "qualification";
  static const String columnFamilyMem = "family_mem";
  static const String columnFhead = "f_head";
  static const String columnLiterate = "literate";
  static const String columnAbled = "abled";
  static const String columnMofShg = "m_of_shg";
  static const String columnRofShg = "r_of_shg";
  static const String columnCoachName = "coach_name";
  static const String columnCoachContactNo = "coach_contact_no";
  static const String columnHhVisitDay = "hh_visit_day";
  static const String columnImage = "image";
  static const String columnStatus = "status";

  static const String createTable = '''
    CREATE TABLE $tableName (
      $columnId INTEGER PRIMARY KEY AUTOINCREMENT,
      $columnFullName TEXT,
      $columnParticipantId TEXT,
      $columnAge TEXT,
      $columnPanchayat TEXT,
      $columnVillage TEXT,
      $columnTola TEXT,
      $columnClfName TEXT,
      $columnDate TEXT,
      $columnMarriage TEXT,
      $columnContactNo TEXT,
      $columnQualification TEXT,
      $columnFamilyMem TEXT,
      $columnFhead TEXT,
      $columnLiterate TEXT,
      $columnAbled TEXT,
      $columnMofShg TEXT,
      $columnRofShg TEXT,
      $columnCoachName TEXT,
      $columnCoachContactNo TEXT,
      $columnHhVisitDay TEXT,
      $columnImage TEXT,
      $columnStatus TEXT DEFAULT '0'
    )
  ''';

  // Convert from Map
  factory AddFamily.fromMap(Map<String, dynamic> json) {
    return AddFamily(
      id: json[AddFamily.columnId] is int ? json[AddFamily.columnId] : int.tryParse(json[AddFamily.columnId]?.toString() ?? ''),
      full_name: json[columnFullName],
      participant_id: json[columnParticipantId],
      age: json[columnAge],
      panchayat: json[columnPanchayat],
      village: json[columnVillage],
      tola: json[columnTola],
      clf_name: json[columnClfName],
      date: json[columnDate],
      marriage: json[columnMarriage],
      contact_no: json[columnContactNo],
      qualification: json[columnQualification],
      family_mem: json[columnFamilyMem],
      f_head: json[columnFhead],
      literate: json[columnLiterate],
      abled: json[columnAbled],
      m_of_shg: json[columnMofShg],
      r_of_shg: json[columnRofShg],
      coach_name: json[columnCoachName],
      coach_contact_no: json[columnCoachContactNo],
      hh_visit_day: json[columnHhVisitDay],
      image: json[columnImage],
      status: json[columnStatus]?.toString() ?? "0",
    );
  }

  // to json
  Map<String, dynamic> toJson() {
    return {
      "full_name": full_name,
      "participant_id": participant_id,
      "age": age,
      "panchayat": panchayat,
      "village": village,
      "tola": tola,
      "clf_name": clf_name,
      "date": date,
      "marriage": marriage,
      "contact_no": contact_no,
      "qualification": qualification,
      "family_mem": family_mem,
      "f_head": f_head,
      "literate": literate,
      "abled": abled,
      "m_of_shg": m_of_shg,
      "r_of_shg": r_of_shg,
      "coach_name": coach_name,
      "coach_contact_no": coach_contact_no,
      "hh_visit_day": hh_visit_day,
      "image": image,
      "status": status ?? "0",
    };
  }

  // Convert to Map
  Map<String, dynamic> toMap() {
    return {
      columnId: id,
      columnFullName: full_name,
      columnParticipantId: participant_id,
      columnAge: age,
      columnPanchayat: panchayat,
      columnVillage: village,
      columnTola: tola,
      columnClfName: clf_name,
      columnDate: date,
      columnMarriage: marriage,
      columnContactNo: contact_no,
      columnQualification: qualification,
      columnFamilyMem: family_mem,
      columnFhead: f_head,
      columnLiterate: literate,
      columnAbled: abled,
      columnMofShg: m_of_shg,
      columnRofShg: r_of_shg,
      columnCoachName: coach_name,
      columnCoachContactNo: coach_contact_no,
      columnHhVisitDay: hh_visit_day,
      columnImage: image,
      columnStatus: status ?? "0",
    };
  }

  Map<String, dynamic> toMapForUpdate() {
    final map = toMap();
    map.remove('id');
    return map;
  }
}
