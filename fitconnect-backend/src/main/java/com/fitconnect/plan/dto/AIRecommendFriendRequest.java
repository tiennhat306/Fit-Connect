package com.fitconnect.plan.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class AIRecommendFriendRequest {
    private Integer userId;
    // default is 10, optional limit for performance
    private Integer limit = 10;
    private Integer offset;
}