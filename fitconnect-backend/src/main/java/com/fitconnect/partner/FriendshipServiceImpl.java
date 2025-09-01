package com.fitconnect.partner;

import com.fitconnect.common.mapper.PageMapper;
import com.fitconnect.common.paging.PageDto;
import com.fitconnect.mapper.FriendshipMapper;
import com.fitconnect.mapper.UserRecommendationMapper;
import com.fitconnect.persistence.domain.dto.friendship.FriendshipDto;
import com.fitconnect.persistence.domain.dto.friendship.UserRecommendationDto;
import com.fitconnect.persistence.domain.entity.FriendshipEntity;
import com.fitconnect.persistence.domain.entity.UserEntity;
import com.fitconnect.persistence.repository.FriendshipRepository;
import com.fitconnect.persistence.repository.UserRepository;
import com.fitconnect.plan.AIModuleService;
import com.fitconnect.plan.dto.AIRecommendFriendRequest;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class FriendshipServiceImpl implements FriendshipService {

    private final FriendshipRepository friendshipRepository;
    private final UserRepository userRepository;
    private final FriendshipMapper friendshipMapper;
    private final UserRecommendationMapper userRecommendationMapper;
    private final PageMapper pageMapper;
    private final AIModuleService aiModuleService;

    @Override
    public PageDto<FriendshipDto> getCurrentFriends(Integer userId, Integer offset, Integer limit) {
        Pageable pageable = PageRequest.of(offset / limit, limit, Sort.by("friendshipId").ascending());

        Page<FriendshipEntity> friendshipPage = friendshipRepository.findAcceptedFriendshipsByUserId(userId, pageable);

        List<FriendshipDto> friendshipDtos = friendshipPage.getContent()
                .stream()
                .map(friendship -> friendshipMapper.toFriendshipDto(friendship, userId))
                .collect(Collectors.toList());

        return pageMapper
                .toPageDto(friendshipPage.map(friendship -> friendshipMapper.toFriendshipDto(friendship, userId)));
    }

    @Override
    public PageDto<FriendshipDto> getPendingFriendRequests(Integer userId, Integer offset, Integer limit) {
        Pageable pageable = PageRequest.of(offset / limit, limit, Sort.by("friendshipId").ascending());

        Page<FriendshipEntity> friendshipPage = friendshipRepository.findPendingFriendRequestsByUserId(userId,
                pageable);

        return pageMapper
                .toPageDto(friendshipPage.map(friendship -> friendshipMapper.toFriendshipDto(friendship, userId)));
    }

    @Override
    public PageDto<FriendshipDto> getSentFriendRequests(Integer userId, Integer offset, Integer limit) {
        Pageable pageable = PageRequest.of(offset / limit, limit, Sort.by("friendshipId").ascending());

        Page<FriendshipEntity> friendshipPage = friendshipRepository.findSentFriendRequestsByUserId(userId, pageable);

        return pageMapper
                .toPageDto(friendshipPage.map(friendship -> friendshipMapper.toFriendshipDto(friendship, userId)));
    }

    @Override
    public PageDto<UserRecommendationDto> getAIRecommendedFriends(AIRecommendFriendRequest request) {
        // Get AI recommended user IDs
        PageDto<UserRecommendationDto> recommendedUsers = aiModuleService.getRecommendedFriends(request);

        if (recommendedUsers.getData().isEmpty()) {
            return recommendedUsers;
        }

        // Get current user ID from request
        Integer currentUserId = request.getUserId();

        // Get all user IDs from recommendations
        List<Integer> recommendedUserIds = recommendedUsers.getData()
                .stream()
                .map(UserRecommendationDto::getUserId)
                .collect(Collectors.toList());

        // Get existing friendships with these users (any status)
        List<FriendshipEntity> existingFriendships = friendshipRepository.findAllByUserIdsIn(
                recommendedUserIds, currentUserId);

        // Chỉ loại bỏ userId có status ACCEPTED
        Set<Integer> usersWithAcceptedFriendship = existingFriendships.stream()
                .filter(f -> "ACCEPTED".equals(f.getStatus()))
                .map(f -> f.getUser1().getId().equals(currentUserId) ? f.getUser2().getId() : f.getUser1().getId())
                .collect(Collectors.toSet());

        // Filter out users that already have ACCEPTED friendship
        List<UserRecommendationDto> filteredRecommendations = recommendedUsers.getData()
                .stream()
                .filter(user -> !usersWithAcceptedFriendship.contains(user.getUserId()))
                .collect(Collectors.toList());

        // Create new page with filtered results
        Page<UserRecommendationDto> filteredPage = new org.springframework.data.domain.PageImpl<>(
                filteredRecommendations,
                PageRequest.of(0, filteredRecommendations.size()),
                filteredRecommendations.size());

        return pageMapper.toPageDto(filteredPage);
    }

    @Override
    @Transactional
    public boolean sendFriendRequest(Integer fromUserId, Integer toUserId) {
        System.out.println("DEBUG: Sending friend request from " + fromUserId + " to " + toUserId);

        // Check if users exist
        UserEntity fromUser = userRepository.findById(fromUserId)
                .orElseThrow(() -> new RuntimeException("From user not found"));
        UserEntity toUser = userRepository.findById(toUserId)
                .orElseThrow(() -> new RuntimeException("To user not found"));

        // Check if friendship already exists (any status)
        List<FriendshipEntity> existingFriendships = friendshipRepository.findAllByUserIds(fromUserId, toUserId);

        if (!existingFriendships.isEmpty()) {
            System.out.println("DEBUG: Found " + existingFriendships.size() + " existing friendships between "
                    + fromUserId + " and " + toUserId);

            // Check if there's already an ACCEPTED friendship
            boolean hasAccepted = existingFriendships.stream()
                    .anyMatch(f -> "ACCEPTED".equals(f.getStatus()));

            if (hasAccepted) {
                System.out.println("DEBUG: Friendship already accepted between " + fromUserId + " and " + toUserId);
                return false; // Already friends
            }

            // Check if there's already a PENDING request from the same user
            boolean hasPendingFromSameUser = existingFriendships.stream()
                    .anyMatch(f -> "PENDING".equals(f.getStatus()) && f.getUser1().getId().equals(fromUserId));

            if (hasPendingFromSameUser) {
                System.out.println("DEBUG: Pending request already exists from " + fromUserId + " to " + toUserId);
                return false; // Already sent request
            }

            // If there's a REJECTED friendship, we can send a new request
            // Delete old REJECTED records first
            existingFriendships.stream()
                    .filter(f -> "REJECTED".equals(f.getStatus()))
                    .forEach(friendshipRepository::delete);
        }

        // Create new friendship request
        FriendshipEntity friendship = new FriendshipEntity();
        friendship.setUser1(fromUser);
        friendship.setUser2(toUser);
        friendship.setStatus("PENDING");
        friendship.setInitiatedAt(LocalDateTime.now());

        friendshipRepository.save(friendship);
        System.out.println("DEBUG: Friend request sent successfully. Friendship ID: " + friendship.getFriendshipId());
        return true;
    }

    @Override
    @Transactional
    public boolean acceptFriendRequest(Integer userId, Long friendshipId) {
        System.out.println("DEBUG: Accepting friend request. User: " + userId + ", Friendship: " + friendshipId);

        FriendshipEntity friendship = friendshipRepository.findById(friendshipId)
                .orElseThrow(() -> new RuntimeException("Friendship not found"));

        System.out.println("DEBUG: Found friendship - User1: " + friendship.getUser1().getId() +
                ", User2: " + friendship.getUser2().getId() + ", Status: " + friendship.getStatus());

        // Check if user is the one who received the request (user2)
        if (!friendship.getUser2().getId().equals(userId)) {
            System.out.println("DEBUG: User " + userId + " is not the recipient of this request");
            return false; // User is not the recipient
        }

        // Check if request is pending
        if (!"PENDING".equals(friendship.getStatus())) {
            System.out.println("DEBUG: Request is not pending. Current status: " + friendship.getStatus());
            return false; // Request is not pending
        }

        // Get all friendships between these two users
        List<FriendshipEntity> allFriendships = friendshipRepository.findAllByUserIds(
                friendship.getUser1().getId(), friendship.getUser2().getId());

        System.out.println("DEBUG: Found " + allFriendships.size() + " total friendships between these users");

        // Update all friendships between these users
        for (FriendshipEntity f : allFriendships) {
            if ("PENDING".equals(f.getStatus())) {
                f.setStatus("ACCEPTED");
                f.setRespondedAt(LocalDateTime.now());
                friendshipRepository.save(f);
                System.out.println("DEBUG: Updated friendship ID " + f.getFriendshipId() + " to ACCEPTED");
            } else if ("REJECTED".equals(f.getStatus())) {
                // Delete old rejected records
                friendshipRepository.delete(f);
                System.out.println("DEBUG: Deleted rejected friendship ID " + f.getFriendshipId());
            }
        }

        System.out.println("DEBUG: Friend request accepted successfully");
        return true;
    }

    @Override
    @Transactional
    public boolean rejectFriendRequest(Integer userId, Long friendshipId) {
        System.out.println("DEBUG: Rejecting friend request. User: " + userId + ", Friendship: " + friendshipId);

        FriendshipEntity friendship = friendshipRepository.findById(friendshipId)
                .orElseThrow(() -> new RuntimeException("Friendship not found"));

        System.out.println("DEBUG: Found friendship - User1: " + friendship.getUser1().getId() +
                ", User2: " + friendship.getUser2().getId() + ", Status: " + friendship.getStatus());

        // Check if user is the one who received the request (user2)
        if (!friendship.getUser2().getId().equals(userId)) {
            System.out.println("DEBUG: User " + userId + " is not the recipient of this request");
            return false; // User is not the recipient
        }

        // Check if request is pending
        if (!"PENDING".equals(friendship.getStatus())) {
            System.out.println("DEBUG: Request is not pending. Current status: " + friendship.getStatus());
            return false; // Request is not pending
        }

        // Get all friendships between these two users
        List<FriendshipEntity> allFriendships = friendshipRepository.findAllByUserIds(
                friendship.getUser1().getId(), friendship.getUser2().getId());

        System.out.println("DEBUG: Found " + allFriendships.size() + " total friendships between these users");

        // Update all friendships between these users
        for (FriendshipEntity f : allFriendships) {
            if ("PENDING".equals(f.getStatus())) {
                f.setStatus("REJECTED");
                f.setRespondedAt(LocalDateTime.now());
                friendshipRepository.save(f);
                System.out.println("DEBUG: Updated friendship ID " + f.getFriendshipId() + " to REJECTED");
            }
        }

        System.out.println("DEBUG: Friend request rejected successfully");
        return true;
    }
}