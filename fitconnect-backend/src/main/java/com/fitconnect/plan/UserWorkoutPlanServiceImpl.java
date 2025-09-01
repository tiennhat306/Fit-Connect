package com.fitconnect.plan;

import com.fitconnect.common.mapper.PageMapper;
import com.fitconnect.common.paging.PageDto;
import com.fitconnect.common.paging.PaginationDto;
import com.fitconnect.persistence.domain.dto.workoutplan.UserWorkoutPlanDto;
import com.fitconnect.persistence.domain.dto.workoutplan.UserWorkoutSessionDto;
import com.fitconnect.persistence.domain.dto.workoutplan.UserWorkoutExerciseInstanceDto;
import com.fitconnect.persistence.domain.entity.*;
import com.fitconnect.persistence.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class UserWorkoutPlanServiceImpl implements UserWorkoutPlanService {

        private final UserWorkoutPlanRepository userWorkoutPlanRepository;
        private final UserWorkoutSessionRepository userWorkoutSessionRepository;
        private final UserWorkoutExerciseInstanceRepository userWorkoutExerciseInstanceRepository;
        private final WorkoutPlanRepository workoutPlanRepository;
        private final WorkoutSessionRepository workoutSessionRepository;
        private final WorkoutExerciseInstanceRepository workoutExerciseInstanceRepository;
        private final UserRepository userRepository;
        private final ActivityFeedRepository activityFeedRepository;
        private final PageMapper pageMapper;

        @Override
        @Transactional
        public boolean addWorkoutPlanToMyPlans(Integer userId, Long planId) {
                // Check if user exists
                UserEntity user = userRepository.findById(userId)
                                .orElseThrow(() -> new RuntimeException("User not found"));

                // Check if plan exists
                WorkoutPlanEntity plan = workoutPlanRepository.findById(planId)
                                .orElseThrow(() -> new RuntimeException("Workout plan not found"));

                // Check if already added
                if (userWorkoutPlanRepository.countByUserIdAndPlanId(userId, planId) > 0) {
                        return false; // Already added
                }

                // Create user workout plan
                UserWorkoutPlanEntity userWorkoutPlan = new UserWorkoutPlanEntity();
                userWorkoutPlan.setUser(user);
                userWorkoutPlan.setWorkoutPlan(plan);
                userWorkoutPlan.setIsActive(true);

                userWorkoutPlanRepository.save(userWorkoutPlan);

                // Create user workout sessions for all sessions in the plan
                List<WorkoutSessionEntity> sessions = workoutSessionRepository
                                .findByPlanId(planId, PageRequest.of(0, 1000))
                                .getContent();
                for (WorkoutSessionEntity session : sessions) {
                        UserWorkoutSessionEntity userSession = new UserWorkoutSessionEntity();
                        userSession.setUser(user);
                        userSession.setWorkoutSession(session);
                        userSession.setUserWorkoutPlan(userWorkoutPlan);
                        userSession.setIsFinished(false);

                        userWorkoutSessionRepository.save(userSession);

                        // Create user workout exercise instances for all exercises in the session
                        List<WorkoutExerciseInstanceEntity> exercises = workoutExerciseInstanceRepository
                                        .findBySessionIdOrdered(session.getWorkoutSessionId(), PageRequest.of(0, 1000))
                                        .getContent();
                        for (WorkoutExerciseInstanceEntity exercise : exercises) {
                                UserWorkoutExerciseInstanceEntity userExercise = new UserWorkoutExerciseInstanceEntity();
                                userExercise.setUser(user);
                                userExercise.setWorkoutExerciseInstance(exercise);
                                userExercise.setUserWorkoutSession(userSession);
                                userExercise.setIsFinished(false);

                                userWorkoutExerciseInstanceRepository.save(userExercise);
                        }
                }

                return true;
        }

        @Override
        public PageDto<UserWorkoutPlanDto> getMyWorkoutPlans(Integer userId, Integer offset, Integer limit) {
                Pageable pageable = PageRequest.of(offset / limit, limit, Sort.by("userWorkoutPlanId").ascending());

                // Get all user workout plans (both active and completed)
                Page<UserWorkoutPlanEntity> userWorkoutPlanPage = userWorkoutPlanRepository.findByUserId(
                                userId,
                                pageable);

                List<UserWorkoutPlanDto> userWorkoutPlanDtos = userWorkoutPlanPage.getContent().stream()
                                .map(this::convertToUserWorkoutPlanDto)
                                .collect(Collectors.toList());

                PaginationDto pagination = PaginationDto.builder()
                                .currentPage(userWorkoutPlanPage.getNumber())
                                .itemsPerPage(userWorkoutPlanPage.getSize())
                                .totalItems((int) userWorkoutPlanPage.getTotalElements())
                                .totalPages(userWorkoutPlanPage.getTotalPages())
                                .build();

                return new PageDto<>(userWorkoutPlanDtos, pagination);
        }

        @Override
        public PageDto<UserWorkoutSessionDto> getMyWorkoutSessions(Integer userId, Long userWorkoutPlanId,
                        Integer offset,
                        Integer limit) {
                Pageable pageable = PageRequest.of(offset / limit, limit, Sort.by("userWorkoutSessionId").ascending());

                Page<UserWorkoutSessionEntity> userWorkoutSessionPage = userWorkoutSessionRepository
                                .findByUserWorkoutPlanId(userWorkoutPlanId, pageable);

                List<UserWorkoutSessionDto> userWorkoutSessionDtos = userWorkoutSessionPage.getContent().stream()
                                .map(this::convertToUserWorkoutSessionDto)
                                .collect(Collectors.toList());

                PaginationDto pagination = PaginationDto.builder()
                                .currentPage(userWorkoutSessionPage.getNumber())
                                .itemsPerPage(userWorkoutSessionPage.getSize())
                                .totalItems((int) userWorkoutSessionPage.getTotalElements())
                                .totalPages(userWorkoutSessionPage.getTotalPages())
                                .build();

                return new PageDto<>(userWorkoutSessionDtos, pagination);
        }

        @Override
        public PageDto<UserWorkoutExerciseInstanceDto> getMyWorkoutExercises(Integer userId, Long userWorkoutSessionId,
                        Integer offset, Integer limit) {
                Pageable pageable = PageRequest.of(offset / limit, limit,
                                Sort.by("userWorkoutExerciseInstanceId").ascending());

                Page<UserWorkoutExerciseInstanceEntity> userWorkoutExerciseInstancePage = userWorkoutExerciseInstanceRepository
                                .findByUserWorkoutSessionId(userWorkoutSessionId, pageable);

                List<UserWorkoutExerciseInstanceDto> userWorkoutExerciseInstanceDtos = userWorkoutExerciseInstancePage
                                .getContent().stream()
                                .map(this::convertToUserWorkoutExerciseInstanceDto)
                                .collect(Collectors.toList());

                PaginationDto pagination = PaginationDto.builder()
                                .currentPage(userWorkoutExerciseInstancePage.getNumber())
                                .itemsPerPage(userWorkoutExerciseInstancePage.getSize())
                                .totalItems((int) userWorkoutExerciseInstancePage.getTotalElements())
                                .totalPages(userWorkoutExerciseInstancePage.getTotalPages())
                                .build();

                return new PageDto<>(userWorkoutExerciseInstanceDtos, pagination);
        }

        @Override
        @Transactional
        public boolean completeExerciseInstance(Integer userId, Long userWorkoutExerciseInstanceId, Integer actualSets,
                        Integer actualReps, Integer actualDurationSeconds, String notes) {
                UserWorkoutExerciseInstanceEntity userExercise = userWorkoutExerciseInstanceRepository
                                .findById(userWorkoutExerciseInstanceId)
                                .orElseThrow(() -> new RuntimeException("User workout exercise instance not found"));

                // Check if user owns this exercise
                if (!userExercise.getUser().getId().equals(userId)) {
                        return false;
                }

                // Mark as finished
                userExercise.setIsFinished(true);
                userExercise.setCompletedAt(LocalDateTime.now());
                userExercise.setActualSets(actualSets);
                userExercise.setActualReps(actualReps);
                userExercise.setActualDurationSeconds(actualDurationSeconds);
                userExercise.setNotes(notes);

                userWorkoutExerciseInstanceRepository.save(userExercise);

                // Check if all exercises in the session are completed
                checkAndCompleteSession(userExercise.getUserWorkoutSession());

                return true;
        }

        private void checkAndCompleteSession(UserWorkoutSessionEntity userSession) {
                List<UserWorkoutExerciseInstanceEntity> exercises = userWorkoutExerciseInstanceRepository
                                .findByUserWorkoutSessionId(userSession.getUserWorkoutSessionId(),
                                                PageRequest.of(0, 1000))
                                .getContent();
                boolean allCompleted = exercises.stream().allMatch(UserWorkoutExerciseInstanceEntity::getIsFinished);

                if (allCompleted && !userSession.getIsFinished()) {
                        userSession.setIsFinished(true);
                        userSession.setFinishedAt(LocalDateTime.now());
                        userWorkoutSessionRepository.save(userSession);

                        // Create activity feed for session completion
                        createActivityFeed(userSession.getUser().getId(), "SESSION_COMPLETED",
                                        userSession.getWorkoutSession().getWorkoutSessionId(),
                                        " finished their training session");

                        // Check if all sessions in the plan are completed
                        checkAndCompletePlan(userSession.getUserWorkoutPlan());
                }
        }

        private void checkAndCompletePlan(UserWorkoutPlanEntity userWorkoutPlan) {
                List<UserWorkoutSessionEntity> sessions = userWorkoutSessionRepository
                                .findByUserWorkoutPlanId(userWorkoutPlan.getUserWorkoutPlanId(),
                                                PageRequest.of(0, 1000))
                                .getContent();
                boolean allCompleted = sessions.stream().allMatch(UserWorkoutSessionEntity::getIsFinished);

                if (allCompleted && userWorkoutPlan.getIsActive()) {
                        // Don't set isActive to false anymore, just create activity feed
                        // The plan will be shown as finished based on isFinished field in DTO
                        userWorkoutPlanRepository.save(userWorkoutPlan);

                        // Create activity feed for program completion
                        createActivityFeed(userWorkoutPlan.getUser().getId(), "PROGRAM_COMPLETED",
                                        userWorkoutPlan.getWorkoutPlan().getPlanId(),
                                        " successfully completed a training program");
                }
        }

        private void createActivityFeed(Integer userId, String activityType, Long relatedItemId, String message) {
                ActivityFeedEntity activityFeed = new ActivityFeedEntity();
                activityFeed.setUser(userRepository.findById(userId).orElse(null));
                activityFeed.setActivityType(activityType);
                activityFeed.setRelatedItemId(relatedItemId.intValue());
                activityFeed.setMessage(message);
                activityFeed.setCreatedAt(LocalDateTime.now());

                activityFeedRepository.save(activityFeed);
        }

        private UserWorkoutPlanDto convertToUserWorkoutPlanDto(UserWorkoutPlanEntity entity) {
                UserWorkoutPlanDto dto = new UserWorkoutPlanDto();
                dto.setUserWorkoutPlanId(entity.getUserWorkoutPlanId());
                dto.setPlanId(entity.getWorkoutPlan().getPlanId());
                dto.setPlanName(entity.getWorkoutPlan().getName());
                dto.setPlanDescription(entity.getWorkoutPlan().getDescription());
                dto.setCoverImgUrl(entity.getWorkoutPlan().getCoverImgUrl());
                dto.setType(entity.getWorkoutPlan().getType());
                dto.setAgeGroupList(entity.getWorkoutPlan().getAgeGroupList() != null
                                ? Arrays.asList(entity.getWorkoutPlan().getAgeGroupList())
                                : null);
                dto.setAddedAt(
                                entity.getAddedAt() != null
                                                ? entity.getAddedAt().format(DateTimeFormatter.ISO_LOCAL_DATE_TIME)
                                                : null);
                dto.setIsActive(entity.getIsActive());

                // Calculate progress
                List<UserWorkoutSessionEntity> allSessions = userWorkoutSessionRepository
                                .findByUserWorkoutPlanId(entity.getUserWorkoutPlanId(), PageRequest.of(0, 1000))
                                .getContent();
                List<UserWorkoutSessionEntity> completedSessions = userWorkoutSessionRepository
                                .findCompletedSessionsByUserWorkoutPlanId(entity.getUserWorkoutPlanId());

                dto.setTotalSessions(allSessions.size());
                dto.setCompletedSessions(completedSessions.size());

                // Calculate isFinished - plan is finished when all sessions are completed
                boolean isFinished = allSessions.size() > 0 && allSessions.size() == completedSessions.size();
                dto.setIsFinished(isFinished);

                int totalExercises = 0;
                int completedExercises = 0;
                for (UserWorkoutSessionEntity session : allSessions) {
                        List<UserWorkoutExerciseInstanceEntity> exercises = userWorkoutExerciseInstanceRepository
                                        .findByUserWorkoutSessionId(session.getUserWorkoutSessionId(),
                                                        PageRequest.of(0, 1000))
                                        .getContent();
                        totalExercises += exercises.size();
                        completedExercises += exercises.stream().mapToInt(ex -> ex.getIsFinished() ? 1 : 0).sum();
                }

                dto.setTotalExercises(totalExercises);
                dto.setCompletedExercises(completedExercises);

                return dto;
        }

        private UserWorkoutSessionDto convertToUserWorkoutSessionDto(UserWorkoutSessionEntity entity) {
                UserWorkoutSessionDto dto = new UserWorkoutSessionDto();
                dto.setUserWorkoutSessionId(entity.getUserWorkoutSessionId());
                dto.setWorkoutSessionId(entity.getWorkoutSession().getWorkoutSessionId());
                dto.setWorkoutName(entity.getWorkoutSession().getWorkoutName());
                dto.setGoals(entity.getWorkoutSession().getGoals());
                dto.setWeekNumber(entity.getWorkoutSession().getWeekNumber());
                dto.setDayOfWeek(entity.getWorkoutSession().getDayOfWeek());
                dto.setIsRestDay(entity.getWorkoutSession().getIsRestDay());
                dto.setTotalTimeMinutes(entity.getWorkoutSession().getTotalTimeMinutes());
                dto.setTotalTimeUnit(entity.getWorkoutSession().getTotalTimeUnit());
                dto.setWorkoutTags(entity.getWorkoutSession().getWorkoutTags());
                dto.setTotalExerciseCount(entity.getWorkoutSession().getTotalExerciseCount());
                dto.setIsFinished(entity.getIsFinished());
                dto.setFinishedAt(
                                entity.getFinishedAt() != null
                                                ? entity.getFinishedAt().format(DateTimeFormatter.ISO_LOCAL_DATE_TIME)
                                                : null);

                // Calculate completed exercises
                List<UserWorkoutExerciseInstanceEntity> exercises = userWorkoutExerciseInstanceRepository
                                .findByUserWorkoutSessionId(entity.getUserWorkoutSessionId(), PageRequest.of(0, 1000))
                                .getContent();
                dto.setCompletedExerciseCount(
                                (int) exercises.stream().filter(UserWorkoutExerciseInstanceEntity::getIsFinished)
                                                .count());

                return dto;
        }

        private UserWorkoutExerciseInstanceDto convertToUserWorkoutExerciseInstanceDto(
                        UserWorkoutExerciseInstanceEntity entity) {
                UserWorkoutExerciseInstanceDto dto = new UserWorkoutExerciseInstanceDto();
                dto.setUserWorkoutExerciseInstanceId(entity.getUserWorkoutExerciseInstanceId());
                dto.setWorkoutExerciseInstanceId(entity.getWorkoutExerciseInstance().getWorkoutExerciseInstanceId());
                dto.setExerciseId(entity.getWorkoutExerciseInstance().getExercise().getExerciseId());
                dto.setExerciseName(entity.getWorkoutExerciseInstance().getExercise().getName());
                dto.setExerciseInstruction(entity.getWorkoutExerciseInstance().getExercise().getInstruction());
                dto.setImgMale(entity.getWorkoutExerciseInstance().getExercise().getImgMale());
                dto.setImgFemale(entity.getWorkoutExerciseInstance().getExercise().getImgFemale());
                dto.setTitle(entity.getWorkoutExerciseInstance().getTitle());
                dto.setPosition(entity.getWorkoutExerciseInstance().getPosition());
                dto.setSetsVal(entity.getWorkoutExerciseInstance().getSetsVal());
                dto.setRepsVal(entity.getWorkoutExerciseInstance().getRepsVal());
                dto.setSecsVal(entity.getWorkoutExerciseInstance().getSecsVal());
                dto.setMinVal(entity.getWorkoutExerciseInstance().getMinVal());
                dto.setBreathsVal(entity.getWorkoutExerciseInstance().getBreathsVal());
                dto.setMiVal(entity.getWorkoutExerciseInstance().getMiVal());
                dto.setKmVal(entity.getWorkoutExerciseInstance().getKmVal());
                dto.setLbsVal(entity.getWorkoutExerciseInstance().getLbsVal());
                dto.setKgVal(entity.getWorkoutExerciseInstance().getKgVal());
                dto.setSecRest(entity.getWorkoutExerciseInstance().getSecRest());
                dto.setMinRest(entity.getWorkoutExerciseInstance().getMinRest());
                dto.setWorkoutRestDuration(entity.getWorkoutExerciseInstance().getWorkoutRestDuration());
                dto.setIsFinished(entity.getIsFinished());
                dto.setCompletedAt(
                                entity.getCompletedAt() != null
                                                ? entity.getCompletedAt().format(DateTimeFormatter.ISO_LOCAL_DATE_TIME)
                                                : null);
                dto.setActualSets(entity.getActualSets());
                dto.setActualReps(entity.getActualReps());
                dto.setActualDurationSeconds(entity.getActualDurationSeconds());
                dto.setNotes(entity.getNotes());

                return dto;
        }
}