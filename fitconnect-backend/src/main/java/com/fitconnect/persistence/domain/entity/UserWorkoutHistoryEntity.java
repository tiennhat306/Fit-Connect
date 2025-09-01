package com.fitconnect.persistence.domain.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

@Data
@EqualsAndHashCode
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "user_workout_history")
@ToString(exclude = { "user", "workoutExerciseInstance" })
public class UserWorkoutHistoryEntity {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "history_id")
    private Long historyId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id")
    private UserEntity user;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "workout_exercise_instance_id")
    private WorkoutExerciseInstanceEntity workoutExerciseInstance;

    @Column(name = "completed_at")
    private LocalDateTime completedAt;

    @Column(name = "duration_completed_seconds")
    private Integer durationCompletedSeconds;

    private String notes;

    @PrePersist
    public void prePersist() {
        completedAt = LocalDateTime.now();
    }
}