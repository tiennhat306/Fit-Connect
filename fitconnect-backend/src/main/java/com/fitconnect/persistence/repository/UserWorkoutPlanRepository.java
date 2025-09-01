package com.fitconnect.persistence.repository;

import com.fitconnect.persistence.domain.entity.UserWorkoutPlanEntity;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface UserWorkoutPlanRepository extends JpaRepository<UserWorkoutPlanEntity, Long> {

    @Query("SELECT uwp FROM UserWorkoutPlanEntity uwp WHERE uwp.user.id = :userId")
    Page<UserWorkoutPlanEntity> findByUserId(@Param("userId") Integer userId, Pageable pageable);

    @Query("SELECT uwp FROM UserWorkoutPlanEntity uwp WHERE uwp.user.id = :userId AND uwp.isActive = true")
    Page<UserWorkoutPlanEntity> findByUserIdAndIsActiveTrue(@Param("userId") Integer userId, Pageable pageable);

    @Query("SELECT uwp FROM UserWorkoutPlanEntity uwp WHERE uwp.user.id = :userId AND uwp.workoutPlan.planId = :planId")
    Optional<UserWorkoutPlanEntity> findByUserIdAndPlanId(@Param("userId") Integer userId,
            @Param("planId") Long planId);

    @Query("SELECT COUNT(uwp) FROM UserWorkoutPlanEntity uwp WHERE uwp.user.id = :userId AND uwp.workoutPlan.planId = :planId")
    Long countByUserIdAndPlanId(@Param("userId") Integer userId, @Param("planId") Long planId);
}