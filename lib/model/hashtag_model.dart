import 'dart:convert';

// Function to parse JSON
HashtagModel hashtagModelFromJson(String str) => HashtagModel.fromJson(json.decode(str));

// Function to convert the model back to JSON
String hashtagModelToJson(HashtagModel data) => json.encode(data.toJson());

class HashtagModel {
  String? status;
  List<HashtagList>? data; // Data list
  List<HashtagList>? days; // Days list

  HashtagModel({
    this.status,
    this.data,
    this.days,
  });

  HashtagModel copyWith({
    String? status,
    List<HashtagList>? data,
    List<HashtagList>? days,
  }) =>
      HashtagModel(
        status: status ?? this.status,
        data: data ?? this.data,
        days: days ?? this.days,
      );

  factory HashtagModel.fromJson(Map<String, dynamic> json) => HashtagModel(
    status: json["status"],
    // Parse both lists of HashtagList objects
    data: json["data"] == null ? [] : List<HashtagList>.from(json["data"]!.map((x) => HashtagList.fromJson(x))),
    days: json["days"] == null ? [] : List<HashtagList>.from(json["days"]!.map((x) => HashtagList.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "days": days == null ? [] : List<dynamic>.from(days!.map((x) => x.toJson())),
  };
}

class HashtagList {
  int? id;
  String? title;
  String? countryName;
  String? phoneCode;
  int? createdBy;
  String? ouName;
  String? ouImage;
  String? name; // New field added to distinguish different data items

  HashtagList({
    this.id,
    this.title,
    this.countryName,
    this.phoneCode,
    this.createdBy,
    this.ouName,
    this.ouImage,
    this.name, // Optional 'name' field added
  });

  HashtagList copyWith({
    int? id,
    String? title,
    String? countryName,
    String? phoneCode,
    int? createdBy,
    String? ouName,
    String? ouImage,
    String? name,
  }) =>
      HashtagList(
        id: id ?? this.id,
        title: title ?? this.title,
        countryName: countryName ?? this.countryName,
        phoneCode: phoneCode ?? this.phoneCode,
        createdBy: createdBy ?? this.createdBy,
        ouName: ouName ?? this.ouName,
        ouImage: ouImage ?? this.ouImage,
        name: name ?? this.name, // Set the name if provided
      );

  factory HashtagList.fromJson(Map<String, dynamic> json) => HashtagList(
    id: json["id"],
    title: json["title"],
    countryName: json["country_name"],
    phoneCode: json["phone_code"],
    createdBy: json["created_by"],
    ouName: json["ou_name"],
    ouImage: json["ou_image"],
    name: json["name"], // Parsing the 'name' field
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "country_name": countryName,
    "phone_code": phoneCode,
    "created_by": createdBy,
    "ou_name": ouName,
    "ou_image": ouImage,
    "name": name, // Convert 'name' to JSON
  };
}
