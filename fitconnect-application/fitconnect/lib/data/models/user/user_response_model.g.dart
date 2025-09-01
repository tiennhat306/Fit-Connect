// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetUserDetailResponseModel _$GetUserDetailResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetUserDetailResponseModel(
      id: (json['id'] as num).toInt(),
      nickname: json['nickname'] as String?,
      fullName: json['fullName'] as String?,
      email: json['email'] as String?,
      gender: json['gender'] as String?,
      socialUrl: json['socialUrl'] as String?,
      avatar: json['avatar'] as String?,
      score: (json['score'] as num?)?.toDouble(),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$GetUserDetailResponseModelToJson(
        GetUserDetailResponseModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nickname': instance.nickname,
      'fullName': instance.fullName,
      'email': instance.email,
      'gender': instance.gender,
      'socialUrl': instance.socialUrl,
      'avatar': instance.avatar,
      'score': instance.score,
      'createdAt': instance.createdAt?.toIso8601String(),
    };

UpdateAvatarResposneModel _$UpdateAvatarResposneModelFromJson(
        Map<String, dynamic> json) =>
    UpdateAvatarResposneModel(
      avatar: json['avatar'] as String,
    );

Map<String, dynamic> _$UpdateAvatarResposneModelToJson(
        UpdateAvatarResposneModel instance) =>
    <String, dynamic>{
      'avatar': instance.avatar,
    };

SearchUserResponseModel _$SearchUserResponseModelFromJson(
        Map<String, dynamic> json) =>
    SearchUserResponseModel(
      data: (json['data'] as List<dynamic>)
          .map((e) => UserData.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination:
          Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SearchUserResponseModelToJson(
        SearchUserResponseModel instance) =>
    <String, dynamic>{
      'data': instance.data.map((e) => e.toJson()).toList(),
      'pagination': instance.pagination.toJson(),
    };

UserData _$UserDataFromJson(Map<String, dynamic> json) => UserData(
      id: (json['id'] as num).toInt(),
      nickname: json['nickname'] as String?,
      fullName: json['fullName'] as String?,
      avatar: json['avatar'] as String?,
    );

Map<String, dynamic> _$UserDataToJson(UserData instance) => <String, dynamic>{
      'id': instance.id,
      'nickname': instance.nickname,
      'fullName': instance.fullName,
      'avatar': instance.avatar,
    };

Pagination _$PaginationFromJson(Map<String, dynamic> json) => Pagination(
      currentPage: (json['currentPage'] as num).toInt(),
      totalPages: (json['totalPages'] as num).toInt(),
      totalItems: (json['totalItems'] as num).toInt(),
      itemsPerPage: (json['itemsPerPage'] as num).toInt(),
    );

Map<String, dynamic> _$PaginationToJson(Pagination instance) =>
    <String, dynamic>{
      'currentPage': instance.currentPage,
      'totalPages': instance.totalPages,
      'totalItems': instance.totalItems,
      'itemsPerPage': instance.itemsPerPage,
    };

FriendshipResponseModel _$FriendshipResponseModelFromJson(
        Map<String, dynamic> json) =>
    FriendshipResponseModel(
      friendshipId: (json['friendshipId'] as num).toInt(),
      userId: (json['userId'] as num).toInt(),
      userName: json['userName'] as String,
      userEmail: json['userEmail'] as String,
      userAvatarUrl: json['userAvatarUrl'] as String?,
      status: json['status'] as String,
      initiatedAt: json['initiatedAt'] == null
          ? null
          : DateTime.parse(json['initiatedAt'] as String),
      respondedAt: json['respondedAt'] == null
          ? null
          : DateTime.parse(json['respondedAt'] as String),
    );

Map<String, dynamic> _$FriendshipResponseModelToJson(
        FriendshipResponseModel instance) =>
    <String, dynamic>{
      'friendshipId': instance.friendshipId,
      'userId': instance.userId,
      'userName': instance.userName,
      'userEmail': instance.userEmail,
      'userAvatarUrl': instance.userAvatarUrl,
      'status': instance.status,
      'initiatedAt': instance.initiatedAt?.toIso8601String(),
      'respondedAt': instance.respondedAt?.toIso8601String(),
    };

CurrentFriendshipResponseModel _$CurrentFriendshipResponseModelFromJson(
        Map<String, dynamic> json) =>
    CurrentFriendshipResponseModel(
      data: (json['data'] as List<dynamic>)
          .map((e) =>
              FriendshipResponseModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CurrentFriendshipResponseModelToJson(
        CurrentFriendshipResponseModel instance) =>
    <String, dynamic>{
      'data': instance.data.map((e) => e.toJson()).toList(),
    };

PendingFriendshipResponseModel _$PendingFriendshipResponseModelFromJson(
        Map<String, dynamic> json) =>
    PendingFriendshipResponseModel(
      data: (json['data'] as List<dynamic>)
          .map((e) =>
              FriendshipResponseModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PendingFriendshipResponseModelToJson(
        PendingFriendshipResponseModel instance) =>
    <String, dynamic>{
      'data': instance.data.map((e) => e.toJson()).toList(),
    };

RecommendFriendshipResponseModel _$RecommendFriendshipResponseModelFromJson(
        Map<String, dynamic> json) =>
    RecommendFriendshipResponseModel(
      data: (json['data'] as List<dynamic>)
          .map((e) => RecommendFriendData.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination:
          Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RecommendFriendshipResponseModelToJson(
        RecommendFriendshipResponseModel instance) =>
    <String, dynamic>{
      'data': instance.data.map((e) => e.toJson()).toList(),
      'pagination': instance.pagination.toJson(),
    };

RecommendFriendData _$RecommendFriendDataFromJson(Map<String, dynamic> json) =>
    RecommendFriendData(
      userId: (json['userId'] as num).toInt(),
      userName: json['userName'] as String,
      userEmail: json['userEmail'] as String,
      userAvatarUrl: json['userAvatarUrl'] as String?,
    );

Map<String, dynamic> _$RecommendFriendDataToJson(
        RecommendFriendData instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'userName': instance.userName,
      'userEmail': instance.userEmail,
      'userAvatarUrl': instance.userAvatarUrl,
    };

RecommendFriendsRequestModel _$RecommendFriendsRequestModelFromJson(
        Map<String, dynamic> json) =>
    RecommendFriendsRequestModel(
      userId: (json['userId'] as num).toInt(),
      offset: (json['offset'] as num).toInt(),
      limit: (json['limit'] as num).toInt(),
    );

Map<String, dynamic> _$RecommendFriendsRequestModelToJson(
        RecommendFriendsRequestModel instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'offset': instance.offset,
      'limit': instance.limit,
    };
