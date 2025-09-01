package com.fitconnect.plan;

import com.fitconnect.common.paging.PageDto;
import com.fitconnect.common.utils.RequestUtils;
import com.fitconnect.persistence.domain.dto.workoutplan.UserWorkoutPlanDto;
import com.fitconnect.persistence.domain.dto.workoutplan.UserWorkoutSessionDto;
import com.fitconnect.persistence.domain.dto.workoutplan.UserWorkoutExerciseInstanceDto;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/my-workout-plans")
@RequiredArgsConstructor
public class UserWorkoutPlanController {
    private final UserWorkoutPlanService userWorkoutPlanService;
    private final RequestUtils requestUtils;

    @PostMapping("/add")
    public ResponseEntity<Boolean> addWorkoutPlanToMyPlans(@RequestParam Long planId) {
        Integer userId = requestUtils.getUserIdCurrentRequest();
        boolean result = userWorkoutPlanService.addWorkoutPlanToMyPlans(userId, planId);
        return ResponseEntity.ok(result);
    }

    @GetMapping("")
    public PageDto<UserWorkoutPlanDto> getMyWorkoutPlans(
            @RequestParam(defaultValue = "0") Integer offset,
            @RequestParam(defaultValue = "10") Integer limit) {
        Integer userId = requestUtils.getUserIdCurrentRequest();
        return userWorkoutPlanService.getMyWorkoutPlans(userId, offset, limit);
    }

    @GetMapping("/{userWorkoutPlanId}/sessions")
    public PageDto<UserWorkoutSessionDto> getMyWorkoutSessions(
            @PathVariable Long userWorkoutPlanId,
            @RequestParam(defaultValue = "0") Integer offset,
            @RequestParam(defaultValue = "10") Integer limit) {
        Integer userId = requestUtils.getUserIdCurrentRequest();
        return userWorkoutPlanService.getMyWorkoutSessions(userId, userWorkoutPlanId, offset, limit);
    }

    @GetMapping("/sessions/{userWorkoutSessionId}/exercises")
    public PageDto<UserWorkoutExerciseInstanceDto> getMyWorkoutExercises(
            @PathVariable Long userWorkoutSessionId,
            @RequestParam(defaultValue = "0") Integer offset,
            @RequestParam(defaultValue = "10") Integer limit) {
        Integer userId = requestUtils.getUserIdCurrentRequest();
        return userWorkoutPlanService.getMyWorkoutExercises(userId, userWorkoutSessionId, offset, limit);
    }

    @PostMapping("/exercises/{userWorkoutExerciseInstanceId}/complete")
    public ResponseEntity<Boolean> completeExerciseInstance(
            @PathVariable Long userWorkoutExerciseInstanceId,
            @RequestParam(required = false) Integer actualSets,
            @RequestParam(required = false) Integer actualReps,
            @RequestParam(required = false) Integer actualDurationSeconds,
            @RequestParam(required = false) String notes) {
        Integer userId = requestUtils.getUserIdCurrentRequest();
        boolean result = userWorkoutPlanService.completeExerciseInstance(userId, userWorkoutExerciseInstanceId,
                actualSets, actualReps, actualDurationSeconds, notes);
        return ResponseEntity.ok(result);
    }
}