package com.fitconnect.persistence.repository;

import com.fitconnect.persistence.domain.entity.WorkoutSessionEntity;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface WorkoutSessionRepository extends JpaRepository<WorkoutSessionEntity, Long> {

    @Query("SELECT ws FROM WorkoutSessionEntity ws WHERE ws.workoutPlan.planId = :planId")
    Page<WorkoutSessionEntity> findByPlanId(@Param("planId") Long planId, Pageable pageable);

    @Query("SELECT ws FROM WorkoutSessionEntity ws WHERE ws.workoutPlan.planId = :planId ORDER BY ws.weekNumber, ws.dayOfWeek")
    Page<WorkoutSessionEntity> findByPlanIdOrdered(@Param("planId") Long planId, Pageable pageable);
}