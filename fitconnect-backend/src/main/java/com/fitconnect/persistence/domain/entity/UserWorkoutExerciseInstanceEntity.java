package com.fitconnect.persistence.domain.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

@Data
@EqualsAndHashCode
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "user_workout_exercise_instances")
@ToString(exclude = { "user", "workoutExerciseInstance", "userWorkoutSession" })
public class UserWorkoutExerciseInstanceEntity {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "user_workout_exercise_instance_id")
    private Long userWorkoutExerciseInstanceId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id")
    private UserEntity user;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "workout_exercise_instance_id")
    private WorkoutExerciseInstanceEntity workoutExerciseInstance;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_workout_session_id")
    private UserWorkoutSessionEntity userWorkoutSession;

    @Column(name = "is_finished")
    private Boolean isFinished = false;

    @Column(name = "completed_at")
    private LocalDateTime completedAt;

    @Column(name = "actual_sets")
    private Integer actualSets;

    @Column(name = "actual_reps")
    private Integer actualReps;

    @Column(name = "actual_duration_seconds")
    private Integer actualDurationSeconds;

    private String notes;
}