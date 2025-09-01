package com.fitconnect.partner.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class GroupInviteResponse {
    private Long groupId;
    private String groupName;
    private Long inviterId;
    private String inviterName;
}
