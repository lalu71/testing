class AddAsp {
  int? id;
  String? disc;
  String? category;
  String? sub_category;
  String? status;

  AddAsp({
    this.id,
    this.disc,
    this.category,
    this.sub_category,
    this.status = "0",
  });

  static const String tableName = "aspiration";

  // Columns
  static const String columnId = "id";
  static const String columnDesc = "disc";
  static const String columnCategory = "category";
  static const String columnScategory = "sub_category";
  static const String columnStatus = "status";

  static const String createTable =
      "CREATE TABLE $tableName ("
      "$columnId INTEGER PRIMARY KEY AUTOINCREMENT, "
      "$columnDesc TEXT, "
      "$columnCategory TEXT, "
      "$columnScategory TEXT, "
      "$columnStatus TEXT DEFAULT '0'"
      ")";

  // Convert from Map
  factory AddAsp.fromMap(Map<String, dynamic> json) {
    return AddAsp(
      id: json[columnId],
      disc: json[columnDesc],
      category: json[columnCategory],
      sub_category: json[columnScategory],
      status: json[columnStatus],
    );
  }

  // Convert to Map
  Map<String, dynamic> toMap() {
    return {
      columnId: id,
      columnDesc: disc,
      columnCategory: category,
      columnScategory: sub_category,
      columnStatus: status,
    };
  }

  // Convert to JSON (for API)
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "disc": disc,
      "category": category,
      "sub_category": sub_category,
      "status": status,
    };
  }
}
