// To parse this JSON data, do
//
//     final postDetailModel = postDetailModelFromJson(jsonString);

import 'dart:convert';

PostDetailModel postDetailModelFromJson(String str) => PostDetailModel.fromJson(json.decode(str));

String postDetailModelToJson(PostDetailModel data) => json.encode(data.toJson());

class PostDetailModel {
  String? status;
  Data? data;

  PostDetailModel({
    this.status,
    this.data,
  });

  PostDetailModel copyWith({
    String? status,
    Data? data,
  }) =>
      PostDetailModel(
        status: status ?? this.status,
        data: data ?? this.data,
      );

  factory PostDetailModel.fromJson(Map<String, dynamic> json) => PostDetailModel(
    status: json["status"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data?.toJson(),
  };
}

class Data {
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
  int? isTccc;
  int? orderId;
  dynamic hashtagId;
  dynamic deletedAt;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? mediaDecoded;
  int? isUserPost;
  int? isLikesByAuthUser;
  int? isCommentByAuthUser;
  String? postUrl;
  List<dynamic>? comment;
  List<dynamic>? like;

  Data({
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
    this.orderId,
    this.hashtagId,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.mediaDecoded,
    this.isUserPost,
    this.isLikesByAuthUser,
    this.isCommentByAuthUser,
    this.postUrl,
    this.comment,
    this.like,
  });

  Data copyWith({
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
    int? isTccc,
    int? orderId,
    dynamic hashtagId,
    dynamic deletedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? mediaDecoded,
    int? isUserPost,
    int? isLikesByAuthUser,
    int? isCommentByAuthUser,
    String? postUrl,
    List<dynamic>? comment,
    List<dynamic>? like,
  }) =>
      Data(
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
        orderId: orderId ?? this.orderId,
        hashtagId: hashtagId ?? this.hashtagId,
        deletedAt: deletedAt ?? this.deletedAt,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        mediaDecoded: mediaDecoded ?? this.mediaDecoded,
        isUserPost: isUserPost ?? this.isUserPost,
        isLikesByAuthUser: isLikesByAuthUser ?? this.isLikesByAuthUser,
        isCommentByAuthUser: isCommentByAuthUser ?? this.isCommentByAuthUser,
        postUrl: postUrl ?? this.postUrl,
        comment: comment ?? this.comment,
        like: like ?? this.like,
      );

  factory Data.fromJson(Map<String, dynamic> json) => Data(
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
    isTccc: json["is_tccc"],
    orderId: json["order_id"],
    hashtagId: json["hashtag_id"],
    deletedAt: json["deleted_at"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    mediaDecoded: json["media_decoded"],
    isUserPost: json["is_user_post"],
    isLikesByAuthUser: json["is_likes_by_auth_user"],
    isCommentByAuthUser: json["is_comment_by_auth_user"],
    postUrl: json["post_url"],
    comment: json["comment"] == null ? [] : List<dynamic>.from(json["comment"]!.map((x) => x)),
    like: json["like"] == null ? [] : List<dynamic>.from(json["like"]!.map((x) => x)),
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
    "is_tccc": isTccc,
    "order_id": orderId,
    "hashtag_id": hashtagId,
    "deleted_at": deletedAt,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "media_decoded": mediaDecoded,
    "is_user_post": isUserPost,
    "is_likes_by_auth_user": isLikesByAuthUser,
    "is_comment_by_auth_user": isCommentByAuthUser,
    "post_url": postUrl,
    "comment": comment == null ? [] : List<dynamic>.from(comment!.map((x) => x)),
    "like": like == null ? [] : List<dynamic>.from(like!.map((x) => x)),
  };
}
