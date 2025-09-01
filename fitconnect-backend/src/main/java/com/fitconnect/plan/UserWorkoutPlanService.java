package com.fitconnect.plan;

import com.fitconnect.common.paging.PageDto;
import com.fitconnect.persistence.domain.dto.workoutplan.UserWorkoutPlanDto;
import com.fitconnect.persistence.domain.dto.workoutplan.UserWorkoutSessionDto;
import com.fitconnect.persistence.domain.dto.workoutplan.UserWorkoutExerciseInstanceDto;

public interface UserWorkoutPlanService {

        // Add workout plan to user's plans
        boolean addWorkoutPlanToMyPlans(Integer userId, Long planId);

        // Get user's workout plans
        PageDto<UserWorkoutPlanDto> getMyWorkoutPlans(Integer userId, Integer offset, Integer limit);

        // Get workout sessions for a user's plan
        PageDto<UserWorkoutSessionDto> getMyWorkoutSessions(Integer userId, Long userWorkoutPlanId, Integer offset,
                        Integer limit);

        // Get exercise instances for a user's session
        PageDto<UserWorkoutExerciseInstanceDto> getMyWorkoutExercises(Integer userId, Long userWorkoutSessionId,
                        Integer offset, Integer limit);

        // Complete an exercise instance
        boolean completeExerciseInstance(Integer userId, Long userWorkoutExerciseInstanceId, Integer actualSets,
                        Integer actualReps, Integer actualDurationSeconds, String notes);
}