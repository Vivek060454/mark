// To parse this JSON data, do
//
//     final postModel = postModelFromJson(jsonString);

import 'dart:convert';

PostModel postModelFromJson(String str) => PostModel.fromJson(json.decode(str));

String postModelToJson(PostModel data) => json.encode(data.toJson());

class PostModel {
  String? status;
  String? message;
  PostData? postData;

  PostModel({
    this.status,
    this.message,
    this.postData,
  });

  PostModel copyWith({
    String? status,
    String? message,
    PostData? data,
  }) =>
      PostModel(
        status: status ?? this.status,
        message: message ?? this.message,
        postData: data ?? this.postData,
      );

  factory PostModel.fromJson(Map<String, dynamic> json) => PostModel(
        status: json["status"],
        message: json["message"],
        postData: json["data"] == null ? null : PostData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": postData?.toJson(),
      };
}

class PostData {
  int? currentPage;
  List<PostListData>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Link>? links;
  String? nextPageUrl;
  String? path;
  int? perPage;
  dynamic prevPageUrl;
  int? to;
  int? total;

  PostData({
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

  PostData copyWith({
    int? currentPage,
    List<PostListData>? data,
    String? firstPageUrl,
    int? from,
    int? lastPage,
    String? lastPageUrl,
    List<Link>? links,
    String? nextPageUrl,
    String? path,
    int? perPage,
    dynamic prevPageUrl,
    int? to,
    int? total,
  }) =>
      PostData(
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

  factory PostData.fromJson(Map<String, dynamic> json) => PostData(
        currentPage: json["current_page"],
        data: json["data"] == null
            ? []
            : List<PostListData>.from(
                json["data"]!.map((x) => PostListData.fromJson(x))),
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

class PostListData {
  String? postUserName;
  String? postUserProfileImage;
  int? id;
  int? userId;
  String? caption;
  List<String?>? media;
  dynamic linkPreview;
  int? mediaType;
  int? likes;
  int? comments;
  int? shares;
  int? isActive;
  int? fromMit;
  int? isTccc;
  String? postUrl;
  dynamic deletedAt;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? mediaDecoded;
  int? isUserPost;
  int? isLikesByAuthUser;
  int? isCommentByAuthUser;
  List<PostComment>? comment;
  List<dynamic>? like;

  PostListData({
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
    this.isTccc,
    this.postUrl,
    this.isUserPost,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.mediaDecoded,
    this.isLikesByAuthUser,
    this.isCommentByAuthUser,
    this.comment,
    this.like,
  });

  PostListData copyWith({
    String? postUserName,
    String? postUserProfileImage,
    int? id,
    int? userId,
    String? caption,
    List<String?>? media,
    dynamic linkPreview,
    int? mediaType,
    int? likes,
    int? comments,
    int? shares,
    int? isActive,
    int? fromMit,
    int? isTccc,
    int? isUserPost,
    String? postUrl,
    dynamic deletedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? mediaDecoded,
    int? isLikesByAuthUser,
    int? isCommentByAuthUser,
    List<PostComment>? comment,
    List<dynamic>? like,
  }) =>
      PostListData(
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
        isTccc: isTccc ?? this.isTccc,
        postUrl: postUrl ?? this.postUrl,
        isUserPost: isUserPost ?? this.isUserPost,
        deletedAt: deletedAt ?? this.deletedAt,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        mediaDecoded: mediaDecoded ?? this.mediaDecoded,
        isLikesByAuthUser: isLikesByAuthUser ?? this.isLikesByAuthUser,
        isCommentByAuthUser: isCommentByAuthUser ?? this.isCommentByAuthUser,
        comment: comment ?? this.comment,
        like: like ?? this.like,
      );

  factory PostListData.fromJson(Map<String, dynamic> json) => PostListData(
        postUserName: json["post_user_name"],
        postUserProfileImage: json["post_user_profile_image"],
        id: json["id"],
        userId: json["user_id"],
        caption: json["caption"],
        media: json["media"] == null
            ? []
            : List<String?>.from(json["media"]!.map((x) => x)),
        linkPreview: json["link_preview"],
        mediaType: json["media_type"],
        likes: json["likes"],
        comments: json["comments"],
        shares: json["shares"],
        isActive: json["is_active"],
        postUrl: json["post_url"],
        fromMit: json["from_mit"],
        isTccc: json["is_tccc"],
        isUserPost: json["is_user_post"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        mediaDecoded: json["media_decoded"],
        isLikesByAuthUser: json["is_likes_by_auth_user"],
        isCommentByAuthUser: json["is_comment_by_auth_user"],
        comment: json["comment"] == null
            ? []
            : List<PostComment>.from(
                json["comment"]!.map((x) => PostComment.fromJson(x))),
        like: json["like"] == null
            ? []
            : List<dynamic>.from(json["like"]!.map((x) => x)),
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
        "post_url": postUrl,
        "shares": shares,
        "is_active": isActive,
        "from_mit": fromMit,
        "is_tccc": isTccc,
        "is_user_post": isUserPost,
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "media_decoded": mediaDecoded,
        "is_likes_by_auth_user": isLikesByAuthUser,
        "is_comment_by_auth_user": isCommentByAuthUser,
        "comment": comment == null
            ? []
            : List<dynamic>.from(comment!.map((x) => x.toJson())),
        "like": like == null ? [] : List<dynamic>.from(like!.map((x) => x)),
      };
}

class PostComment {
  int? id;
  int? userId;
  String? text;
  String? name;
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

  PostComment({
    this.id,
    this.userId,
    this.text,
    this.parentId,
    this.name,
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

  PostComment copyWith({
    int? id,
    int? userId,
    String? text,
    String? name,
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
      PostComment(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        text: text ?? this.text,
        parentId: parentId ?? this.parentId,
        postId: postId ?? this.postId,
        name: name ?? this.name,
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

  factory PostComment.fromJson(Map<String, dynamic> json) => PostComment(
        id: json["id"],
        userId: json["user_id"],
        text: json["text"],
        parentId: json["parent_id"],
        postId: json["post_id"],
        likes: json["likes"],
        isTccc: json["is_tccc"],
        name: json["name"],
        isActive: json["is_active"],
        creplyId: json["creply_id"],
        creplyName: json["creply_name"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        profileImage: json["profile_image"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "text": text,
        "parent_id": parentId,
        "post_id": postId,
        "likes": likes,
    "name": name,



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
