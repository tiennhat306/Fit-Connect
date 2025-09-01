import 'dart:math';

import 'package:flutter/material.dart';
import 'package:fitconnect/presentation/themes.dart';
import 'package:fitconnect/data/repository_implement/user_repo_impl.dart';
import 'package:fitconnect/data/models/user/user_response_model.dart';
import 'package:fitconnect/data/models/workout/workout_response_model.dart';
import 'package:fitconnect/data/data_sources/remote_datasources/user_api_implement.dart';
import 'package:fitconnect/data/data_sources/local_datasouces/drift_database_provider.dart';
import 'package:fitconnect/data/data_sources/local_datasouces/drift_database.dart';
import 'package:fitconnect/data/data_sources/dio_network/dio_network.dart';

class FriendSuggestionsScreen extends StatefulWidget {
  const FriendSuggestionsScreen({super.key});

  @override
  _FriendSuggestionsScreenState createState() =>
      _FriendSuggestionsScreenState();
}

class _FriendSuggestionsScreenState extends State<FriendSuggestionsScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;
  bool _showAll = false;

  List<RecommendFriendData> _suggestions = [];
  int? _userId;
  bool _loading = true;
  bool _hasMoreData = true;
  int _offset = 0;
  final AppDatabase _db = dbProvider.database;
  final UserRepositoryImplement _repo =
      UserRepositoryImplement(UserApiImplement(DioNetwork.appAPI));
  String? _error;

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
          _offset = 0;
          _suggestions.clear();
          _hasMoreData = true;
        });
      }

      setState(() {
        if (refresh) {
          _loading = true;
          _error = null;
        }
      });

      final suggestions = await _repo.getAiRecommendedFriends(offset: _offset);

      setState(() {
        if (refresh) {
          _suggestions.clear();
        }
        _suggestions.addAll(suggestions.data);
        _offset += 10;
        _hasMoreData = suggestions.data.isNotEmpty;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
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

  Future<void> _handleAddFriend(int friendId) async {
    try {
      await _repo.sendFriendRequest(friendId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Friend request sent!'),
            backgroundColor: Colors.green,
          ),
        );
        // Remove from suggestions
        setState(() {
          _suggestions.removeWhere((friend) => friend.userId == friendId);
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  // Generate random mutual friends count (0-4)

  List<RecommendFriendData> get _displayedSuggestions {
    if (_showAll) {
      return _suggestions;
    }
    return _suggestions.take(5).toList();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading && _suggestions.isEmpty) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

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
            : const Text('Friend Suggestions'),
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
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => _fetchData(refresh: true),
        child: ListView(
          children: [
            // Header Section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'People You May Know',
                    style: AppTextStyles.heading2,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Based on your interests and mutual connections',
                    style: AppTextStyles.body2.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),

            // Suggestions List
            ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                ..._displayedSuggestions.map((suggestion) => Card(
                      margin: const EdgeInsets.only(bottom: 16),
                      child: ListTile(
                        leading: CircleAvatar(
                          radius: 24,
                          backgroundImage: suggestion.userAvatarUrl != null &&
                                  suggestion.userAvatarUrl!.isNotEmpty
                              ? NetworkImage(suggestion.userAvatarUrl!)
                              : null,
                          child: suggestion.userAvatarUrl == null ||
                                  suggestion.userAvatarUrl!.isEmpty
                              ? const Icon(Icons.person)
                              : null,
                        ),
                        title: Text(
                          suggestion.userName,
                          style: AppTextStyles.body1Semibold,
                        ),
                        subtitle: Text(
                          suggestion.userEmail,
                          style: AppTextStyles.body2.copyWith(
                            color: Colors.grey[600],
                          ),
                        ),
                        trailing: ElevatedButton(
                          onPressed: () => _handleAddFriend(suggestion.userId),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryColor,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Add Friend'),
                        ),
                      ),
                    )),
                // Load more indicator
                if (_hasMoreData && _showAll)
                  Container(
                    height: 60,
                    child: Center(
                      child: GestureDetector(
                        onTap: () => _fetchData(refresh: false),
                        child: Text(
                          'Load More',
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

            // Show More/Less Button
            if (_suggestions.length > 5)
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Center(
                  child: TextButton(
                    onPressed: () {
                      setState(() {
                        _showAll = !_showAll;
                      });
                    },
                    child: Text(_showAll ? 'Show Less' : 'Show More'),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _handleSearch() {
    // Implement search functionality
    setState(() {
      // Filter suggestions based on search query
    });
  }
}
