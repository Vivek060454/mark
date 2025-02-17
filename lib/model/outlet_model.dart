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
  String? ml6Que;
  String? ml6Ans;
  List<String>? ml6Img;
  List<String>? ml6Before;
  String? ml7Que;
  String? ml7Ans;
  List<String>? ml7Img;
  List<String>? ml7Before;
  String? ml8Que;
  String? ml8Ans;
  List<String>? ml8Img;
  List<String>? ml8Before;
  String? ml9Que;
  String? ml9Ans;
  List<String>? ml9Img;
  List<String>? ml9Before;
  String? ml10Que;
  String? ml10Ans;
  List<String>? ml10Img;
  List<String>? ml10Before;
  String? ml11Que;
  String? ml11Ans;
  List<String>? ml11Img;
  List<String>? ml11Before;
  String? ml12Que;
  String? ml12Ans;
  List<String>? ml12Img;
  List<String>? ml12Before;
  String? ml13Que;
  String? ml13Ans;
  List<String>? ml13Img;
  List<String>? ml13Before;
  String? ml14Que;
  String? ml14Ans;
  List<String>? ml14Img;
  List<String>? ml14Before;
  String? ml15Que;
  String? ml15Ans;
  List<String>? ml15Img;
  List<String>? ml15Before;
  String? ml16Que;
  String? ml16Ans;
  List<String>? ml16Img;
  List<String>? ml16Before;
  String? ml17Que;
  String? ml17Ans;
  List<String>? ml17Img;
  List<String>? ml17Before;
  String? ml18Que;
  String? ml18Ans;
  List<String>? ml18Img;
  List<String>? ml18Before;
  String? ml19Que;
  String? ml19Ans;
  List<String>? ml19Img;
  List<String>? ml19Before;
  String? ml20Que;
  String? ml20Ans;
  List<String>? ml20Img;
  List<String>? ml20Before;
  String? ml21Que;
  String? ml21Ans;
  List<String>? ml21Img;
  List<String>? ml21Before;
  String? ml22Que;
  String? ml22Ans;
  List<String>? ml22Img;
  List<String>? ml22Before;
  String? ml23Que;
  String? ml23Ans;
  List<String>? ml23Img;
  List<String>? ml23Before;
  String? ml24Que;
  String? ml24Ans;
  List<String>? ml24Img;
  List<String>? ml24Before;
  String? ml25Que;
  String? ml25Ans;
  List<String>? ml25Img;
  List<String>? ml25Before;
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
    this.ml6Que,
    this.ml6Ans,
    this.ml6Img,
    this.ml6Before,
    this.ml7Que,
    this.ml7Ans,
    this.ml7Img,
    this.ml7Before,
    this.ml8Que,
    this.ml8Ans,
    this.ml8Img,
    this.ml8Before,
    this.ml9Que,
    this.ml9Ans,
    this.ml9Img,
    this.ml9Before,
    this.ml10Que,
    this.ml10Ans,
    this.ml10Img,
    this.ml10Before,
    this.ml11Que,
    this.ml11Ans,
    this.ml11Img,
    this.ml11Before,
    this.ml12Que,
    this.ml12Ans,
    this.ml12Img,
    this.ml12Before,
    this.ml13Que,
    this.ml13Ans,
    this.ml13Img,
    this.ml13Before,
    this.ml14Que,
    this.ml14Ans,
    this.ml14Img,
    this.ml14Before,
    this.ml15Que,
    this.ml15Ans,
    this.ml15Img,
    this.ml15Before,
    this.ml16Que,
    this.ml16Ans,
    this.ml16Img,
    this.ml16Before,
    this.ml17Que,
    this.ml17Ans,
    this.ml17Img,
    this.ml17Before,
    this.ml18Que,
    this.ml18Ans,
    this.ml18Img,
    this.ml18Before,
    this.ml19Que,
    this.ml19Ans,
    this.ml19Img,
    this.ml19Before,
    this.ml20Que,
    this.ml20Ans,
    this.ml20Img,
    this.ml20Before,
    this.ml21Que,
    this.ml21Ans,
    this.ml21Img,
    this.ml21Before,
    this.ml22Que,
    this.ml22Ans,
    this.ml22Img,
    this.ml22Before,
    this.ml23Que,
    this.ml23Ans,
    this.ml23Img,
    this.ml23Before,
    this.ml24Que,
    this.ml24Ans,
    this.ml24Img,
    this.ml24Before,
    this.ml25Que,
    this.ml25Ans,
    this.ml25Img,
    this.ml25Before,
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
      'ml6Que': ml6Que,
      'ml6Ans': ml6Ans,
      'ml6Img': jsonEncode(ml6Img),
      'ml6Before': jsonEncode(ml6Before),
      'ml7Que': ml7Que,
      'ml7Ans': ml7Ans,
      'ml7Img': jsonEncode(ml7Img),
      'ml7Before': jsonEncode(ml7Before),
      'ml8Que': ml8Que,
      'ml8Ans': ml8Ans,
      'ml8Img': jsonEncode(ml8Img),
      'ml8Before': jsonEncode(ml8Before),
      'ml9Que': ml9Que,
      'ml9Ans': ml9Ans,
      'ml9Img': jsonEncode(ml9Img),
      'ml9Before': jsonEncode(ml9Before),
      'ml10Que': ml10Que,
      'ml10Ans': ml10Ans,
      'ml10Img': jsonEncode(ml10Img),
      'ml10Before': jsonEncode(ml10Before),
      'ml11Que': ml11Que,
      'ml11Ans': ml11Ans,
      'ml11Img': jsonEncode(ml11Img),
      'ml11Before': jsonEncode(ml11Before),
      'ml12Que': ml12Que,
      'ml12Ans': ml12Ans,
      'ml12Img': jsonEncode(ml12Img),
      'ml12Before': jsonEncode(ml12Before),
      'ml13Que': ml13Que,
      'ml13Ans': ml13Ans,
      'ml13Img': jsonEncode(ml13Img),
      'ml13Before': jsonEncode(ml13Before),
      'ml14Que': ml14Que,
      'ml14Ans': ml14Ans,
      'ml14Img': jsonEncode(ml14Img),
      'ml14Before': jsonEncode(ml14Before),
      'ml15Que': ml15Que,
      'ml15Ans': ml15Ans,
      'ml15Img': jsonEncode(ml15Img),
      'ml15Before': jsonEncode(ml15Before),
      'ml16Que': ml16Que,
      'ml16Ans': ml16Ans,
      'ml16Img': jsonEncode(ml16Img),
      'ml16Before': jsonEncode(ml16Before),
      'ml17Que': ml17Que,
      'ml17Ans': ml17Ans,
      'ml17Img': jsonEncode(ml17Img),
      'ml17Before': jsonEncode(ml17Before),
      'ml18Que': ml18Que,
      'ml18Ans': ml18Ans,
      'ml18Img': jsonEncode(ml18Img),
      'ml18Before': jsonEncode(ml18Before),
      'ml19Que': ml19Que,
      'ml19Ans': ml19Ans,
      'ml19Img': jsonEncode(ml19Img),
      'ml19Before': jsonEncode(ml19Before),
      'ml20Que': ml20Que,
      'ml20Ans': ml20Ans,
      'ml20Img': jsonEncode(ml20Img),
      'ml20Before': jsonEncode(ml20Before),
      'ml21Que': ml21Que,
      'ml21Ans': ml21Ans,
      'ml21Img': jsonEncode(ml21Img),
      'ml21Before': jsonEncode(ml21Before),
      'ml22Que': ml22Que,
      'ml22Ans': ml22Ans,
      'ml22Img': jsonEncode(ml22Img),
      'ml22Before': jsonEncode(ml22Before),
      'ml23Que': ml23Que,
      'ml23Ans': ml23Ans,
      'ml23Img': jsonEncode(ml23Img),
      'ml23Before': jsonEncode(ml23Before),
      'ml24Que': ml24Que,
      'ml24Ans': ml24Ans,
      'ml24Img': jsonEncode(ml24Img),
      'ml24Before': jsonEncode(ml24Before),
      'ml25Que': ml25Que,
      'ml25Ans': ml25Ans,
      'ml25Img': jsonEncode(ml25Img),
      'ml25Before': jsonEncode(ml25Before),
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
      ml6Que: map['ml6Que'],
      ml6Ans: map['ml6Ans'],
      ml6Img: map['ml6Img'] != 'null' ? List<String>.from(jsonDecode(map['ml6Img'])) : [],
      ml6Before: map['ml6Before'] != 'null' ? List<String>.from(jsonDecode(map['ml6Before'])) : [],
      ml7Que: map['ml7Que'],
      ml7Ans: map['ml7Ans'],
      ml7Img: map['ml7Img'] != 'null' ? List<String>.from(jsonDecode(map['ml7Img'])) : [],
      ml7Before: map['ml7Before'] != 'null' ? List<String>.from(jsonDecode(map['ml7Before'])) : [],
      ml8Que: map['ml8Que'],
      ml8Ans: map['ml8Ans'],
      ml8Img: map['ml8Img'] != 'null' ? List<String>.from(jsonDecode(map['ml8Img'])) : [],
      ml8Before: map['ml8Before'] != 'null' ? List<String>.from(jsonDecode(map['ml8Before'])) : [],
      ml9Que: map['ml9Que'],
      ml9Ans: map['ml9Ans'],
      ml9Img: map['ml9Img'] != 'null' ? List<String>.from(jsonDecode(map['ml9Img'])) : [],
      ml9Before: map['ml9Before'] != 'null' ? List<String>.from(jsonDecode(map['ml9Before'])) : [],
      ml10Que: map['ml10Que'],
      ml10Ans: map['ml10Ans'],
      ml10Img: map['ml10Img'] != 'null' ? List<String>.from(jsonDecode(map['ml10Img'])) : [],
      ml10Before: map['ml10Before'] != 'null' ? List<String>.from(jsonDecode(map['ml10Before'])) : [],
      ml11Que: map['ml11Que'],
      ml11Ans: map['ml11Ans'],
      ml11Img: map['ml11Img'] != 'null' ? List<String>.from(jsonDecode(map['ml11Img'])) : [],
      ml11Before: map['ml11Before'] != 'null' ? List<String>.from(jsonDecode(map['ml11Before'])) : [],
      ml12Que: map['ml12Que'],
      ml12Ans: map['ml12Ans'],
      ml12Img: map['ml12Img'] != 'null' ? List<String>.from(jsonDecode(map['ml12Img'])) : [],
      ml12Before: map['ml12Before'] != 'null' ? List<String>.from(jsonDecode(map['ml12Before'])) : [],
      ml13Que: map['ml13Que'],
      ml13Ans: map['ml13Ans'],
      ml13Img: map['ml13Img'] != 'null' ? List<String>.from(jsonDecode(map['ml13Img'])) : [],
      ml13Before: map['ml13Before'] != 'null' ? List<String>.from(jsonDecode(map['ml13Before'])) : [],
      ml14Que: map['ml14Que'],
      ml14Ans: map['ml14Ans'],
      ml14Img: map['ml14Img'] != 'null' ? List<String>.from(jsonDecode(map['ml14Img'])) : [],
      ml14Before: map['ml14Before'] != 'null' ? List<String>.from(jsonDecode(map['ml14Before'])) : [],
      ml15Que: map['ml15Que'],
      ml15Ans: map['ml15Ans'],
      ml15Img: map['ml15Img'] != 'null' ? List<String>.from(jsonDecode(map['ml15Img'])) : [],
      ml15Before: map['ml15Before'] != 'null' ? List<String>.from(jsonDecode(map['ml15Before'])) : [],
      ml16Que: map['ml16Que'],
      ml16Ans: map['ml16Ans'],
      ml16Img: map['ml16Img'] != 'null' ? List<String>.from(jsonDecode(map['ml16Img'])) : [],
      ml16Before: map['ml16Before'] != 'null' ? List<String>.from(jsonDecode(map['ml16Before'])) : [],
      ml17Que: map['ml17Que'],
      ml17Ans: map['ml17Ans'],
      ml17Img: map['ml17Img'] != 'null' ? List<String>.from(jsonDecode(map['ml17Img'])) : [],
      ml17Before: map['ml17Before'] != 'null' ? List<String>.from(jsonDecode(map['ml17Before'])) : [],
      ml18Que: map['ml18Que'],
      ml18Ans: map['ml18Ans'],
      ml18Img: map['ml18Img'] != 'null' ? List<String>.from(jsonDecode(map['ml18Img'])) : [],
      ml18Before: map['ml18Before'] != 'null' ? List<String>.from(jsonDecode(map['ml18Before'])) : [],
      ml19Que: map['ml19Que'],
      ml19Ans: map['ml19Ans'],
      ml19Img: map['ml19Img'] != 'null' ? List<String>.from(jsonDecode(map['ml19Img'])) : [],
      ml19Before: map['ml19Before'] != 'null' ? List<String>.from(jsonDecode(map['ml19Before'])) : [],
      ml20Que: map['ml20Que'],
      ml20Ans: map['ml20Ans'],
      ml20Img: map['ml20Img'] != 'null' ? List<String>.from(jsonDecode(map['ml20Img'])) : [],
      ml20Before: map['ml20Before'] != 'null' ? List<String>.from(jsonDecode(map['ml20Before'])) : [],
      ml21Que: map['ml21Que'],
      ml21Ans: map['ml21Ans'],
      ml21Img: map['ml21Img'] != 'null' ? List<String>.from(jsonDecode(map['ml21Img'])) : [],
      ml21Before: map['ml21Before'] != 'null' ? List<String>.from(jsonDecode(map['ml21Before'])) : [],
      ml22Que: map['ml22Que'],
      ml22Ans: map['ml22Ans'],
      ml22Img: map['ml22Img'] != 'null' ? List<String>.from(jsonDecode(map['ml22Img'])) : [],
      ml22Before: map['ml22Before'] != 'null' ? List<String>.from(jsonDecode(map['ml22Before'])) : [],
      ml23Que: map['ml23Que'],
      ml23Ans: map['ml23Ans'],
      ml23Img: map['ml23Img'] != 'null' ? List<String>.from(jsonDecode(map['ml23Img'])) : [],
      ml23Before: map['ml23Before'] != 'null' ? List<String>.from(jsonDecode(map['ml23Before'])) : [],
      ml24Que: map['ml24Que'],
      ml24Ans: map['ml24Ans'],
      ml24Img: map['ml24Img'] != 'null' ? List<String>.from(jsonDecode(map['ml24Img'])) : [],
      ml24Before: map['ml24Before'] != 'null' ? List<String>.from(jsonDecode(map['ml24Before'])) : [],
      ml25Que: map['ml25Que'],
      ml25Ans: map['ml25Ans'],
      ml25Img: map['ml25Img'] != 'null' ? List<String>.from(jsonDecode(map['ml25Img'])) : [],
      ml25Before: map['ml25Before'] != 'null' ? List<String>.from(jsonDecode(map['ml25Before'])) : [],
      userId: map['userId'],
      isSynced: map['isSynced'] == 1,
    );
  }
}
