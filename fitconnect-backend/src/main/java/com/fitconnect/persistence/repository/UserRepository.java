package com.fitconnect.persistence.repository;

import com.fitconnect.persistence.domain.entity.UserEntity;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

public interface UserRepository extends JpaRepository<UserEntity, Integer> {
        Optional<UserEntity> findByEmail(String email);

        boolean existsByEmail(String email);

        @Query("SELECT CASE WHEN COUNT(u) > 0 THEN TRUE ELSE FALSE END FROM UserEntity u WHERE u.email = :email AND u.enabled = TRUE")
        boolean existsAndEnabledByEmail(String email);

        @Modifying
        @Query("DELETE FROM UserEntity u WHERE u.enabled = false AND u.createdAt < :thresholdDate")
        void deleteUnverifiedUsers(LocalDateTime thresholdDate);

        Optional<UserEntity> findById(Integer id);

        Page<UserEntity> searchAllByNicknameContainingIgnoreCaseOrEmailContainingIgnoreCase(String nickname,
                        String email,
                        Pageable pageable);

        @Query("SELECT u FROM UserEntity u WHERE u.id != :currentUserId AND u.enabled = true AND u.id NOT IN " +
                        "(SELECT CASE WHEN f.user1.id = :currentUserId THEN f.user2.id ELSE f.user1.id END " +
                        "FROM FriendshipEntity f WHERE (f.user1.id = :currentUserId OR f.user2.id = :currentUserId) AND f.status = 'ACCEPTED')")
        Page<UserEntity> findUsersNotFriendsWith(@Param("currentUserId") Integer currentUserId, Pageable pageable);
}
