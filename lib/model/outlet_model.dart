class Outlet {
  int? id;
  String outletName;
  String channelName;
  String channelId;
  String ml1Que;
  String ml1Ans;
  String ml1Img;
  String ml2Que;
  String ml2Ans;
  String ml2Img;
  String ml3Que;
  String ml3Ans;
  String isApproved1;
  String isApproved2;
  String isApproved3;
  String ml3Img;
  String userId;
  String createdAt;
  bool isSynced;

  Outlet({
    this.id,
    required this.outletName,
    required this.channelName,
    required this.channelId,
    required this.ml1Que,
    required this.ml1Ans,
    required this.ml1Img,
    required this.ml2Que,
    required this.ml2Ans,
    required this.ml2Img,
    required this.ml3Que,
    required this.ml3Ans,
    required this.ml3Img,
    required this.isApproved1,
    required this.isApproved2,
    required this.isApproved3,
    required this.userId,
    required this.createdAt,
    required this.isSynced,
  });

  // Convert to Map for SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'outletName': outletName,
      'channelName': channelName,
      'channelId': channelId,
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
      'userId': userId,
      'createdAt': createdAt,
      'isSynced': isSynced ? 1 : 0,
    };
  }

  // Convert from Map to Object
  factory Outlet.fromMap(Map<String, dynamic> map) {
    return Outlet(
      id: map['id'],
      outletName: map['outletName'],
      channelName: map['channelName'],
      channelId: map['channelId'],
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
      userId: map['userId'],
      createdAt: map['createdAt'],
      isSynced: map['isSynced'] == 1,
    );
  }
}
