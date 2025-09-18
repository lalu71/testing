class AddRmk {
  int? id;
  String? name;
  String? state;
  String? district;
  String? block;
  String? panchayet;
  String? challenges;
  String? wForword;

  AddRmk({
    this.id,
    this.name,
    this.state,
    this.district,
    this.block,
    this.panchayet,
    this.challenges,
    this.wForword,
  });

  static const String tableName = "remark";

  // Columns
  static const String columnId = "id";
  static const String columnName = "name";
  static const String columnState = "state";
  static const String columnDistrict = "district";
  static const String columnBlock = "block";
  static const String columnPanchayet = "panchayet";
  static const String columnChallenges = "challenges";
  static const String columnWforword = "w_forword";

  // Table create query
  static const String createTable =
      "CREATE TABLE $tableName ("
      "$columnId INTEGER PRIMARY KEY AUTOINCREMENT, "
      "$columnName TEXT, "
      "$columnState TEXT, "
      "$columnDistrict TEXT, "
      "$columnBlock TEXT, "
      "$columnPanchayet TEXT, "
      "$columnChallenges TEXT, "
      "$columnWforword TEXT"
      ")";

  // Convert from Map
  factory AddRmk.fromMap(Map<String, dynamic> json) {
    return AddRmk(
      id: json[columnId],
      name: json[columnName],
      state: json[columnState],
      district: json[columnDistrict],
      block: json[columnBlock],
      panchayet: json[columnPanchayet],
      challenges: json[columnChallenges],
      wForword: json[columnWforword],
    );
  }

  // Convert to Map
  Map<String, dynamic> toMap() {
    return {
      columnId: id,
      columnName: name,
      columnState: state,
      columnDistrict: district,
      columnBlock: block,
      columnPanchayet: panchayet,
      columnChallenges: challenges,
      columnWforword: wForword,
    };
  }
}
