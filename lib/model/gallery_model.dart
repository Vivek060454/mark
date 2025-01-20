// To parse this JSON data, do
//
//     final galleryModel = galleryModelFromJson(jsonString);

import 'dart:convert';

GalleryModel galleryModelFromJson(String str) =>
    GalleryModel.fromJson(json.decode(str));

String galleryModelToJson(GalleryModel data) => json.encode(data.toJson());

class GalleryModel {
  String? status;
  String? message;
  Data? data;

  GalleryModel({
    this.status,
    this.message,
    this.data,
  });

  GalleryModel copyWith({
    String? status,
    String? message,
    Data? data,
  }) =>
      GalleryModel(
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory GalleryModel.fromJson(Map<String, dynamic> json) => GalleryModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data?.toJson(),
  };
}

class Data {
  int? currentPage;
  List<GalleryList>? data;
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
    List<GalleryList>? data,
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
    data: json["data"] == null ? [] : List<GalleryList>.from(json["data"]!.map((x) => GalleryList.fromJson(x))),
    firstPageUrl: json["first_page_url"],
    from: json["from"],
    lastPage: json["last_page"],
    lastPageUrl: json["last_page_url"],
    links: json["links"] == null ? [] : List<Link>.from(json["links"]!.map((x) => Link.fromJson(x))),
    nextPageUrl: json["next_page_url"],
    path: json["path"],
    perPage: json["per_page"],
    prevPageUrl: json["prev_page_url"],
    to: json["to"],
    total: json["total"],
  );

  Map<String, dynamic> toJson() => {
    "current_page": currentPage,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "first_page_url": firstPageUrl,
    "from": from,
    "last_page": lastPage,
    "last_page_url": lastPageUrl,
    "links": links == null ? [] : List<dynamic>.from(links!.map((x) => x.toJson())),
    "next_page_url": nextPageUrl,
    "path": path,
    "per_page": perPage,
    "prev_page_url": prevPageUrl,
    "to": to,
    "total": total,
  };
}

class GalleryList {
  String? postUserName;
  String? postUserProfileImage;
  int? id;
  int? userId;
  dynamic caption;
  List<String>? media;
  dynamic linkPreview;
  int? mediaType;
  int? likes;
  int? comments;
  int? shares;
  int? isActive;
  int? fromMit;
  dynamic deletedAt;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? mediaDecoded;
  int? isLikesByAuthUser;
  int? isCommentByAuthUser;
  List<Comment>? comment;
  List<Like>? like;

  GalleryList({
    this.postUserName,
    this.postUserProfileImage,
    this.id,
    this.userId,
    this.caption,
    this.media,
    this.linkPreview,
    this.mediaType,
    this.likes,
    this.comments,
    this.shares,
    this.isActive,
    this.fromMit,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.mediaDecoded,
    this.isLikesByAuthUser,
    this.isCommentByAuthUser,
    this.comment,
    this.like,
  });

  GalleryList copyWith({
    String? postUserName,
    String? postUserProfileImage,
    int? id,
    int? userId,
    dynamic caption,
    List<String>? media,
    dynamic linkPreview,
    int? mediaType,
    int? likes,
    int? comments,
    int? shares,
    int? isActive,
    int? fromMit,
    dynamic deletedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? mediaDecoded,
    int? isLikesByAuthUser,
    int? isCommentByAuthUser,
    List<Comment>? comment,
    List<Like>? like,
  }) =>
      GalleryList(
        postUserName: postUserName ?? this.postUserName,
        postUserProfileImage: postUserProfileImage ?? this.postUserProfileImage,
        id: id ?? this.id,
        userId: userId ?? this.userId,
        caption: caption ?? this.caption,
        media: media ?? this.media,
        linkPreview: linkPreview ?? this.linkPreview,
        mediaType: mediaType ?? this.mediaType,
        likes: likes ?? this.likes,
        comments: comments ?? this.comments,
        shares: shares ?? this.shares,
        isActive: isActive ?? this.isActive,
        fromMit: fromMit ?? this.fromMit,
        deletedAt: deletedAt ?? this.deletedAt,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        mediaDecoded: mediaDecoded ?? this.mediaDecoded,
        isLikesByAuthUser: isLikesByAuthUser ?? this.isLikesByAuthUser,
        isCommentByAuthUser: isCommentByAuthUser ?? this.isCommentByAuthUser,
        comment: comment ?? this.comment,
        like: like ?? this.like,
      );

