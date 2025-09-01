package com.fitconnect.plan.enums;

public enum PreferenceType {
    WEIGHT_TRAINING("Weight training"),
    CARDIO("Cardio"),
    HIIT("HIIT"),
    YOGA("Yoga");

    private final String value;
    PreferenceType(String value) { this.value = value; }
    public String getValue() { return value; }
}