package com.fitconnect.partner.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class PartnerUser {
    private Long id;
    private String name;
    private int age;
    private String gender;       // "Male", "Female", "Other"
    private String location;
    private String level;        // "Beginner", "Intermediate", "Advanced"
    private boolean availableOffline;
    private List<String> workoutTypes; // Ví dụ: ["HIIT", "Strength"]
}