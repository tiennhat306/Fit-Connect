package com.fitconnect.partner.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class SuggestedPlanResponse {
    private Long planId;
    private String title;
    private List<WorkoutDay> days;

    @Data
    @AllArgsConstructor
    @NoArgsConstructor
    public static class WorkoutDay {
        private int dayNumber;
        private String focus;
        private List<String> exercises;
    }
}
