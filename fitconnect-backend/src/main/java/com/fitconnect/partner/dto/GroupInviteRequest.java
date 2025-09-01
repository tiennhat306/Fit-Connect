package com.fitconnect.partner.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class GroupInviteRequest {
    private Long inviterId;
    private String groupName;
    private List<Long> inviteeIds; // danh sách người được mời
}
