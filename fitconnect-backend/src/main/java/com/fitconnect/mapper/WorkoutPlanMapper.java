package com.fitconnect.mapper;

import com.fitconnect.persistence.domain.dto.workoutplan.WorkoutPlanDto;
import com.fitconnect.persistence.domain.entity.WorkoutPlanEntity;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import java.time.format.DateTimeFormatter;
import java.util.Arrays;
import java.util.List;

@Mapper(componentModel = "spring", imports = { Arrays.class, DateTimeFormatter.class })
public interface WorkoutPlanMapper {

    @Mapping(target = "goalList", expression = "java(workoutPlanEntity.getGoalList() != null ? Arrays.asList(workoutPlanEntity.getGoalList()) : null)")
    @Mapping(target = "equipList", expression = "java(workoutPlanEntity.getEquipList() != null ? Arrays.asList(workoutPlanEntity.getEquipList()) : null)")
    @Mapping(target = "ageGroupList", expression = "java(workoutPlanEntity.getAgeGroupList() != null ? Arrays.asList(workoutPlanEntity.getAgeGroupList()) : null)")
    @Mapping(target = "createdAt", expression = "java(workoutPlanEntity.getCreatedAt() != null ? workoutPlanEntity.getCreatedAt().format(DateTimeFormatter.ISO_LOCAL_DATE_TIME) : null)")
    WorkoutPlanDto toWorkoutPlanDto(WorkoutPlanEntity workoutPlanEntity);

    List<WorkoutPlanDto> toWorkoutPlanDtoList(List<WorkoutPlanEntity> workoutPlanEntities);
}