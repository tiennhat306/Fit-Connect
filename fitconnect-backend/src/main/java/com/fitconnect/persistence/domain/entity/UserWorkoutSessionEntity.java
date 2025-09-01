package com.fitconnect.persistence.domain.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;
import java.util.List;

@Data
@EqualsAndHashCode
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "user_workout_sessions")
@ToString(exclude = { "user", "workoutSession", "userWorkoutPlan", "userWorkoutExerciseInstances" })
public class UserWorkoutSessionEntity {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "user_workout_session_id")
    private Long userWorkoutSessionId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id")
    private UserEntity user;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "workout_session_id")
    private WorkoutSessionEntity workoutSession;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_workout_plan_id")
    private UserWorkoutPlanEntity userWorkoutPlan;

    @Column(name = "is_finished")
    private Boolean isFinished = false;

    @Column(name = "finished_at")
    private LocalDateTime finishedAt;

    @OneToMany(mappedBy = "userWorkoutSession", fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    private List<UserWorkoutExerciseInstanceEntity> userWorkoutExerciseInstances;
}