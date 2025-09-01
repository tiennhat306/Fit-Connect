package com.fitconnect.plan;

import com.fitconnect.common.paging.PageDto;
import com.fitconnect.common.paging.PaginationDto;
import com.fitconnect.persistence.domain.dto.workoutplan.WorkoutPlanDto;
import com.fitconnect.persistence.domain.dto.friendship.UserRecommendationDto;
import com.fitconnect.persistence.domain.entity.WorkoutPlanEntity;
import com.fitconnect.persistence.domain.entity.UserEntity;
import com.fitconnect.persistence.repository.WorkoutPlanRepository;
import com.fitconnect.persistence.repository.UserRepository;
import com.fitconnect.mapper.WorkoutPlanMapper;
import com.fitconnect.mapper.UserRecommendationMapper;
import com.fitconnect.plan.dto.AIRecommendPlanRequest;
import com.fitconnect.plan.dto.AIRecommendPlanResponse;
import com.fitconnect.plan.dto.AIRecommendFriendRequest;
import com.fitconnect.plan.dto.AIRecommendFriendResponse;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.client.ResourceAccessException;
import com.fasterxml.jackson.databind.ObjectMapper;

import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
public class AIModuleServiceImpl implements AIModuleService {

    private final RestTemplate restTemplate;
    private final WorkoutPlanRepository workoutPlanRepository;
    private final UserRepository userRepository;
    private final WorkoutPlanMapper workoutPlanMapper;
    private final UserRecommendationMapper userRecommendationMapper;

    @Value("${ai.module.base-url:http://localhost:8082}")
    private String aiModuleBaseUrl;

    @Override
    public PageDto<WorkoutPlanDto> getRecommendedPlans(AIRecommendPlanRequest request, Integer offset, Integer limit) {
        try {
            // First, get recommended plan IDs from AI module
            List<Long> recommendedPlanIds = getRecommendedPlanIdsFromAI(request);

            if (recommendedPlanIds.isEmpty()) {
                return createEmptyPageDto();
            }

            // Create pageable for pagination
            Pageable pageable = PageRequest.of(offset / limit, limit);

            // Get workout plans by IDs with pagination
            Page<WorkoutPlanEntity> workoutPlanPage = workoutPlanRepository.findByIdInOrderByPlanId(
                    recommendedPlanIds, pageable);

            // Convert to DTOs
            List<WorkoutPlanDto> workoutPlanDtos = workoutPlanPage.getContent()
                    .stream()
                    .map(workoutPlanMapper::toWorkoutPlanDto)
                    .collect(Collectors.toList());

            // Create pagination info
            PaginationDto pagination = PaginationDto.builder()
                    .currentPage(workoutPlanPage.getNumber())
                    .itemsPerPage(workoutPlanPage.getSize())
                    .totalItems((int) workoutPlanPage.getTotalElements())
                    .totalPages(workoutPlanPage.getTotalPages())
                    .build();

            return new PageDto<>(workoutPlanDtos, pagination);

        } catch (Exception e) {
            log.error("Error getting AI recommended plans: {}", e.getMessage(), e);
            return createEmptyPageDto();
        }
    }

    @Override
    public PageDto<UserRecommendationDto> getRecommendedFriends(AIRecommendFriendRequest request) {
        try {
            // First, get recommended friend IDs from AI module
            List<Integer> recommendedFriendIds = getRecommendedFriendIdsFromAI(request);

            if (recommendedFriendIds.isEmpty()) {
                return createEmptyUserRecommendationPageDto();
            }

            // Get ALL users who are not friends with the current user (without pagination)
            Pageable allUsersPageable = PageRequest.of(0, Integer.MAX_VALUE);
            Page<UserEntity> allUsersPage = userRepository.findUsersNotFriendsWith(request.getUserId(),
                    allUsersPageable);

            // Filter to only include recommended users
            List<UserEntity> filteredUsers = allUsersPage.getContent().stream()
                    .filter(user -> recommendedFriendIds.contains(user.getId()))
                    .collect(Collectors.toList());

            // Apply limit if specified (for performance, not pagination)
            List<UserEntity> limitedUsers = request.getLimit() != null && request.getLimit() > 0
                    ? filteredUsers.stream().limit(request.getLimit()).collect(Collectors.toList())
                    : filteredUsers;

            // Convert to DTOs
            List<UserRecommendationDto> userRecommendationDtos = userRecommendationMapper
                    .toUserRecommendationDtoList(limitedUsers);

            // Create simple pagination info (always page 0, total items = actual returned
            // items)
            PaginationDto pagination = PaginationDto.builder()
                    .currentPage(0)
                    .itemsPerPage(limitedUsers.size())
                    .totalItems(limitedUsers.size())
                    .totalPages(1)
                    .build();

            return new PageDto<>(userRecommendationDtos, pagination);

        } catch (Exception e) {
            log.error("Error getting AI recommended friends: {}", e.getMessage(), e);
            return createEmptyUserRecommendationPageDto();
        }
    }

