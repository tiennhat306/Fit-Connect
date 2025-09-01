// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_feed_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActivityFeedResponseModel _$ActivityFeedResponseModelFromJson(
        Map<String, dynamic> json) =>
    ActivityFeedResponseModel(
      data: (json['data'] as List<dynamic>)
          .map((e) => ActivityData.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination:
          Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ActivityFeedResponseModelToJson(
        ActivityFeedResponseModel instance) =>
    <String, dynamic>{
      'data': instance.data.map((e) => e.toJson()).toList(),
      'pagination': instance.pagination.toJson(),
    };

ActivityData _$ActivityDataFromJson(Map<String, dynamic> json) => ActivityData(
      activityId: (json['activityId'] as num).toInt(),
      userId: (json['userId'] as num).toInt(),
      userName: json['userName'] as String? ?? '',
      userEmail: json['userEmail'] as String? ?? '',
      userAvatarUrl: json['userAvatarUrl'] as String? ?? '',
      activityType: json['activityType'] as String? ?? '',
      relatedItemId: (json['relatedItemId'] as num).toInt(),
      message: json['message'] as String? ?? '',
      createdAt: DateTime.parse(json['createdAt'] as String),
      programName: json['programName'] as String? ?? '',
      programCoverImgUrl: json['programCoverImgUrl'] as String? ?? '',
      sessionName: json['sessionName'] as String? ?? '',
      sessionWeekNumber: (json['sessionWeekNumber'] as num?)?.toInt() ?? 0,
      sessionDayOfWeek: (json['sessionDayOfWeek'] as num?)?.toInt() ?? 0,
      isUserLiked: json['isUserLiked'] as bool? ?? false,
      likeCount: (json['likeCount'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ActivityDataToJson(ActivityData instance) =>
    <String, dynamic>{
      'activityId': instance.activityId,
      'userId': instance.userId,
      'userName': instance.userName,
      'userEmail': instance.userEmail,
      'userAvatarUrl': instance.userAvatarUrl,
      'activityType': instance.activityType,
      'relatedItemId': instance.relatedItemId,
      'message': instance.message,
      'createdAt': instance.createdAt.toIso8601String(),
      'programName': instance.programName,
      'programCoverImgUrl': instance.programCoverImgUrl,
      'sessionName': instance.sessionName,
      'sessionWeekNumber': instance.sessionWeekNumber,
      'sessionDayOfWeek': instance.sessionDayOfWeek,
      'isUserLiked': instance.isUserLiked,
      'likeCount': instance.likeCount,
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
