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
@Table(name = "workout_plan")
@ToString(exclude = { "workoutSessions" })
public class WorkoutPlanEntity {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "plan_id")
    private Long planId;

    @Column(name = "cover_img_url")
    private String coverImgUrl;

    private String name;

    private String description;

    @Column(name = "goal_list", columnDefinition = "INTEGER[]")
    private Integer[] goalList;

    @Column(name = "equip_list", columnDefinition = "INTEGER[]")
    private Integer[] equipList;

    private Integer difficulty;

    private Integer duration;

    @Column(name = "duration_unit")
    private String durationUnit;

    private String type;

    @Column(name = "age_group_list", columnDefinition = "VARCHAR(50)[]")
    private String[] ageGroupList;

    @Column(name = "created_at")
    private LocalDateTime createdAt;

    @OneToMany(mappedBy = "workoutPlan", fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    private List<WorkoutSessionEntity> workoutSessions;

    @PrePersist
    public void prePersist() {
        createdAt = LocalDateTime.now();
    }
}