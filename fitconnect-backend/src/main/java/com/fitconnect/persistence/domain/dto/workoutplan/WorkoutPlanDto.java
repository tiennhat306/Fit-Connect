package com.fitconnect.persistence.domain.dto.workoutplan;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class WorkoutPlanDto {
    private Long planId;
    private String coverImgUrl;
    private String name;
    private String description;
    private List<Integer> goalList;
    private List<Integer> equipList;
    private Integer difficulty;
    private Integer duration;
    private String durationUnit;
    private String type;
    private List<String> ageGroupList;
    private String createdAt;
}