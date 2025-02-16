import 'dart:convert';

class Outlet {
  int? id;
  String outletName;
  String channelName;
  String channelId;
  String createdAt;
  String? orderId;
  String? ml1Que;
  String? ml1Ans;
  List<String>? ml1Img;
  List<String>? ml1Before;
  String? ml2Que;
  String? ml2Ans;
  List<String>? ml2Img;
  List<String>? ml2Before;
  String? ml3Que;
  String? ml3Ans;
  List<String>? ml3Img;
  List<String>? ml3Before;
  String? ml4Que;
  String? ml4Ans;
  List<String>? ml4Img;
  List<String>? ml4Before;
  String? ml5Que;
  String? ml5Ans;
  List<String>? ml5Img;
  List<String>? ml5Before;
  String? isApproved1;
  String? isApproved2;
  String? isApproved3;
  String? isApproved4;
  String? isApproved5;
  String userId;
  bool isSynced;

  Outlet({
    this.id,
    required this.outletName,
    required this.channelName,
    required this.channelId,
    required this.createdAt,
    this.orderId,
    this.ml1Que,
    this.ml1Ans,
    this.ml1Img,
    this.ml1Before,
    this.ml2Que,
    this.ml2Ans,
    this.ml2Img,
    this.ml2Before,
    this.ml3Que,
    this.ml3Ans,
    this.ml3Img,
    this.ml3Before,
    this.ml4Que,
    this.ml4Ans,
    this.ml4Img,
    this.ml4Before,
    this.ml5Que,
    this.ml5Ans,
    this.ml5Img,
    this.ml5Before,
    this.isApproved1,
    this.isApproved2,
    this.isApproved3,
    this.isApproved4,
    this.isApproved5,
    required this.userId,
    required this.isSynced,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'outletName': outletName,
      'channelName': channelName,
      'channelId': channelId,
      'createdAt': createdAt,
      'orderId': orderId,
      'ml1Que': ml1Que,
      'ml1Ans': ml1Ans,
      'ml1Img': jsonEncode(ml1Img),
      'ml1Before': jsonEncode(ml1Before),
      'ml2Que': ml2Que,
      'ml2Ans': ml2Ans,
      'ml2Img': jsonEncode(ml2Img),
      'ml2Before': jsonEncode(ml2Before),
      'ml3Que': ml3Que,
      'ml3Ans': ml3Ans,
      'ml3Img': jsonEncode(ml3Img),
      'ml3Before': jsonEncode(ml3Before),
      'ml4Que': ml4Que,
      'ml4Ans': ml4Ans,
      'ml4Img': jsonEncode(ml4Img),
      'ml4Before': jsonEncode(ml4Before),
      'ml5Que': ml5Que,
      'ml5Ans': ml5Ans,
      'ml5Img': jsonEncode(ml5Img),
      'ml5Before': jsonEncode(ml5Before),
      'isApproved1': isApproved1,
      'isApproved2': isApproved2,
      'isApproved3': isApproved3,
      'isApproved4': isApproved4,
      'isApproved5': isApproved5,
      'userId': userId,
      'isSynced': isSynced ? 1 : 0,
    };
  }

  factory Outlet.fromMap(Map<String, dynamic> map) {
    return Outlet(
      id: map['id'],
      outletName: map['outletName'],
      channelName: map['channelName'],
      channelId: map['channelId'],
      createdAt: map['createdAt'],
      orderId: map['orderId'],
      ml1Que: map['ml1Que'],
      ml1Ans: map['ml1Ans'],
      ml1Img: map['ml1Img'] != 'null' ? List<String>.from(jsonDecode(map['ml1Img'])) : [],
      ml1Before: map['ml1Before'] != 'null' ? List<String>.from(jsonDecode(map['ml1Before'])) : [],
      ml2Que: map['ml2Que'],
      ml2Ans: map['ml2Ans'],
      ml2Img: map['ml2Img'] != 'null' ? List<String>.from(jsonDecode(map['ml2Img'])) : [],
      ml2Before: map['ml2Before'] != 'null' ? List<String>.from(jsonDecode(map['ml2Before'])) : [],
      ml3Que: map['ml3Que'],
      ml3Ans: map['ml3Ans'],
      ml3Img: map['ml3Img'] != 'null' ? List<String>.from(jsonDecode(map['ml3Img'])) : [],
      ml3Before: map['ml3Before'] != 'null' ? List<String>.from(jsonDecode(map['ml3Before'])) : [],
      ml4Que: map['ml4Que'],
      ml4Ans: map['ml4Ans'],
      ml4Img: map['ml4Img'] != 'null' ? List<String>.from(jsonDecode(map['ml4Img'])) : [],
      ml4Before: map['ml4Before'] != 'null' ? List<String>.from(jsonDecode(map['ml4Before'])) : [],
      ml5Que: map['ml5Que'],
      ml5Ans: map['ml5Ans'],
      ml5Img: map['ml5Img'] != 'null' ? List<String>.from(jsonDecode(map['ml5Img'])) : [],
      ml5Before: map['ml5Before'] != 'null' ? List<String>.from(jsonDecode(map['ml5Before'])) : [],
      isApproved1: map['isApproved1'],
      isApproved2: map['isApproved2'],
      isApproved3: map['isApproved3'],
      isApproved4: map['isApproved4'],
      isApproved5: map['isApproved5'],
      userId: map['userId'],
      isSynced: map['isSynced'] == 1,
    );
  }
}
