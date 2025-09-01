package com.fitconnect.persistence.repository;

import com.fitconnect.persistence.domain.entity.WorkoutExerciseInstanceEntity;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface WorkoutExerciseInstanceRepository extends JpaRepository<WorkoutExerciseInstanceEntity, Long> {

    @Query("SELECT wei FROM WorkoutExerciseInstanceEntity wei WHERE wei.workoutSession.workoutSessionId = :sessionId ORDER BY wei.position")
    Page<WorkoutExerciseInstanceEntity> findBySessionIdOrdered(@Param("sessionId") Long sessionId, Pageable pageable);

    @Query("SELECT COUNT(wei) FROM WorkoutExerciseInstanceEntity wei WHERE wei.workoutSession.workoutSessionId = :sessionId")
    long countByWorkoutSessionWorkoutSessionId(@Param("sessionId") Long sessionId);
}