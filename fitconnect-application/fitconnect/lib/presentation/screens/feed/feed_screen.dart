import 'package:flutter/material.dart';
import 'package:fitconnect/presentation/themes.dart';
import 'package:fitconnect/data/data_sources/remote_datasources/feed_api.dart';
import 'package:fitconnect/data/models/feed/activity_feed_response_model.dart';
import 'package:fitconnect/data/data_sources/local_datasouces/drift_database_provider.dart';
import 'package:fitconnect/data/data_sources/local_datasouces/drift_database.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({Key? key}) : super(key: key);

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  final FeedApi _feedApi = FeedApi();
  final AppDatabase _db = dbProvider.database;
  List<ActivityData> _activities = [];
  bool _loading = true;
  String? _error;
  int _currentOffset = 0;
  bool _hasMoreData = true;
  int? _userId;

  @override
  void initState() {
    super.initState();
    _loadCurrentUser();
  }

  Future<void> _loadCurrentUser() async {
    final currentUser = await _db.getCurrentUser();
    setState(() {
      _userId = currentUser?.id;
    });
    if (_userId != null) {
      _loadActivities();
    } else {
      setState(() {
        _loading = false;
        _error = 'Please login to view activity feed';
      });
    }
  }

  Future<void> _loadActivities({bool refresh = false}) async {
    try {
      if (refresh) {
        setState(() {
          _currentOffset = 0;
          _activities.clear();
          _hasMoreData = true;
        });
      }

      setState(() {
        if (refresh) {
          _loading = true;
          _error = null;
        }
      });

      final response = await _feedApi.getActivityFeed(
        userId: _userId!,
        offset: _currentOffset,
        limit: 10,
      );

      setState(() {
        if (refresh) {
          _activities.clear();
        }
        _activities.addAll(response.data);
        _currentOffset += 10;
        _hasMoreData = response.data.isNotEmpty;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _toggleLike(int activityId) async {
    try {
      await _feedApi.toggleLike(activityId);

      // Update the like status locally
      setState(() {
        final activityIndex =
            _activities.indexWhere((a) => a.activityId == activityId);
        if (activityIndex != -1) {
          final activity = _activities[activityIndex];
          _activities[activityIndex] = ActivityData(
            activityId: activity.activityId,
            userId: activity.userId,
            userName: activity.userName,
            userEmail: activity.userEmail,
            userAvatarUrl: activity.userAvatarUrl,
            activityType: activity.activityType,
            relatedItemId: activity.relatedItemId,
            message: activity.message,
            createdAt: activity.createdAt,
            programName: activity.programName,
            programCoverImgUrl: activity.programCoverImgUrl,
            sessionName: activity.sessionName,
            sessionWeekNumber: activity.sessionWeekNumber,
            sessionDayOfWeek: activity.sessionDayOfWeek,
            isUserLiked: !activity.isUserLiked,
            likeCount: activity.isUserLiked
                ? activity.likeCount - 1
                : activity.likeCount + 1,
          );
        }
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Feed'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_loading && _activities.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null && _activities.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Error: $_error',
              style: const TextStyle(color: Colors.red),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => _loadActivities(refresh: true),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => _loadActivities(refresh: true),
      child: ListView(
        children: [
          ..._activities.map((activity) => WorkoutActivityCard(
                activity: activity,
                onLike: () => _toggleLike(activity.activityId),
                onViewProgram: () {
                  // Handle view program action
                },
              )),
          // Load more indicator
          if (_hasMoreData || _loading)
            Container(
              height: 60,
              child: Center(
                child: _loading
                    ? CircularProgressIndicator()
                    : _hasMoreData
                        ? GestureDetector(
                            onTap: () => _loadActivities(refresh: false),
                            child: Text(
                              'Load More',
                              style: TextStyle(
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        : Text('No more activities',
                            style: TextStyle(color: Colors.grey)),
              ),
            ),
        ],
      ),
    );
  }
}

class WorkoutActivityCard extends StatelessWidget {
  final ActivityData activity;
  final VoidCallback onLike;
  final VoidCallback onViewProgram;

  const WorkoutActivityCard({
    Key? key,
    required this.activity,
    required this.onLike,
    required this.onViewProgram,
  }) : super(key: key);

  String _getTimeAgo() {
    final difference = activity.createdAt != null
      ? DateTime.now().difference(activity.createdAt!)
      : Duration.zero;
    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }

  String _getActivityMessage() {
    switch (activity.activityType) {
      case 'PROGRAM_COMPLETED':
        return '${activity.userName} successfully completed a training program';
      case 'SESSION_COMPLETED':
        return '${activity.userName} finished their training session';
      default:
        return activity.message;
    }
  }

  Widget _buildActivityContent() {
    if (activity.activityType == 'SESSION_COMPLETED' &&
        activity.programName != null &&
        activity.programCoverImgUrl != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_getActivityMessage()),
          const SizedBox(height: 8),
          Image.network(
            activity.programCoverImgUrl!,
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 200,
                color: Colors.grey[300],
                child: const Icon(Icons.fitness_center),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity.programName!,
                  style: AppTextStyles.body1Semibold,
                ),
                if (activity.sessionName != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    activity.sessionName!,
                    style: AppTextStyles.body1Semibold,
                  ),
                ],
                if (activity.sessionWeekNumber != null &&
                    activity.sessionDayOfWeek != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    'Week ${activity.sessionWeekNumber}, Day ${activity.sessionDayOfWeek}',
                    style: AppTextStyles.body2Regular,
                  ),
                ],
              ],
            ),
          ),
        ],
      );
    } else if (activity.activityType == 'PROGRAM_COMPLETED' &&
        activity.programName != null &&
        activity.programCoverImgUrl != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_getActivityMessage()),
          const SizedBox(height: 8),
          Image.network(
            activity.programCoverImgUrl!,
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 200,
                color: Colors.grey[300],
                child: const Icon(Icons.fitness_center),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              activity.programName!,
              style: AppTextStyles.body1Semibold,
            ),
          ),
        ],
      );
    } else {
      return Text(_getActivityMessage());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User info at the top
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundImage: activity.userAvatarUrl != null
                    ? NetworkImage(activity.userAvatarUrl!)
                    : null,
                  onBackgroundImageError: (exception, stackTrace) {
                    // Handle error
                  },
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        activity.userName,
                        style: AppTextStyles.body1Semibold,
                      ),
                      Text(
                        _getTimeAgo(),
                        style: AppTextStyles.body2Regular.copyWith(
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Activity content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: _buildActivityContent(),
          ),

          // Action buttons
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton.icon(
                  onPressed: onLike,
                  icon: Icon(
                    activity.isUserLiked
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: activity.isUserLiked ? Colors.pink : null,
                  ),
                  label: Text('${activity.likeCount}'),
                ),
                TextButton.icon(
                  onPressed: onViewProgram,
                  icon: const Icon(Icons.visibility),
                  label: const Text('View Program'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
