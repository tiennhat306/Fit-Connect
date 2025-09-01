package com.fitconnect.plan.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class AIRecommendPlanRequest {
    private Integer userId;
    private List<Integer> workoutTypes;
    private List<Integer> goals;
    private List<Integer> equipment;
    private Integer difficulty;
    private List<String> ageGroups;
}