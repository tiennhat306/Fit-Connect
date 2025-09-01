package com.fitconnect.auth.service;

import com.fitconnect.persistence.domain.dto.auth.RegisterResponseDto;
import com.fitconnect.persistence.domain.dto.auth.ResetPasswordRspnDto;

public interface UserAuthEmailService {
    void sendConfirmationEmail(RegisterResponseDto registerResponseDto);

    void sendResetPasswordEmail(ResetPasswordRspnDto build);
}
