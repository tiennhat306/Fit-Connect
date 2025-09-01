package com.fitconnect.persistence.domain.dto.workoutplan;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class WorkoutSessionWithExercisesDto {
    private WorkoutSessionDto session;
    private List<WorkoutExerciseInstanceDto> exercises;
}