    private List<Long> getRecommendedPlanIdsFromAI(AIRecommendPlanRequest request) {
        try {
            String url = aiModuleBaseUrl + "/ai/recommend_plan";

            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            ObjectMapper objectMapper = new ObjectMapper();
            String payloadJson = objectMapper.writeValueAsString(request);
            HttpEntity<String> entity = new HttpEntity<>(payloadJson, headers);

            log.info("Calling AI module for plan recommendation: {}", url);

            // First try to get response as String to handle malformed JSON
            ResponseEntity<String> stringResponse = restTemplate.exchange(
                    url,
                    HttpMethod.POST,
                    entity,
                    String.class);

            log.info("AI module raw response: {}", stringResponse.getBody());

            if (stringResponse.getBody() != null) {
                try {
                    // Try to parse the JSON manually or use ObjectMapper
                    AIRecommendPlanResponse response = objectMapper.readValue(stringResponse.getBody(),
                            AIRecommendPlanResponse.class);

                    if (response.isSuccess()) {
                        log.info("AI module returned {} recommended plan IDs",
                                response.getPlanIds() != null ? response.getPlanIds().size() : 0);
                        return response.getPlanIds() != null ? response.getPlanIds() : Collections.emptyList();
                    } else {
                        log.warn("AI module returned unsuccessful response: {}", response.getMessage());
                        return Collections.emptyList();
                    }
                } catch (Exception parseException) {
                    log.error("Error parsing AI module response: {}", parseException.getMessage());
                    log.info("Falling back to basic workout plan retrieval");
                    return getFallbackPlanIds();
                }
            } else {
                log.warn("AI module returned null response");
                return Collections.emptyList();
            }

        } catch (ResourceAccessException e) {
            log.error("Failed to connect to AI module at {}: {}", aiModuleBaseUrl, e.getMessage());
            log.info("Falling back to basic workout plan retrieval");
            return getFallbackPlanIds();
        } catch (Exception e) {
            log.error("Error calling AI module for plan recommendation: {}", e.getMessage(), e);
            log.info("Falling back to basic workout plan retrieval");
            return getFallbackPlanIds();
        }
    }

    private List<Integer> getRecommendedFriendIdsFromAI(AIRecommendFriendRequest request) {
        try {
            String url = aiModuleBaseUrl + "/ai/recommend_friend";
            ObjectMapper objectMapper = new ObjectMapper();
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            String payloadJson = objectMapper.writeValueAsString(request);
            HttpEntity<String> entity = new HttpEntity<>(payloadJson, headers);

            log.info("Calling AI module for friend recommendation: {}", url);

            // First try to get response as String to handle malformed JSON
            ResponseEntity<String> stringResponse = restTemplate.exchange(
                    url,
                    HttpMethod.POST,
                    entity,
                    String.class);

            log.info("AI module raw response: {}", stringResponse.getBody());

            if (stringResponse.getBody() != null) {
                try {
                    // Try to parse the JSON manually or use ObjectMapper

                    AIRecommendFriendResponse response = objectMapper.readValue(stringResponse.getBody(),
                            AIRecommendFriendResponse.class);

                    if (response.isSuccess()) {
                        log.info("AI module returned {} recommended friend IDs",
                                response.getFriendIds() != null ? response.getFriendIds().size() : 0);
                        return response.getFriendIds() != null ? response.getFriendIds() : Collections.emptyList();
                    } else {
                        log.warn("AI module returned unsuccessful response: {}", response.getMessage());
                        return Collections.emptyList();
                    }
                } catch (Exception parseException) {
                    log.error("Error parsing AI module response: {}", parseException.getMessage());
                    log.info("Falling back to basic friend retrieval");
                    return getFallbackFriendIds(request.getUserId());
                }
            } else {
                log.warn("AI module returned null response");
                return Collections.emptyList();
            }

        } catch (org.springframework.web.client.HttpClientErrorException.NotFound e) {
            log.error("AI module endpoint not found (404): {}. This endpoint may not be implemented yet.",
                    e.getMessage());
            log.info("Falling back to basic friend retrieval");
            return getFallbackFriendIds(request.getUserId());
        } catch (ResourceAccessException e) {
            log.error("Failed to connect to AI module at {}: {}", aiModuleBaseUrl, e.getMessage());
            log.info("Falling back to basic friend retrieval");
            return getFallbackFriendIds(request.getUserId());
        } catch (Exception e) {
            log.error("Error calling AI module for friend recommendation: {}", e.getMessage(), e);
            log.info("Falling back to basic friend retrieval");
            return getFallbackFriendIds(request.getUserId());
        }
    }

    private List<Long> getFallbackPlanIds() {
        try {
            // Get some basic workout plans as fallback
            Pageable pageable = PageRequest.of(0, 10);
            Page<WorkoutPlanEntity> plans = workoutPlanRepository.findAll(pageable);
            return plans.getContent().stream()
                    .map(WorkoutPlanEntity::getPlanId)
                    .collect(Collectors.toList());
        } catch (Exception e) {
            log.error("Error getting fallback plan IDs: {}", e.getMessage());
            return Collections.emptyList();
        }
    }

    private List<Integer> getFallbackFriendIds(Integer userId) {
        try {
            // Get some basic users as fallback, excluding current user and friends
            Pageable pageable = PageRequest.of(0, 10);
            Page<UserEntity> users = userRepository.findUsersNotFriendsWith(userId, pageable);
            return users.getContent().stream()
                    .map(UserEntity::getId)
                    .collect(Collectors.toList());
        } catch (Exception e) {
            log.error("Error getting fallback friend IDs: {}", e.getMessage());
            return Collections.emptyList();
        }
    }

    private PageDto<WorkoutPlanDto> createEmptyPageDto() {
        return new PageDto<>(Collections.emptyList(), PaginationDto.builder()
                .currentPage(0)
                .itemsPerPage(0)
                .totalItems(0)
                .totalPages(0)
                .build());
    }

    private PageDto<UserRecommendationDto> createEmptyUserRecommendationPageDto() {
        return new PageDto<>(Collections.emptyList(), PaginationDto.builder()
                .currentPage(0)
                .itemsPerPage(0)
                .totalItems(0)
                .totalPages(0)
                .build());
    }
}