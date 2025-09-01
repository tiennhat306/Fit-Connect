package com.fitconnect.persistence.domain.dto.friendship;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class FriendshipDto {
    private Long friendshipId;
    private Integer userId;
    private String userName;
    private String userEmail;
    private String userAvatarUrl;
    private String status;
    private String initiatedAt;
    private String respondedAt;
}