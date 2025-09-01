package com.fitconnect.mapper;

import com.fitconnect.persistence.domain.dto.workoutplan.WorkoutExerciseInstanceDto;
import com.fitconnect.persistence.domain.entity.WorkoutExerciseInstanceEntity;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import java.util.List;

@Mapper(componentModel = "spring")
public interface WorkoutExerciseInstanceMapper {

        @Mapping(target = "workoutSessionId", source = "workoutSession.workoutSessionId")
        @Mapping(target = "exerciseId", source = "exercise.exerciseId")
        @Mapping(target = "exerciseName", source = "exercise.name")
        @Mapping(target = "exerciseInstruction", source = "exercise.instruction")
        @Mapping(target = "imgMale", source = "exercise.imgMale")
        @Mapping(target = "imgFemale", source = "exercise.imgFemale")
        WorkoutExerciseInstanceDto toWorkoutExerciseInstanceDto(
                        WorkoutExerciseInstanceEntity workoutExerciseInstanceEntity);

        List<WorkoutExerciseInstanceDto> toWorkoutExerciseInstanceDtoList(
                        List<WorkoutExerciseInstanceEntity> workoutExerciseInstanceEntities);
}