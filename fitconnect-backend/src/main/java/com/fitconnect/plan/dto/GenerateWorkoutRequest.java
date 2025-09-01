package com.fitconnect.plan.dto;

import com.fitconnect.plan.enums.FitnessLevel;
import com.fitconnect.plan.enums.GoalType;
import com.fitconnect.plan.enums.PreferenceType;

import java.util.List;

public class GenerateWorkoutRequest {
    public GoalType goal;
    public FitnessLevel fitnessLevel;
    public List<PreferenceType> preferences;
    public ScheduleDTO schedule;
    public int planDurationWeeks;
}