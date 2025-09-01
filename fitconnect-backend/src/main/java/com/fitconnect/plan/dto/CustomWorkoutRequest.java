package com.fitconnect.plan.dto;

import com.fitconnect.plan.enums.CustomGoal;

import java.util.List;

public class CustomWorkoutRequest extends GenerateWorkoutRequest {
    public List<CustomGoal> customGoals;
    public List<String> healthConditions;
}