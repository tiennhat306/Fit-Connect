package com.fitconnect.persistence.domain.entity;

import jakarta.persistence.*;
import lombok.*;

import java.util.List;

@Data
@EqualsAndHashCode
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "workout_session")
@ToString(exclude = { "workoutPlan", "workoutExerciseInstances" })
public class WorkoutSessionEntity {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "workout_session_id")
    private Long workoutSessionId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "plan_id")
    private WorkoutPlanEntity workoutPlan;

    @Column(name = "workout_name")
    private String workoutName;

    private String goals;

    @Column(name = "week_number")
    private Integer weekNumber;

    @Column(name = "day_of_week")
    private Integer dayOfWeek;

    @Column(name = "is_rest_day")
    private Boolean isRestDay = false;

    @Column(name = "total_time_minutes")
    private Integer totalTimeMinutes;

    @Column(name = "total_time_unit")
    private String totalTimeUnit;

    @Column(name = "workout_tags")
    private String workoutTags;

    @Column(name = "total_exercise_count")
    private Integer totalExerciseCount;

    @OneToMany(mappedBy = "workoutSession", fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    private List<WorkoutExerciseInstanceEntity> workoutExerciseInstances;
}