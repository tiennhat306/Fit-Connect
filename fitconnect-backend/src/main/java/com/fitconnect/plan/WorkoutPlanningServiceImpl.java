package com.fitconnect.plan;

import com.fitconnect.common.paging.PageDto;
import com.fitconnect.common.paging.PaginationDto;
import com.fitconnect.common.mapper.PageMapper;
import com.fitconnect.mapper.WorkoutPlanMapper;
import com.fitconnect.mapper.WorkoutSessionMapper;
import com.fitconnect.mapper.WorkoutExerciseInstanceMapper;
import com.fitconnect.persistence.domain.dto.workoutplan.WorkoutPlanDto;
import com.fitconnect.persistence.domain.dto.workoutplan.WorkoutSessionDto;
import com.fitconnect.persistence.domain.dto.workoutplan.WorkoutExerciseInstanceDto;
import com.fitconnect.persistence.domain.dto.friendship.FriendshipDto;
import com.fitconnect.persistence.domain.entity.WorkoutPlanEntity;
import com.fitconnect.persistence.domain.entity.WorkoutSessionEntity;
import com.fitconnect.persistence.domain.entity.WorkoutExerciseInstanceEntity;
import com.fitconnect.persistence.repository.WorkoutPlanRepository;
import com.fitconnect.persistence.repository.WorkoutSessionRepository;
import com.fitconnect.persistence.repository.WorkoutExerciseInstanceRepository;
import com.fitconnect.plan.dto.AIRecommendPlanRequest;
import com.fitconnect.plan.dto.AIRecommendFriendRequest;
import com.fitconnect.persistence.domain.dto.workoutplan.WorkoutPlanWithSessionsDto;
import com.fitconnect.persistence.domain.dto.workoutplan.WorkoutSessionWithExercisesDto;
import com.fitconnect.persistence.domain.dto.friendship.UserRecommendationDto;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class WorkoutPlanningServiceImpl implements WorkoutPlanningService {

        private final WorkoutPlanRepository workoutPlanRepository;
        private final WorkoutSessionRepository workoutSessionRepository;
        private final WorkoutExerciseInstanceRepository workoutExerciseInstanceRepository;
        private final WorkoutPlanMapper workoutPlanMapper;
        private final WorkoutSessionMapper workoutSessionMapper;
        private final WorkoutExerciseInstanceMapper workoutExerciseInstanceMapper;
        private final PageMapper pageMapper;
        private final AIModuleService aiModuleService;

        @Override
        public PageDto<WorkoutPlanDto> getWorkoutPlans(Integer offset, Integer limit,
                        Integer difficulty, String type,
                        List<Integer> goalList, List<Integer> equipList,
                        List<String> ageGroupList) {
                Pageable pageable = PageRequest.of(offset / limit, limit);

                // First get basic filtered results
                Page<WorkoutPlanEntity> workoutPlanPage = workoutPlanRepository.findByBasicFilters(
                                difficulty, type, pageable);

                // Filter by array fields in Java
                List<WorkoutPlanEntity> filteredPlans = workoutPlanPage.getContent().stream()
                                .filter(plan -> goalList == null || goalList.isEmpty() ||
                                                (plan.getGoalList() != null && plan.getGoalList().length > 0 &&
                                                                goalList.stream()
                                                                                .anyMatch(goal -> Arrays.asList(
                                                                                                plan.getGoalList())
                                                                                                .contains(goal))))
                                .filter(plan -> equipList == null || equipList.isEmpty() ||
                                                (plan.getEquipList() != null && plan.getEquipList().length > 0 &&
                                                                equipList.stream()
                                                                                .anyMatch(equip -> Arrays.asList(
                                                                                                plan.getEquipList())
                                                                                                .contains(equip))))
                                .filter(plan -> ageGroupList == null || ageGroupList.isEmpty() ||
                                                (plan.getAgeGroupList() != null && plan.getAgeGroupList().length > 0 &&
                                                                ageGroupList.stream().anyMatch(
                                                                                ageGroup -> Arrays.asList(
                                                                                                plan.getAgeGroupList())
                                                                                                .contains(ageGroup))))
                                .collect(Collectors.toList());

                // Convert to DTOs
                List<WorkoutPlanDto> workoutPlanDtos = filteredPlans.stream()
                                .map(workoutPlanMapper::toWorkoutPlanDto)
                                .collect(Collectors.toList());

                // Create custom PageDto
                return new PageDto<>(
                                workoutPlanDtos,
                                PaginationDto.builder()
                                                .currentPage(offset / limit + 1)
                                                .itemsPerPage(limit)
                                                .totalItems(filteredPlans.size())
                                                .totalPages((int) Math.ceil((double) filteredPlans.size() / limit))
                                                .build());
        }

        @Override
        public PageDto<WorkoutSessionDto> getWorkoutSessions(Long planId, Integer offset, Integer limit) {
                Pageable pageable = PageRequest.of(offset / limit, limit);

                Page<WorkoutSessionEntity> workoutSessionPage = workoutSessionRepository.findByPlanIdOrdered(planId,
                                pageable);

                Page<WorkoutSessionDto> workoutSessionDtoPage = workoutSessionPage
                                .map(workoutSessionMapper::toWorkoutSessionDto);

                // Tính toán totalExerciseCount cho từng session
                workoutSessionDtoPage.getContent().forEach(sessionDto -> {
                        Long sessionId = sessionDto.getWorkoutSessionId();
                        long exerciseCount = workoutExerciseInstanceRepository
                                        .countByWorkoutSessionWorkoutSessionId(sessionId);
                        sessionDto.setTotalExerciseCount((int) exerciseCount);
                });

                return pageMapper.toPageDto(workoutSessionDtoPage);
        }

        @Override
        public PageDto<WorkoutExerciseInstanceDto> getWorkoutExercises(Long sessionId, Integer offset, Integer limit) {
                Pageable pageable = PageRequest.of(offset / limit, limit);

                Page<WorkoutExerciseInstanceEntity> exercisePage = workoutExerciseInstanceRepository
                                .findBySessionIdOrdered(sessionId, pageable);

                Page<WorkoutExerciseInstanceDto> exerciseDtoPage = exercisePage
                                .map(workoutExerciseInstanceMapper::toWorkoutExerciseInstanceDto);

                return pageMapper.toPageDto(exerciseDtoPage);
        }

        @Override
        public PageDto<WorkoutPlanDto> getAIRecommendedPlans(AIRecommendPlanRequest request, Integer offset,
                        Integer limit) {
                return aiModuleService.getRecommendedPlans(request, offset, limit);
        }

        @Override
        public PageDto<UserRecommendationDto> getAIRecommendedFriends(AIRecommendFriendRequest request, Integer offset,
                        Integer limit) {
                return aiModuleService.getRecommendedFriends(request);
        }

        @Override
        public WorkoutPlanWithSessionsDto getWorkoutSessionsWithPlan(Long planId, Integer offset, Integer limit) {
                // Lấy thông tin plan
                WorkoutPlanEntity planEntity = workoutPlanRepository.findById(planId)
                                .orElseThrow(() -> new RuntimeException("Workout plan not found"));
                WorkoutPlanDto planDto = workoutPlanMapper.toWorkoutPlanDto(planEntity);

                // Lấy danh sách session
                Pageable pageable = PageRequest.of(offset / limit, limit);
                Page<WorkoutSessionEntity> workoutSessionPage = workoutSessionRepository.findByPlanIdOrdered(planId,
                                pageable);
                List<WorkoutSessionDto> sessionDtos = workoutSessionPage.getContent().stream()
                                .map(workoutSessionMapper::toWorkoutSessionDto)
                                .collect(Collectors.toList());

                // Tính toán totalExerciseCount cho từng session
                for (WorkoutSessionDto sessionDto : sessionDtos) {
                        Long sessionId = sessionDto.getWorkoutSessionId();
                        long exerciseCount = workoutExerciseInstanceRepository
                                        .countByWorkoutSessionWorkoutSessionId(sessionId);
                        sessionDto.setTotalExerciseCount((int) exerciseCount);
                }

                return new WorkoutPlanWithSessionsDto(planDto, sessionDtos);
        }

        @Override
        public WorkoutSessionWithExercisesDto getWorkoutExercisesWithSession(Long sessionId, Integer offset,
                        Integer limit) {
                // Lấy thông tin session
                WorkoutSessionEntity sessionEntity = workoutSessionRepository.findById(sessionId)
                                .orElseThrow(() -> new RuntimeException("Workout session not found"));
                WorkoutSessionDto sessionDto = workoutSessionMapper.toWorkoutSessionDto(sessionEntity);

                // Lấy danh sách exercises
                Pageable pageable = PageRequest.of(offset / limit, limit);
                Page<WorkoutExerciseInstanceEntity> exercisePage = workoutExerciseInstanceRepository
                                .findBySessionIdOrdered(sessionId, pageable);
                List<WorkoutExerciseInstanceDto> exerciseDtos = exercisePage.getContent().stream()
                                .map(workoutExerciseInstanceMapper::toWorkoutExerciseInstanceDto)
                                .collect(Collectors.toList());

                // Tính toán totalExerciseCount từ tổng số exercises trong session
                long totalExerciseCount = workoutExerciseInstanceRepository
                                .countByWorkoutSessionWorkoutSessionId(sessionId);
                sessionDto.setTotalExerciseCount((int) totalExerciseCount);

                return new WorkoutSessionWithExercisesDto(sessionDto, exerciseDtos);
        }
}