package com.fitconnect.persistence.domain.dto.auth;

import lombok.Builder;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Builder
public class TokenRspnDto {
    private String accessToken;

    private String tokenType;
}
