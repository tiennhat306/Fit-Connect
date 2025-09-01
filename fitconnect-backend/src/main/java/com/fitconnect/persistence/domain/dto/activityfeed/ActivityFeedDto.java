package com.fitconnect.persistence.domain.dto.activityfeed;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ActivityFeedDto {
    private Long activityId;
    private Integer userId;
    private String userName;
    private String userEmail;
    private String userAvatarUrl;
    private String activityType;
    private Long relatedItemId;
    private String message;
    private String createdAt;

    // Additional information for PROGRAM_COMPLETED and SESSION_COMPLETED
    private String programName;
    private String programCoverImgUrl;
    private String sessionName;
    private Integer sessionWeekNumber;
    private Integer sessionDayOfWeek;

    // Like information
    private Boolean isUserLiked;
    private Integer likeCount;
}