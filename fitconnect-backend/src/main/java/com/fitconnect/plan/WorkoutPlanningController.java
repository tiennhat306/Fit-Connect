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
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/workout-plans")
@RequiredArgsConstructor
public class WorkoutPlanningController {
    private final WorkoutPlanningService workoutPlanningService;

    @GetMapping("")
    public PageDto<WorkoutPlanDto> getWorkoutPlans(
            @RequestParam(defaultValue = "0") Integer offset,
            @RequestParam(defaultValue = "10") Integer limit,
            @RequestParam(required = false) Integer difficulty,
            @RequestParam(required = false) String type,
            @RequestParam(required = false) List<Integer> goalList,
            @RequestParam(required = false) List<Integer> equipList,
            @RequestParam(required = false) List<String> ageGroupList) {
        return workoutPlanningService.getWorkoutPlans(offset, limit, difficulty, type, goalList, equipList,
                ageGroupList);
    }

    @GetMapping("/{planId}/sessions")
    public PageDto<WorkoutSessionDto> getWorkoutSessions(
            @PathVariable Long planId,
            @RequestParam(defaultValue = "0") Integer offset,
            @RequestParam(defaultValue = "10") Integer limit) {
        return workoutPlanningService.getWorkoutSessions(planId, offset, limit);
    }

    @GetMapping("/{planId}/sessions-with-plan")
    public WorkoutPlanWithSessionsDto getWorkoutSessionsWithPlan(
            @PathVariable Long planId,
            @RequestParam(defaultValue = "0") Integer offset,
            @RequestParam(defaultValue = "10") Integer limit) {
        return workoutPlanningService.getWorkoutSessionsWithPlan(planId, offset, limit);
    }

    @GetMapping("/sessions/{sessionId}/exercises")
    public PageDto<WorkoutExerciseInstanceDto> getWorkoutExercises(
            @PathVariable Long sessionId,
            @RequestParam(defaultValue = "0") Integer offset,
            @RequestParam(defaultValue = "10") Integer limit) {
        return workoutPlanningService.getWorkoutExercises(sessionId, offset, limit);
    }

    @GetMapping("/sessions/{sessionId}/exercises-with-session")
    public WorkoutSessionWithExercisesDto getWorkoutExercisesWithSession(
            @PathVariable Long sessionId,
            @RequestParam(defaultValue = "0") Integer offset,
            @RequestParam(defaultValue = "10") Integer limit) {
        return workoutPlanningService.getWorkoutExercisesWithSession(sessionId, offset, limit);
    }

    @PostMapping("/ai-recommend")
    public PageDto<WorkoutPlanDto> getAIRecommendedPlans(
            @RequestBody AIRecommendPlanRequest request,
            @RequestParam(defaultValue = "0") Integer offset,
            @RequestParam(defaultValue = "10") Integer limit) {
        return workoutPlanningService.getAIRecommendedPlans(request, offset, limit);
    }

    @PostMapping("/ai-recommend-friends")
    public PageDto<UserRecommendationDto> getAIRecommendedFriends(
            @RequestBody AIRecommendFriendRequest request,
            @RequestParam(defaultValue = "0") Integer offset,
            @RequestParam(defaultValue = "10") Integer limit) {
        return workoutPlanningService.getAIRecommendedFriends(request, offset, limit);
    }
}