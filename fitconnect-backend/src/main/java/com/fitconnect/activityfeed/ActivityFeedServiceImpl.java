package com.fitconnect.activityfeed;

import com.fitconnect.common.paging.PageDto;
import com.fitconnect.common.paging.PaginationDto;
import com.fitconnect.mapper.ActivityFeedMapper;
import com.fitconnect.persistence.domain.dto.activityfeed.ActivityFeedDto;
import com.fitconnect.persistence.domain.entity.ActivityFeedEntity;
import com.fitconnect.persistence.domain.entity.FriendshipEntity;
import com.fitconnect.persistence.domain.entity.WorkoutPlanEntity;
import com.fitconnect.persistence.domain.entity.WorkoutSessionEntity;
import com.fitconnect.persistence.repository.ActivityFeedRepository;
import com.fitconnect.persistence.repository.FriendshipRepository;
import com.fitconnect.persistence.repository.WorkoutPlanRepository;
import com.fitconnect.persistence.repository.WorkoutSessionRepository;
import com.fitconnect.persistence.repository.ActivityFeedLikesRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class ActivityFeedServiceImpl implements ActivityFeedService {

        private final ActivityFeedRepository activityFeedRepository;
        private final FriendshipRepository friendshipRepository;
        private final ActivityFeedMapper activityFeedMapper;
        private final WorkoutPlanRepository workoutPlanRepository;
        private final WorkoutSessionRepository workoutSessionRepository;
        private final ActivityFeedLikesRepository activityFeedLikesRepository;
        private final ActivityFeedLikesService activityFeedLikesService;

        @Override
        public PageDto<ActivityFeedDto> getActivityFeed(Integer userId, Integer offset, Integer limit) {
                System.out.println("Fetching activity feed for user: " + userId + ", offset: " + offset + ", limit: "
                                + limit);
                // Get user's friends
                List<Integer> friendIds = getFriendIdsByUserId(userId);
                friendIds.add(userId); // Include user's own activities

                // Create pageable
                Pageable pageable = PageRequest.of(offset / limit, limit, Sort.by("createdAt").descending());

                // Get activity feed for user and friends
                Page<ActivityFeedEntity> activityFeedPage = activityFeedRepository.findByUserIdsOrderByCreatedAtDesc(
                                friendIds,
                                pageable);

                // Convert to DTOs with additional information and filter out rest day sessions
                List<ActivityFeedDto> activityFeedDtos = activityFeedPage.getContent()
                                .stream()
                                .map(activityFeed -> convertToActivityFeedDtoWithDetails(activityFeed, userId))
                                .filter(dto -> dto != null) // Filter out null (rest day sessions)
                                .collect(Collectors.toList());

                // Create pagination info
                PaginationDto pagination = PaginationDto.builder()
                                .currentPage(activityFeedPage.getNumber())
                                .itemsPerPage(activityFeedPage.getSize())
                                .totalItems((int) activityFeedPage.getTotalElements())
                                .totalPages(activityFeedPage.getTotalPages())
                                .build();

                return new PageDto<>(activityFeedDtos, pagination);
        }

        @Override
        public PageDto<ActivityFeedDto> getPersonalActivityFeed(Integer userId, Integer offset, Integer limit) {
                // Create pageable
                Pageable pageable = PageRequest.of(offset / limit, limit, Sort.by("createdAt").descending());

                // Get personal activity feed
                Page<ActivityFeedEntity> activityFeedPage = activityFeedRepository.findByUserIdOrderByCreatedAtDesc(
                                userId,
                                pageable);

                // Convert to DTOs with additional information and filter out rest day sessions
                List<ActivityFeedDto> activityFeedDtos = activityFeedPage.getContent()
                                .stream()
                                .map(activityFeed -> convertToActivityFeedDtoWithDetails(activityFeed, userId))
                                .filter(dto -> dto != null) // Filter out null (rest day sessions)
                                .collect(Collectors.toList());

                // Create pagination info
                PaginationDto pagination = PaginationDto.builder()
                                .currentPage(activityFeedPage.getNumber())
                                .itemsPerPage(activityFeedPage.getSize())
                                .totalItems((int) activityFeedPage.getTotalElements())
                                .totalPages(activityFeedPage.getTotalPages())
                                .build();

                return new PageDto<>(activityFeedDtos, pagination);
        }

        private ActivityFeedDto convertToActivityFeedDtoWithDetails(ActivityFeedEntity activityFeed,
                        Integer currentUserId) {
                ActivityFeedDto dto = activityFeedMapper.toActivityFeedDto(activityFeed);

                // Add like information
                dto.setIsUserLiked(activityFeedLikesRepository.existsByActivityFeed_ActivityIdAndUser_Id(
                                activityFeed.getActivityId(), currentUserId));

                // Get accurate like count (this will also sync if needed)
                Long likeCount = activityFeedLikesService.getLikesCount(activityFeed.getActivityId());
                dto.setLikeCount(likeCount.intValue());

                // Add additional information based on activity type
                if ("PROGRAM_COMPLETED".equals(activityFeed.getActivityType())) {
                        addProgramDetails(dto, activityFeed.getRelatedItemId());
                } else if ("SESSION_COMPLETED".equals(activityFeed.getActivityType())) {
                        // Check if it's a rest day session, if so return null to filter out
                        if (!addSessionDetails(dto, activityFeed.getRelatedItemId())) {
                                return null; // This will be filtered out
                        }
                }

                return dto;
        }

        private void addProgramDetails(ActivityFeedDto dto, Integer planId) {
                if (planId != null) {
                        workoutPlanRepository.findById(planId.longValue()).ifPresent(plan -> {
                                dto.setProgramName(plan.getName());
                                dto.setProgramCoverImgUrl(plan.getCoverImgUrl());
                        });
                }
        }

        private boolean addSessionDetails(ActivityFeedDto dto, Integer sessionId) {
                if (sessionId != null) {
                        return workoutSessionRepository.findById(sessionId.longValue())
                                        .map(session -> {
                                                // Check if it's a rest day, if so return false to filter out
                                                if (session.getIsRestDay() != null && session.getIsRestDay()) {
                                                        return false;
                                                }

                                                dto.setSessionName(session.getWorkoutName());
                                                dto.setSessionWeekNumber(session.getWeekNumber());
                                                dto.setSessionDayOfWeek(session.getDayOfWeek());

                                                // For session completed, also add program details
                                                if (session.getWorkoutPlan() != null) {
                                                        dto.setProgramName(session.getWorkoutPlan().getName());
                                                        dto.setProgramCoverImgUrl(
                                                                        session.getWorkoutPlan().getCoverImgUrl());
                                                }

                                                return true;
                                        })
                                        .orElse(true); // If session not found, don't filter out
                }
                return true;
        }

        private List<Integer> getFriendIdsByUserId(Integer userId) {
                // Get all accepted friendships for the user
                Page<FriendshipEntity> friendships = friendshipRepository.findAcceptedFriendshipsByUserId(userId,
                                PageRequest.of(0, 1000));

                return friendships.getContent().stream()
                                .map(friendship -> {
                                        if (friendship.getUser1().getId().equals(userId)) {
                                                return friendship.getUser2().getId();
                                        } else {
                                                return friendship.getUser1().getId();
                                        }
                                })
                                .collect(Collectors.toList());
        }
}