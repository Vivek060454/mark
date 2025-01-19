import 'dart:convert';

CommentListModel commentListModelFromJson(String str) =>
    CommentListModel.fromJson(json.decode(str));

String commentListModelToJson(CommentListModel data) =>
    json.encode(data.toJson());

class CommentListModel {
  String? status;
  Data? data;

  CommentListModel({
    this.status,
    this.data,
  });

  CommentListModel copyWith({
    String? status,
    Data? data,
  }) =>
      CommentListModel(
        status: status ?? this.status,
        data: data ?? this.data,
      );

  factory CommentListModel.fromJson(Map<String, dynamic> json) =>
      CommentListModel(
        status: json["status"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data?.toJson(),
      };
}

class Data {
  int? currentPage;
  List<CommentListData>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Link>? links;
  dynamic nextPageUrl;
  String? path;
  int? perPage;
  dynamic prevPageUrl;
  int? to;
  int? total;

  Data({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  Data copyWith({
    int? currentPage,
    List<CommentListData>? data,
    String? firstPageUrl,
    int? from,
    int? lastPage,
    String? lastPageUrl,
    List<Link>? links,
    dynamic nextPageUrl,
    String? path,
    int? perPage,
    dynamic prevPageUrl,
    int? to,
    int? total,
  }) =>
      Data(
        currentPage: currentPage ?? this.currentPage,
        data: data ?? this.data,
        firstPageUrl: firstPageUrl ?? this.firstPageUrl,
        from: from ?? this.from,
        lastPage: lastPage ?? this.lastPage,
        lastPageUrl: lastPageUrl ?? this.lastPageUrl,
        links: links ?? this.links,
        nextPageUrl: nextPageUrl ?? this.nextPageUrl,
        path: path ?? this.path,
        perPage: perPage ?? this.perPage,
        prevPageUrl: prevPageUrl ?? this.prevPageUrl,
        to: to ?? this.to,
        total: total ?? this.total,
      );

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        currentPage: json["current_page"],
        data: json["data"] == null
            ? []
            : List<CommentListData>.from(
                json["data"]!.map((x) => CommentListData.fromJson(x))),
        firstPageUrl: json["first_page_url"],
        from: json["from"],
        lastPage: json["last_page"],
        lastPageUrl: json["last_page_url"],
        links: json["links"] == null
            ? []
            : List<Link>.from(json["links"]!.map((x) => Link.fromJson(x))),
        nextPageUrl: json["next_page_url"],
        path: json["path"],
        perPage: json["per_page"],
        prevPageUrl: json["prev_page_url"],
        to: json["to"],
        total: json["total"],
      );

  Map<String, dynamic> toJson() => {
        "current_page": currentPage,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "first_page_url": firstPageUrl,
        "from": from,
        "last_page": lastPage,
        "last_page_url": lastPageUrl,
        "links": links == null
            ? []
            : List<dynamic>.from(links!.map((x) => x.toJson())),
        "next_page_url": nextPageUrl,
        "path": path,
        "per_page": perPage,
        "prev_page_url": prevPageUrl,
        "to": to,
        "total": total,
      };
}

class CommentListData {
  int? id;
  int? userId;
  String? text;
  dynamic parentId;
  int? postId;
  int? likes;
  int? isTccc;
  int? isActive;
  dynamic creplyId;
  dynamic creplyName;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  String? name;
  int? commentRoleId;
  String? profileImage;
  int? totalReplies;
  int? isLikesByAuthUser;
  int? isCommentByAuthUser;

  // Add reactive fields for translations
  String? translatedText;
  bool? isTranslated;

  CommentListData({
    this.id,
    this.userId,
    this.text,
    this.parentId,
    this.postId,
    this.likes,
    this.isTccc,
    this.isActive,
    this.creplyId,
    this.creplyName,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.name,
    this.commentRoleId,
    this.profileImage,
    this.totalReplies,
    this.isLikesByAuthUser,
    this.isCommentByAuthUser,
    this.translatedText,
    this.isTranslated,
  });

  CommentListData copyWith({
    int? id,
    int? userId,
    String? text,
    dynamic parentId,
    int? postId,
    int? likes,
    int? isTccc,
    int? isActive,
    dynamic creplyId,
    dynamic creplyName,
    dynamic deletedAt,
    String? createdAt,
    String? updatedAt,
    String? name,
    int? commentRoleId,
    String? profileImage,
    int? totalReplies,
    int? isLikesByAuthUser,
    int? isCommentByAuthUser,
    String? translatedText,
    bool? isTranslated,
  }) =>
      CommentListData(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        text: text ?? this.text,
        parentId: parentId ?? this.parentId,
        postId: postId ?? this.postId,
        likes: likes ?? this.likes,
        isTccc: isTccc ?? this.isTccc,
        isActive: isActive ?? this.isActive,
        creplyId: creplyId ?? this.creplyId,
        creplyName: creplyName ?? this.creplyName,
        deletedAt: deletedAt ?? this.deletedAt,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        name: name ?? this.name,
        commentRoleId: commentRoleId ?? this.commentRoleId,
        profileImage: profileImage ?? this.profileImage,
        totalReplies: totalReplies ?? this.totalReplies,
        isLikesByAuthUser: isLikesByAuthUser ?? this.isLikesByAuthUser,
        isCommentByAuthUser: isCommentByAuthUser ?? this.isCommentByAuthUser,
        translatedText: translatedText ?? this.translatedText,
        isTranslated: isTranslated ?? this.isTranslated,
      );

  factory CommentListData.fromJson(Map<String, dynamic> json) =>
      CommentListData(
        id: json["id"],
        userId: json["user_id"],
        text: json["text"],
        parentId: json["parent_id"],
        postId: json["post_id"],
        likes: json["likes"],
        isTccc: json["is_tccc"],
        isActive: json["is_active"],
        creplyId: json["creply_id"],
        creplyName: json["creply_name"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        name: json["name"],
        commentRoleId: json["comment_role_id"],
        profileImage: json["profile_image"],
        totalReplies: json["total_replies"],
        isLikesByAuthUser: json["is_likes_by_auth_user"],
        isCommentByAuthUser: json["is_comment_by_auth_user"],
        translatedText: json["translated_text"], // Optional field in JSON
        isTranslated: json["is_translated"], // Optional field in JSON
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "text": text,
        "parent_id": parentId,
        "post_id": postId,
        "likes": likes,
        "is_tccc": isTccc,
        "is_active": isActive,
        "creply_id": creplyId,
        "creply_name": creplyName,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "name": name,
        "comment_role_id": commentRoleId,
        "profile_image": profileImage,
        "total_replies": totalReplies,
        "is_likes_by_auth_user": isLikesByAuthUser,
        "is_comment_by_auth_user": isCommentByAuthUser,
        "translated_text": translatedText,
        "is_translated": isTranslated,
      };
}

class Link {
  String? url;
  String? label;
  bool? active;

  Link({
    this.url,
    this.label,
    this.active,
  });

  Link copyWith({
    String? url,
    String? label,
    bool? active,
  }) =>
      Link(
        url: url ?? this.url,
        label: label ?? this.label,
        active: active ?? this.active,
      );

  factory Link.fromJson(Map<String, dynamic> json) => Link(
        url: json["url"],
        label: json["label"],
        active: json["active"],
      );

  Map<String, dynamic> toJson() => {
        "url": url,
        "label": label,
        "active": active,
      };
}
