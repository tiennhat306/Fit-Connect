package com.fitconnect.plan.enums;

public enum GoalType {
    BUILD_MUSCLE("Build muscle"),
    LOSE_WEIGHT("Lose weight"),
    IMPROVE_FITNESS("Improve fitness"),
    IMPROVE_OVERALL_FITNESS("Improve overall fitness"),
    BUILD_STRENGTH("Build strength"),
    INCREASE_ENDURANCE("Increase endurance");

    private final String value;
    GoalType(String value) { this.value = value; }
    public String getValue() { return value; }
}