package com.fitconnect.partner.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class PartnerSearchRequest {
    private List<String> workoutTypes;   // Loại bài tập quan tâm
    private String location;             // Địa điểm tìm kiếm (có thể null)
    private String level;                // Cấp độ mong muốn
    private Boolean availableOffline;   // Có muốn tập offline không
    private Integer minAge;              // Tuổi tối thiểu
    private Integer maxAge;              // Tuổi tối đa
    private String gender;               // Giới tính ("Male", "Female", "Other") hoặc null
}
