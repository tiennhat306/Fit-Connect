package com.fitconnect.persistence.repository;

import com.fitconnect.persistence.domain.entity.WorkoutPlanEntity;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface WorkoutPlanRepository extends JpaRepository<WorkoutPlanEntity, Long> {

        Page<WorkoutPlanEntity> findAll(Pageable pageable);

        @Query("SELECT wp FROM WorkoutPlanEntity wp WHERE " +
                        "(:difficulty IS NULL OR wp.difficulty = :difficulty) AND " +
                        "(:type IS NULL OR wp.type = :type)")
        Page<WorkoutPlanEntity> findByBasicFilters(
                        @Param("difficulty") Integer difficulty,
                        @Param("type") String type,
                        Pageable pageable);

        @Query("SELECT wp FROM WorkoutPlanEntity wp WHERE wp.planId IN :planIds ORDER BY wp.planId")
        Page<WorkoutPlanEntity> findByIdInOrderByPlanId(@Param("planIds") List<Long> planIds, Pageable pageable);
}