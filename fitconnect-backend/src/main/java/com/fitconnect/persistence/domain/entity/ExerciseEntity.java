package com.fitconnect.persistence.domain.entity;

import jakarta.persistence.*;
import lombok.*;

import java.util.List;

@Data
@EqualsAndHashCode
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "exercise")
@ToString(exclude = { "workoutExerciseInstances" })
public class ExerciseEntity {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "exercise_id")
    private Long exerciseId;

    private String name;

    private String instruction;

    @Column(name = "img_male")
    private String imgMale;

    @Column(name = "img_female")
    private String imgFemale;

    @OneToMany(mappedBy = "exercise", fetch = FetchType.LAZY)
    private List<WorkoutExerciseInstanceEntity> workoutExerciseInstances;
}