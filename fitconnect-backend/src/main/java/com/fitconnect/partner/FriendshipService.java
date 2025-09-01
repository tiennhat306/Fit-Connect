package com.fitconnect.partner;

import com.fitconnect.common.paging.PageDto;
import com.fitconnect.persistence.domain.dto.friendship.FriendshipDto;
import com.fitconnect.persistence.domain.dto.friendship.UserRecommendationDto;
import com.fitconnect.plan.dto.AIRecommendFriendRequest;

import java.util.List;

public interface FriendshipService {

    // Get current friends list
    PageDto<FriendshipDto> getCurrentFriends(Integer userId, Integer offset, Integer limit);

    // Get pending friend requests
    PageDto<FriendshipDto> getPendingFriendRequests(Integer userId, Integer offset, Integer limit);

    // Get sent friend requests
    PageDto<FriendshipDto> getSentFriendRequests(Integer userId, Integer offset, Integer limit);

    // Get AI recommended friends with pagination
    PageDto<UserRecommendationDto> getAIRecommendedFriends(AIRecommendFriendRequest request);

    // Send friend request
    boolean sendFriendRequest(Integer fromUserId, Integer toUserId);

    // Accept friend request
    boolean acceptFriendRequest(Integer userId, Long friendshipId);

    // Reject friend request
    boolean rejectFriendRequest(Integer userId, Long friendshipId);
}