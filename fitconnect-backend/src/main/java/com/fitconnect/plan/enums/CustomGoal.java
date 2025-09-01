package com.fitconnect.plan.enums;

public enum CustomGoal {
    INCREASE_FLEXIBILITY("Increase flexibility"),
    IMPROVE_CORE_STRENGTH("Improve core strength");

    private final String value;
    CustomGoal(String value) { this.value = value; }
    public String getValue() { return value; }
}