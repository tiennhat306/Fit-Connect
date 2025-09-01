package com.fitconnect.plan.enums;

public enum FitnessLevel {
    BEGINNER("Beginner"),
    INTERMEDIATE("Intermediate"),
    ADVANCED("Advanced");

    private final String value;
    FitnessLevel(String value) { this.value = value; }
    public String getValue() { return value; }
}