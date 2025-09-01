package com.fitconnect.persistence.domain.dto.workoutplan;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class WorkoutSessionDto {
    private Long workoutSessionId;
    private Long planId;
    private String workoutName;
    private String goals;
    private Integer weekNumber;
    private Integer dayOfWeek;
    private Boolean isRestDay;
    private Integer totalTimeMinutes;
    private String totalTimeUnit;
    private String workoutTags;
    private Integer totalExerciseCount;
}