package com.fitconnect.persistence.domain.dto.account.user;

import lombok.Data;

@Data
public class UserBasicInfoUpdateRqstDto {
    private String nickname;
    private String fullName;
}
