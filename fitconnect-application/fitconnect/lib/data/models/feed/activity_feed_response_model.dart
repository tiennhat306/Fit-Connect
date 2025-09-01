import 'package:json_annotation/json_annotation.dart';

part 'activity_feed_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ActivityFeedResponseModel {
  final List<ActivityData> data;
  final Pagination pagination;

  ActivityFeedResponseModel({
    required this.data,
    required this.pagination,
  });

  factory ActivityFeedResponseModel.fromJson(Map<String, dynamic> json) {
    return ActivityFeedResponseModel(
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => ActivityData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      pagination: json['pagination'] != null
          ? Pagination.fromJson(json['pagination'] as Map<String, dynamic>)
          : Pagination(
              currentPage: 0,
              totalPages: 0,
              totalItems: 0,
              itemsPerPage: 0,
            ),
    );
  }

  Map<String, dynamic> toJson() => _$ActivityFeedResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ActivityData {
  final int activityId;
  final int userId;
  @JsonKey(defaultValue: "")
  final String userName;
  @JsonKey(defaultValue: "")
  final String userEmail;
  @JsonKey(defaultValue: "")
  final String userAvatarUrl;
  @JsonKey(defaultValue: "")
  final String activityType;
  final int relatedItemId;
  @JsonKey(defaultValue: "")
  final String message;
  final DateTime createdAt;
  @JsonKey(defaultValue: "")
  final String programName;
  @JsonKey(defaultValue: "")
  final String programCoverImgUrl;
  @JsonKey(defaultValue: "")
  final String sessionName;
  @JsonKey(defaultValue: 0)
  final int sessionWeekNumber;
  @JsonKey(defaultValue: 0)
  final int sessionDayOfWeek;
  @JsonKey(defaultValue: false)
  final bool isUserLiked;
  @JsonKey(defaultValue: 0)
  final int likeCount;

  ActivityData({
    required this.activityId,
    required this.userId,
    required this.userName,
    required this.userEmail,
    required this.userAvatarUrl,
    required this.activityType,
    required this.relatedItemId,
    required this.message,
    required this.createdAt,
    required this.programName,
    required this.programCoverImgUrl,
    required this.sessionName,
    required this.sessionWeekNumber,
    required this.sessionDayOfWeek,
    required this.isUserLiked,
    required this.likeCount,
  });

  factory ActivityData.fromJson(Map<String, dynamic> json) {
    DateTime parseDate(String? dateStr) {
      try {
        return dateStr != null ? DateTime.parse(dateStr) : DateTime.now();
      } catch (_) {
        return DateTime.now();
      }
    }

    return ActivityData(
      activityId: (json['activityId'] as num?)?.toInt() ?? 0,
      userId: (json['userId'] as num?)?.toInt() ?? 0,
      userName: json['userName'] as String? ?? "",
      userEmail: json['userEmail'] as String? ?? "",
      userAvatarUrl: json['userAvatarUrl'] as String? ?? "",
      activityType: json['activityType'] as String? ?? "",
      relatedItemId: (json['relatedItemId'] as num?)?.toInt() ?? 0,
      message: json['message'] as String? ?? "",
      createdAt: parseDate(json['createdAt'] as String?),
      programName: json['programName'] as String? ?? "",
      programCoverImgUrl: json['programCoverImgUrl'] as String? ?? "",
      sessionName: json['sessionName'] as String? ?? "",
      sessionWeekNumber: (json['sessionWeekNumber'] as num?)?.toInt() ?? 0,
      sessionDayOfWeek: (json['sessionDayOfWeek'] as num?)?.toInt() ?? 0,
      isUserLiked: json['isUserLiked'] as bool? ?? false,
      likeCount: (json['likeCount'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'activityId': activityId,
        'userId': userId,
        'userName': userName,
        'userEmail': userEmail,
        'userAvatarUrl': userAvatarUrl,
        'activityType': activityType,
        'relatedItemId': relatedItemId,
        'message': message,
        'createdAt': createdAt.toIso8601String(),
        'programName': programName,
        'programCoverImgUrl': programCoverImgUrl,
        'sessionName': sessionName,
        'sessionWeekNumber': sessionWeekNumber,
        'sessionDayOfWeek': sessionDayOfWeek,
        'isUserLiked': isUserLiked,
        'likeCount': likeCount,
      };
}

@JsonSerializable(explicitToJson: true)
class Pagination {
  final int currentPage;
  final int totalPages;
  final int totalItems;
  final int itemsPerPage;

  Pagination({
    required this.currentPage,
    required this.totalPages,
    required this.totalItems,
    required this.itemsPerPage,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      currentPage: (json['currentPage'] as num?)?.toInt() ?? 0,
      totalPages: (json['totalPages'] as num?)?.toInt() ?? 0,
      totalItems: (json['totalItems'] as num?)?.toInt() ?? 0,
      itemsPerPage: (json['itemsPerPage'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'currentPage': currentPage,
        'totalPages': totalPages,
        'totalItems': totalItems,
        'itemsPerPage': itemsPerPage,
      };
}
