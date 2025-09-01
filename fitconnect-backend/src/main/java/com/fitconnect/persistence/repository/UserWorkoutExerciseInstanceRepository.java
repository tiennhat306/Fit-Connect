package com.fitconnect.persistence.repository;

import com.fitconnect.persistence.domain.entity.UserWorkoutExerciseInstanceEntity;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface UserWorkoutExerciseInstanceRepository extends JpaRepository<UserWorkoutExerciseInstanceEntity, Long> {

        @Query("SELECT uwei FROM UserWorkoutExerciseInstanceEntity uwei WHERE uwei.userWorkoutSession.userWorkoutSessionId = :userWorkoutSessionId")
        Page<UserWorkoutExerciseInstanceEntity> findByUserWorkoutSessionId(
                        @Param("userWorkoutSessionId") Long userWorkoutSessionId, Pageable pageable);

        @Query("SELECT uwei FROM UserWorkoutExerciseInstanceEntity uwei WHERE uwei.userWorkoutSession.userWorkoutSessionId = :userWorkoutSessionId AND uwei.isFinished = true")
        List<UserWorkoutExerciseInstanceEntity> findCompletedExercisesByUserWorkoutSessionId(
                        @Param("userWorkoutSessionId") Long userWorkoutSessionId);

        @Query("SELECT uwei FROM UserWorkoutExerciseInstanceEntity uwei WHERE uwei.userWorkoutSession.userWorkoutSessionId = :userWorkoutSessionId AND uwei.workoutExerciseInstance.workoutExerciseInstanceId = :workoutExerciseInstanceId")
        Optional<UserWorkoutExerciseInstanceEntity> findByUserWorkoutSessionIdAndWorkoutExerciseInstanceId(
                        @Param("userWorkoutSessionId") Long userWorkoutSessionId,
                        @Param("workoutExerciseInstanceId") Long workoutExerciseInstanceId);
}