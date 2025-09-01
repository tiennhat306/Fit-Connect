package com.fitconnect.persistence.repository;

import com.fitconnect.persistence.domain.entity.ActivityFeedEntity;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface ActivityFeedRepository extends JpaRepository<ActivityFeedEntity, Integer> {

    @Query("SELECT af FROM ActivityFeedEntity af WHERE af.user.id IN :userIds ORDER BY af.createdAt DESC")
    Page<ActivityFeedEntity> findByUserIdsOrderByCreatedAtDesc(@Param("userIds") List<Integer> userIds,
            Pageable pageable);

    @Query("SELECT af FROM ActivityFeedEntity af WHERE af.user.id = :userId ORDER BY af.createdAt DESC")
    Page<ActivityFeedEntity> findByUserIdOrderByCreatedAtDesc(@Param("userId") Integer userId, Pageable pageable);
}