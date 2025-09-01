package com.fitconnect.persistence.domain.dto.auth;

import com.fitconnect.persistence.domain.dto.account.user.UserDetailRspnDto;
import lombok.Builder;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Builder
public class LoginRspnDto {
    private String accessToken;

    private String refreshToken;

    private UserDetailRspnDto userInfo;
}
