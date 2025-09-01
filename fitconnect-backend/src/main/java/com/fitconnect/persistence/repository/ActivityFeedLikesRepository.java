package com.fitconnect.persistence.repository;

import com.fitconnect.persistence.domain.entity.ActivityFeedLikes;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface ActivityFeedLikesRepository extends JpaRepository<ActivityFeedLikes, Integer> {

    @Query("SELECT a FROM ActivityFeedLikes a WHERE a.activityFeed.activityId = :activityId AND a.user.id = :userId")
    Optional<ActivityFeedLikes> findByActivityIdAndUserId(@Param("activityId") Integer activityId,
            @Param("userId") Integer userId);

    @Query("SELECT a FROM ActivityFeedLikes a WHERE a.activityFeed.activityId = :activityId")
    List<ActivityFeedLikes> findByActivityId(@Param("activityId") Integer activityId);

    @Query("SELECT COUNT(a) FROM ActivityFeedLikes a WHERE a.activityFeed.activityId = :activityId")
    Long countByActivityId(@Param("activityId") Integer activityId);

    boolean existsByActivityFeed_ActivityIdAndUser_Id(Integer activityId, Integer userId);
}