  factory GalleryList.fromJson(Map<String, dynamic> json) => GalleryList(
    postUserName: json["post_user_name"],
    postUserProfileImage: json["post_user_profile_image"],
    id: json["id"],
    userId: json["user_id"],
    caption: json["caption"],
    media: json["media"] == null ? [] : List<String>.from(json["media"]!.map((x) => x)),
    linkPreview: json["link_preview"],
    mediaType: json["media_type"],
    likes: json["likes"],
    comments: json["comments"],
    shares: json["shares"],
    isActive: json["is_active"],
    fromMit: json["from_mit"],
    deletedAt: json["deleted_at"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    mediaDecoded: json["media_decoded"],
    isLikesByAuthUser: json["is_likes_by_auth_user"],
    isCommentByAuthUser: json["is_comment_by_auth_user"],
    comment: json["comment"] == null ? [] : List<Comment>.from(json["comment"]!.map((x) => Comment.fromJson(x))),
    like: json["like"] == null ? [] : List<Like>.from(json["like"]!.map((x) => Like.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "post_user_name": postUserName,
    "post_user_profile_image": postUserProfileImage,
    "id": id,
    "user_id": userId,
    "caption": caption,
    "media": media == null ? [] : List<dynamic>.from(media!.map((x) => x)),
    "link_preview": linkPreview,
    "media_type": mediaType,
    "likes": likes,
    "comments": comments,
    "shares": shares,
    "is_active": isActive,
    "from_mit": fromMit,
    "deleted_at": deletedAt,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "media_decoded": mediaDecoded,
    "is_likes_by_auth_user": isLikesByAuthUser,
    "is_comment_by_auth_user": isCommentByAuthUser,
    "comment": comment == null ? [] : List<dynamic>.from(comment!.map((x) => x.toJson())),
    "like": like == null ? [] : List<dynamic>.from(like!.map((x) => x.toJson())),
  };
}

class Comment {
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
  DateTime? createdAt;
  DateTime? updatedAt;
  String? profileImage;

  Comment({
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
    this.profileImage,
  });

  Comment copyWith({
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
    DateTime? createdAt,
    DateTime? updatedAt,
    String? profileImage,
  }) =>
      Comment(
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
        profileImage: profileImage ?? this.profileImage,
      );

  factory Comment.fromJson(Map<String, dynamic> json) => Comment(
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
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    profileImage: json["profile_image"],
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
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "profile_image": profileImage,
  };
}

class Like {
  int? id;
  int? postId;
  int? userId;
  dynamic deletedAt;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? name;
  int? roleId;
  String? profileImage;

  Like({
    this.id,
    this.postId,
    this.userId,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.name,
    this.roleId,
    this.profileImage,
  });

  Like copyWith({
    int? id,
    int? postId,
    int? userId,
    dynamic deletedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? name,
    int? roleId,
    String? profileImage,
  }) =>
      Like(
        id: id ?? this.id,
        postId: postId ?? this.postId,
        userId: userId ?? this.userId,
        deletedAt: deletedAt ?? this.deletedAt,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        name: name ?? this.name,
        roleId: roleId ?? this.roleId,
        profileImage: profileImage ?? this.profileImage,
      );

  factory Like.fromJson(Map<String, dynamic> json) => Like(
    id: json["id"],
    postId: json["post_id"],
    userId: json["user_id"],
    deletedAt: json["deleted_at"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    name: json["name"],
    roleId: json["role_id"],
    profileImage: json["profile_image"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "post_id": postId,
    "user_id": userId,
    "deleted_at": deletedAt,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "name": name,
    "role_id": roleId,
    "profile_image": profileImage,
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
