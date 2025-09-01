package com.fitconnect.persistence.domain.entity;

import jakarta.persistence.*;
import lombok.*;

import java.util.List;

@Data
@EqualsAndHashCode
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "workout_exercise_instance")
@ToString(exclude = { "workoutSession", "exercise", "userWorkoutHistories" })
public class WorkoutExerciseInstanceEntity {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "workout_exercise_instance_id")
    private Long workoutExerciseInstanceId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "workout_session_id")
    private WorkoutSessionEntity workoutSession;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "exercise_id")
    private ExerciseEntity exercise;

    private String title;

    private Integer position;

    @Column(name = "sets_val")
    private String setsVal;

    @Column(name = "reps_val")
    private String repsVal;

    @Column(name = "secs_val")
    private String secsVal;

    @Column(name = "min_val")
    private String minVal;

    @Column(name = "breaths_val")
    private String breathsVal;

    @Column(name = "mi_val")
    private String miVal;

    @Column(name = "km_val")
    private String kmVal;

    @Column(name = "lbs_val")
    private String lbsVal;

    @Column(name = "kg_val")
    private String kgVal;

    @Column(name = "sec_rest")
    private String secRest;

    @Column(name = "min_rest")
    private String minRest;

    @Column(name = "workout_rest_duration")
    private String workoutRestDuration;

    @OneToMany(mappedBy = "workoutExerciseInstance", fetch = FetchType.LAZY)
    private List<UserWorkoutHistoryEntity> userWorkoutHistories;
}