package com.fitconnect.partner.dto;

import lombok.Data;

@Data
public class InviteRequest {
    private Long fromUserId;
    private Long toUserId;
}
