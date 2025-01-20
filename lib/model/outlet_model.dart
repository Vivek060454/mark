class Outlet {
  int? id;
  String outletName;
  String channelName;
  String channelId;
  String createdAt;
  String? ml1Que;
  String? ml1Ans;
  String? ml1Img;
  String? ml2Que;
  String? ml2Ans;
  String? ml2Img;
  String? ml3Que;
  String? ml3Ans;
  String? ml3Img;
  String? isApproved1;
  String? isApproved2;
  String? isApproved3;
  String? ml4Que;
  String? ml4Ans;
  String? ml4Img;
  String? ml5Que;
  String? ml5Ans;
  String? ml5Img;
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
    this.ml1Que,
    this.ml1Ans,
    this.ml1Img,
    this.ml2Que,
    this.ml2Ans,
    this.ml2Img,
    this.ml3Que,
    this.ml3Ans,
    this.ml3Img,
    this.isApproved1,
    this.isApproved2,
    this.isApproved3,
    this.ml4Que,
    this.ml4Ans,
    this.ml4Img,
    this.ml5Que,
    this.ml5Ans,
    this.ml5Img,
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
      'ml1Que': ml1Que,
      'ml1Ans': ml1Ans,
      'ml1Img': ml1Img,
      'ml2Que': ml2Que,
      'ml2Ans': ml2Ans,
      'ml2Img': ml2Img,
      'ml3Que': ml3Que,
      'ml3Ans': ml3Ans,
      'ml3Img': ml3Img,
      'isApproved1': isApproved1,
      'isApproved2': isApproved2,
      'isApproved3': isApproved3,
      'ml4Que': ml4Que,
      'ml4Ans': ml4Ans,
      'ml4Img': ml4Img,
      'ml5Que': ml5Que,
      'ml5Ans': ml5Ans,
      'ml5Img': ml5Img,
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
      ml1Que: map['ml1Que'],
      ml1Ans: map['ml1Ans'],
      ml1Img: map['ml1Img'],
      ml2Que: map['ml2Que'],
      ml2Ans: map['ml2Ans'],
      ml2Img: map['ml2Img'],
      ml3Que: map['ml3Que'],
      ml3Ans: map['ml3Ans'],
      ml3Img: map['ml3Img'],
      isApproved1: map['isApproved1'],
      isApproved2: map['isApproved2'],
      isApproved3: map['isApproved3'],
      ml4Que: map['ml4Que'],
      ml4Ans: map['ml4Ans'],
      ml4Img: map['ml4Img'],
      ml5Que: map['ml5Que'],
      ml5Ans: map['ml5Ans'],
      ml5Img: map['ml5Img'],
      isApproved4: map['isApproved4'],
      isApproved5: map['isApproved5'],
      userId: map['userId'],
      isSynced: map['isSynced'] == 1,
    );
  }
}
