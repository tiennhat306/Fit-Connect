package com.fitconnect.partner.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class PartnerResponse {
    private Long id;
    private String name;
    private int age;
    private String gender;
    private String location;
    private String level;
    private List<String> workoutTypes;
    private boolean availableOffline;
}
