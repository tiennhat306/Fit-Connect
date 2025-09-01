import 'package:dio/dio.dart';
import 'package:fitconnect/data/data_sources/dio_network/dio_network.dart';
import 'package:fitconnect/data/models/feed/activity_feed_response_model.dart';

class FeedApi {
  final _dio = DioNetwork.appAPI;

  Future<ActivityFeedResponseModel> getActivityFeed(
      {required int userId, int offset = 0, int limit = 10}) async {
    try {
      final response = await _dio.get(
        '/api/activity-feed',
        queryParameters: {
          'userId': userId,
          'offset': offset,
          'limit': limit,
        },
      );
      return ActivityFeedResponseModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<String> toggleLike(int activityId) async {
    try {
      final response = await _dio.post(
        '/api/activity-feed/likes/$activityId/toggle',
      );
      return response.data['message'] ?? 'Like toggled successfully';
    } catch (e) {
      rethrow;
    }
  }
}
