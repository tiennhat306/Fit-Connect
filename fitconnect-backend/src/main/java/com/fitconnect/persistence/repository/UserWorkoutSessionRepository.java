package com.fitconnect.persistence.repository;

import com.fitconnect.persistence.domain.entity.UserWorkoutSessionEntity;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface UserWorkoutSessionRepository extends JpaRepository<UserWorkoutSessionEntity, Long> {

        @Query("SELECT uws FROM UserWorkoutSessionEntity uws WHERE uws.userWorkoutPlan.userWorkoutPlanId = :userWorkoutPlanId")
        Page<UserWorkoutSessionEntity> findByUserWorkoutPlanId(@Param("userWorkoutPlanId") Long userWorkoutPlanId,
                        Pageable pageable);

        @Query("SELECT uws FROM UserWorkoutSessionEntity uws WHERE uws.userWorkoutPlan.userWorkoutPlanId = :userWorkoutPlanId AND uws.isFinished = true")
        List<UserWorkoutSessionEntity> findCompletedSessionsByUserWorkoutPlanId(
                        @Param("userWorkoutPlanId") Long userWorkoutPlanId);

        @Query("SELECT uws FROM UserWorkoutSessionEntity uws WHERE uws.userWorkoutPlan.userWorkoutPlanId = :userWorkoutPlanId AND uws.workoutSession.workoutSessionId = :workoutSessionId")
        Optional<UserWorkoutSessionEntity> findByUserWorkoutPlanIdAndWorkoutSessionId(
                        @Param("userWorkoutPlanId") Long userWorkoutPlanId,
                        @Param("workoutSessionId") Long workoutSessionId);
}