package com.fitconnect.persistence.domain.dto.workoutplan;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class UserWorkoutPlanDto {
    private Long userWorkoutPlanId;
    private Long planId;
    private String planName;
    private String planDescription;
    private String coverImgUrl;
    private String type;
    private List<String> ageGroupList;
    private String addedAt;
    private Boolean isActive;
    private Boolean isFinished;
    private Integer totalSessions;
    private Integer completedSessions;
    private Integer totalExercises;
    private Integer completedExercises;
}