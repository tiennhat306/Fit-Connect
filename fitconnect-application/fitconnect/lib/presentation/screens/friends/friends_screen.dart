import 'package:flutter/material.dart';
import 'package:fitconnect/presentation/themes.dart';
import 'package:fitconnect/presentation/screens/friends/friend_suggestions_screen.dart';
import 'package:fitconnect/data/repository_implement/user_repo_impl.dart';
import 'package:fitconnect/data/models/user/user_response_model.dart';
import 'package:fitconnect/data/models/workout/workout_response_model.dart';
import 'package:fitconnect/data/data_sources/remote_datasources/user_api_implement.dart';
import 'package:fitconnect/data/data_sources/local_datasouces/drift_database_provider.dart';
import 'package:fitconnect/data/data_sources/local_datasouces/drift_database.dart';
import 'package:fitconnect/data/data_sources/dio_network/dio_network.dart';

class FriendsScreen extends StatefulWidget {
  const FriendsScreen({Key? key}) : super(key: key);

  @override
  State<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends State<FriendsScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;

  List<FriendData> _friends = [];
  List<FriendData> _friendRequests = [];
  int? _userId;
  bool _loading = true;
  bool _hasMoreFriends = true;
  bool _hasMoreRequests = true;
  bool _loadingMoreFriends = false;
  bool _loadingMoreRequests = false;
  int _friendsOffset = 0;
  int _requestsOffset = 0;
  final AppDatabase _db = dbProvider.database;
  final UserRepositoryImplement _repo =
      UserRepositoryImplement(UserApiImplement(DioNetwork.appAPI));

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData({bool refresh = false}) async {
    // Lấy userId từ local database
    final currentUser = await _db.getCurrentUser();
    _userId = currentUser?.id;

    if (_userId == null) {
      setState(() {
        _loading = false;
      });
      return;
    }

    try {
      if (refresh) {
        setState(() {
          _friendsOffset = 0;
          _requestsOffset = 0;
          _hasMoreFriends = true;
          _hasMoreRequests = true;
        });
      }

      final friends = await _repo.getCurrentFriends(offset: _friendsOffset);
      final pending =
          await _repo.getPendingFriendRequests(offset: _requestsOffset);

      setState(() {
        if (refresh) {
          _friends = friends.data;
          _friendRequests = pending.data;
        } else {
          _friends.addAll(friends.data);
          _friendRequests.addAll(pending.data);
        }
        _friendsOffset += 10;
        _requestsOffset += 10;
        _hasMoreFriends = friends.data.isNotEmpty;
        _hasMoreRequests = pending.data.isNotEmpty;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _loading = false;
      });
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

  Future<void> _handleAcceptRequest(int friendshipId) async {
    try {
      await _repo.acceptFriendRequest(friendshipId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Friend request accepted!'),
            backgroundColor: Colors.green,
          ),
        );
        // Refresh data
        _fetchData(refresh: true);
      }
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

  Future<void> _handleRejectRequest(int friendshipId) async {
    try {
      await _repo.rejectFriendRequest(friendshipId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Friend request rejected!'),
            backgroundColor: Colors.orange,
          ),
        );
        // Refresh data
        _fetchData(refresh: true);
      }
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

  Future<void> _loadMoreRequests() async {
    if (_userId == null) return;

    setState(() {
      _loadingMoreRequests = true;
    });

    try {
      final pending =
          await _repo.getPendingFriendRequests(offset: _requestsOffset);

      setState(() {
        _friendRequests.addAll(pending.data);
        _requestsOffset += 10;
        _hasMoreRequests = pending.data.isNotEmpty;
        _loadingMoreRequests = false;
      });
    } catch (e) {
      setState(() {
        _loadingMoreRequests = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading more requests: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _loadMoreFriends() async {
    if (_userId == null) return;

    setState(() {
      _loadingMoreFriends = true;
    });

    try {
      final friends = await _repo.getCurrentFriends(offset: _friendsOffset);

      setState(() {
        _friends.addAll(friends.data);
        _friendsOffset += 10;
        _hasMoreFriends = friends.data.isNotEmpty;
        _loadingMoreFriends = false;
      });
    } catch (e) {
      setState(() {
        _loadingMoreFriends = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading more friends: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _handleSearch() {
    setState(() {
      _isSearching = true;
    });
    // Implement search logic here
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _isSearching
            ? TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search friends...',
                  border: InputBorder.none,
                  hintStyle: AppTextStyles.body1Regular.copyWith(
                    color: Colors.grey[400],
                  ),
                ),
                style: AppTextStyles.body1Regular,
                onSubmitted: (_) => _handleSearch(),
              )
            : const Text('Friends'),
        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: () {
              setState(() {
                _isSearching = !_isSearching;
                if (!_isSearching) {
                  _searchController.clear();
                }
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.person_add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FriendSuggestionsScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => _fetchData(refresh: true),
        child: ListView(
          children: [
            if (!_isSearching) ...[
              // Find Friends Section
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Card(
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const FriendSuggestionsScreen(),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.primaryColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.person_add,
                              color: AppColors.primaryColor,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Find Friends',
                                  style: AppTextStyles.body1Semibold,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Discover and connect with new people',
                                  style: AppTextStyles.body2Regular.copyWith(
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.grey[400],
                            size: 16,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Friend Requests Section
              if (_friendRequests.isNotEmpty) ...[
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Friend Requests',
                        style: AppTextStyles.heading2,
                      ),
                      Text(
                        '${_friendRequests.length} new',
                        style: AppTextStyles.body2.copyWith(
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
                ListView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    ..._friendRequests.map((friend) => Card(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundImage: friend.userAvatarUrl != null &&
                                      friend.userAvatarUrl!.isNotEmpty
                                  ? NetworkImage(friend.userAvatarUrl!)
                                  : null,
                              child: friend.userAvatarUrl == null ||
                                      friend.userAvatarUrl!.isEmpty
                                  ? const Icon(Icons.person)
                                  : null,
                            ),
                            title: Text(friend.userName),
                            subtitle: Text(friend.userEmail),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.check,
                                      color: Colors.green),
                                  onPressed: friend.friendshipId != null
                                      ? () => _handleAcceptRequest(
                                          friend.friendshipId!)
                                      : null,
                                ),
                                IconButton(
                                  icon: const Icon(Icons.close,
                                      color: Colors.red),
                                  onPressed: friend.friendshipId != null
                                      ? () => _handleRejectRequest(
                                          friend.friendshipId!)
                                      : null,
                                ),
                              ],
                            ),
                          ),
                        )),
                    // Load more requests indicator
                    if (_hasMoreRequests)
                      Container(
                        height: 60,
                        child: Center(
                          child: _loadingMoreRequests
                              ? CircularProgressIndicator()
                              : GestureDetector(
                                  onTap: () => _loadMoreRequests(),
                                  child: Text(
                                    'Load More Requests',
                                    style: TextStyle(
                                      color: AppColors.primaryColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                        ),
                      ),
                  ],
                ),
              ],

              // Current Friends Section
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Current Friends',
                  style: AppTextStyles.heading2,
                ),
              ),
              ListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  ..._friends.map((friend) => Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundImage: friend.userAvatarUrl != null &&
                                    friend.userAvatarUrl!.isNotEmpty
                                ? NetworkImage(friend.userAvatarUrl!)
                                : null,
                            child: friend.userAvatarUrl == null ||
                                    friend.userAvatarUrl!.isEmpty
                                ? const Icon(Icons.person)
                                : null,
                          ),
                          title: Text(friend.userName),
                          subtitle: Text(friend.userEmail),
                          trailing: IconButton(
                            icon: const Icon(Icons.more_vert),
                            onPressed: () {
                              // Show friend options menu
                            },
                          ),
                        ),
                      )),
                  // Load more friends indicator
                  if (_hasMoreFriends)
                    Container(
                      height: 60,
                      child: Center(
                        child: _loadingMoreFriends
                            ? CircularProgressIndicator()
                            : GestureDetector(
                                onTap: () => _loadMoreFriends(),
                                child: Text(
                                  'Load More Friends',
                                  style: TextStyle(
                                    color: AppColors.primaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                      ),
                    ),
                ],
              ),
            ] else ...[
              // Search results will be shown here
              const Center(
                child: Text('Search results will appear here'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
