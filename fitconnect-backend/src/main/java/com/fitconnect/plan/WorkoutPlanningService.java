package com.fitconnect.plan;

import com.fitconnect.common.paging.PageDto;
import com.fitconnect.persistence.domain.dto.workoutplan.WorkoutPlanDto;
import com.fitconnect.persistence.domain.dto.workoutplan.WorkoutSessionDto;
import com.fitconnect.persistence.domain.dto.workoutplan.WorkoutExerciseInstanceDto;
import com.fitconnect.persistence.domain.dto.friendship.UserRecommendationDto;
import com.fitconnect.plan.dto.AIRecommendPlanRequest;
import com.fitconnect.plan.dto.AIRecommendFriendRequest;
import com.fitconnect.persistence.domain.dto.workoutplan.WorkoutPlanWithSessionsDto;
import com.fitconnect.persistence.domain.dto.workoutplan.WorkoutSessionWithExercisesDto;

import java.util.List;

public interface WorkoutPlanningService {

        // Get workout plans with pagination and filters
        PageDto<WorkoutPlanDto> getWorkoutPlans(Integer offset, Integer limit,
                        Integer difficulty, String type,
                        List<Integer> goalList, List<Integer> equipList,
                        List<String> ageGroupList);

        // Get workout sessions for a specific plan
        PageDto<WorkoutSessionDto> getWorkoutSessions(Long planId, Integer offset, Integer limit);

        // Get workout sessions with plan info
        WorkoutPlanWithSessionsDto getWorkoutSessionsWithPlan(Long planId, Integer offset, Integer limit);

        // Get exercises for a specific workout session
        PageDto<WorkoutExerciseInstanceDto> getWorkoutExercises(Long sessionId, Integer offset, Integer limit);

        // Get exercises with session info
        WorkoutSessionWithExercisesDto getWorkoutExercisesWithSession(Long sessionId, Integer offset, Integer limit);

        // Get AI recommended plans with pagination
        PageDto<WorkoutPlanDto> getAIRecommendedPlans(AIRecommendPlanRequest request, Integer offset, Integer limit);

        // Get AI recommended friends with pagination
        PageDto<UserRecommendationDto> getAIRecommendedFriends(AIRecommendFriendRequest request, Integer offset,
                        Integer limit);
}