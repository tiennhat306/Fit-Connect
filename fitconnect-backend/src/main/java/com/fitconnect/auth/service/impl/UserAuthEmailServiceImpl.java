package com.fitconnect.auth.service.impl;

import com.fitconnect.persistence.domain.dto.auth.RegisterResponseDto;
import com.fitconnect.persistence.domain.dto.auth.ResetPasswordRspnDto;
import com.fitconnect.auth.service.UserAuthEmailService;
import jakarta.mail.Message;
import jakarta.mail.MessagingException;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

@Service
public class UserAuthEmailServiceImpl implements UserAuthEmailService {
    private final JavaMailSender emailSender;

    private final String fromEmail;

    public UserAuthEmailServiceImpl(JavaMailSender emailSender,
                                    @Value("${spring.mail.username}") String fromEmail) {
        this.emailSender = emailSender;
        this.fromEmail = fromEmail;
    }

    @Override
    public void sendConfirmationEmail(RegisterResponseDto registerResponseDto) {
        String emailContent = "<h1>Dear " + registerResponseDto.getName() + ",</h1>" +
                "<p>Please use the following One-Time Password (OTP) to complete your FitConnect account registration:</p>" +
                "<h2>" + registerResponseDto.getOtp() + "</h2>" +
                "<p>This OTP is valid for 15 minutes only.</p>";

        MimeMessage message = emailSender.createMimeMessage();
        try {
            message.setFrom(fromEmail);
            message.addRecipient(Message.RecipientType.TO, new InternetAddress(registerResponseDto.getEmail()));
            message.setSubject("Activate your FitConnect account");
            message.setText(emailContent, "UTF-8", "html");
            emailSender.send(message);
        } catch (MessagingException e) {
            throw new RuntimeException(e);
        }
    }

    @Override
    public void sendResetPasswordEmail(ResetPasswordRspnDto resetPasswordRspnDto) {
        String emailContent = "<h1>Dear " + resetPasswordRspnDto.getFullName() + ",</h1>" +
                "<p>Please use the following One-Time Password (OTP) to reset your TravelBuddy account password:</p>" +
                "<h2>" + resetPasswordRspnDto.getOtp() + "</h2>" +
                "<p>This OTP is valid for 15 minutes only.</p>";

        MimeMessage message = emailSender.createMimeMessage();
        try {
            message.setFrom(fromEmail);
            message.addRecipient(Message.RecipientType.TO, new InternetAddress(resetPasswordRspnDto.getEmail()));
            message.setSubject("Reset your FitConnect password");
            message.setText(emailContent, "UTF-8", "html");
            emailSender.send(message);
        } catch (MessagingException e) {
            throw new RuntimeException(e);
        }
    }
}
