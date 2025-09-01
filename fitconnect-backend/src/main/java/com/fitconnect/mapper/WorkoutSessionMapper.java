package com.fitconnect.mapper;

import com.fitconnect.persistence.domain.dto.workoutplan.WorkoutSessionDto;
import com.fitconnect.persistence.domain.entity.WorkoutSessionEntity;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import java.util.List;

@Mapper(componentModel = "spring")
public interface WorkoutSessionMapper {

    @Mapping(target = "planId", source = "workoutPlan.planId")
    WorkoutSessionDto toWorkoutSessionDto(WorkoutSessionEntity workoutSessionEntity);

    List<WorkoutSessionDto> toWorkoutSessionDtoList(List<WorkoutSessionEntity> workoutSessionEntities);
}