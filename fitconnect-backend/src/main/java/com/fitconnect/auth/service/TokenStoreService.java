package com.fitconnect.auth.service;

import com.fitconnect.persistence.domain.entity.TokenStoreEntity;

import java.util.Optional;

public interface TokenStoreService {
    void saveToken(String token, int userId);

    Optional<TokenStoreEntity> findByToken(String Token);

    void deleteToken(String token);
}
