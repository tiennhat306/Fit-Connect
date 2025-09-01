package com.fitconnect.persistence.domain.dto.workoutplan;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class UserWorkoutExerciseInstanceDto {
    private Long userWorkoutExerciseInstanceId;
    private Long workoutExerciseInstanceId;
    private Long exerciseId;
    private String exerciseName;
    private String exerciseInstruction;
    private String imgMale;
    private String imgFemale;
    private String title;
    private Integer position;
    private String setsVal;
    private String repsVal;
    private String secsVal;
    private String minVal;
    private String breathsVal;
    private String miVal;
    private String kmVal;
    private String lbsVal;
    private String kgVal;
    private String secRest;
    private String minRest;
    private String workoutRestDuration;
    private Boolean isFinished;
    private String completedAt;
    private Integer actualSets;
    private Integer actualReps;
    private Integer actualDurationSeconds;
    private String notes;
}