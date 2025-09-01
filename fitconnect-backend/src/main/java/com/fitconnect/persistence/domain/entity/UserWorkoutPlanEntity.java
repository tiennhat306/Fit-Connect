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
@Table(name = "user_workout_plans")
@ToString(exclude = { "user", "workoutPlan", "userWorkoutSessions" })
public class UserWorkoutPlanEntity {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "user_workout_plan_id")
    private Long userWorkoutPlanId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id")
    private UserEntity user;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "plan_id")
    private WorkoutPlanEntity workoutPlan;

    @Column(name = "added_at")
    private LocalDateTime addedAt;

    @Column(name = "is_active")
    private Boolean isActive = true;

    @OneToMany(mappedBy = "userWorkoutPlan", fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    private List<UserWorkoutSessionEntity> userWorkoutSessions;

    @PrePersist
    public void prePersist() {
        addedAt = LocalDateTime.now();
    }
}