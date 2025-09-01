package com.fitconnect.activityfeed;

import com.fitconnect.persistence.domain.entity.ActivityFeedEntity;
import com.fitconnect.persistence.domain.entity.ActivityFeedLikes;
import com.fitconnect.persistence.domain.entity.UserEntity;
import com.fitconnect.persistence.repository.ActivityFeedLikesRepository;
import com.fitconnect.persistence.repository.ActivityFeedRepository;
import com.fitconnect.persistence.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

@Service
@RequiredArgsConstructor
public class ActivityFeedLikesService {

    private final ActivityFeedLikesRepository activityFeedLikesRepository;
    private final ActivityFeedRepository activityFeedRepository;
    private final UserRepository userRepository;

    @Transactional
    public boolean likeActivity(Integer activityId, Integer userId) {
        // Check if already liked
        if (activityFeedLikesRepository.existsByActivityFeed_ActivityIdAndUser_Id(activityId, userId)) {
            return false; // Already liked
        }

        // Get activity feed and user
        ActivityFeedEntity activityFeed = activityFeedRepository.findById(activityId)
                .orElseThrow(() -> new RuntimeException("Activity feed not found"));

        UserEntity user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));

        // Create like
        ActivityFeedLikes like = new ActivityFeedLikes();
        like.setActivityFeed(activityFeed);
        like.setUser(user);
        like.setCreatedAt(LocalDateTime.now());

        activityFeedLikesRepository.save(like);

        // Update likes count
        activityFeed.setLikesCount(activityFeed.getLikesCount() + 1);
        activityFeedRepository.save(activityFeed);

        return true;
    }

    @Transactional
    public boolean unlikeActivity(Integer activityId, Integer userId) {
        // Find existing like
        ActivityFeedLikes like = activityFeedLikesRepository.findByActivityIdAndUserId(activityId, userId)
                .orElse(null);

        if (like == null) {
            return false; // Not liked
        }

        // Delete like
        activityFeedLikesRepository.delete(like);

        // Update likes count
        ActivityFeedEntity activityFeed = activityFeedRepository.findById(activityId)
                .orElseThrow(() -> new RuntimeException("Activity feed not found"));

        activityFeed.setLikesCount(Math.max(0, activityFeed.getLikesCount() - 1));
        activityFeedRepository.save(activityFeed);

        return true;
    }

    @Transactional
    public boolean toggleLike(Integer activityId, Integer userId) {
        // Check if already liked
        if (activityFeedLikesRepository.existsByActivityFeed_ActivityIdAndUser_Id(activityId, userId)) {
            // Already liked, so unlike
            return unlikeActivity(activityId, userId);
        } else {
            // Not liked, so like
            return likeActivity(activityId, userId);
        }
    }

    public boolean isLikedByUser(Integer activityId, Integer userId) {
        return activityFeedLikesRepository.existsByActivityFeed_ActivityIdAndUser_Id(activityId, userId);
    }

    public Long getLikesCount(Integer activityId) {
        // Get the activity feed
        ActivityFeedEntity activityFeed = activityFeedRepository.findById(activityId)
                .orElseThrow(() -> new RuntimeException("Activity feed not found"));

        // If likeCount is 0, double-check by counting actual records
        if (activityFeed.getLikesCount() == 0) {
            Long actualCount = activityFeedLikesRepository.countByActivityId(activityId);
            // If there are actual likes but count is 0, update the count
            if (actualCount > 0) {
                activityFeed.setLikesCount(actualCount.intValue());
                activityFeedRepository.save(activityFeed);
            }
            return actualCount;
        }

        // If likeCount > 0, verify it's correct
        Long actualCount = activityFeedLikesRepository.countByActivityId(activityId);
        if (!actualCount.equals(activityFeed.getLikesCount().longValue())) {
            // Count is incorrect, update it
            activityFeed.setLikesCount(actualCount.intValue());
            activityFeedRepository.save(activityFeed);
        }

        return actualCount;
    }

    /**
     * Sync like count for all activity feeds
     * This method can be called periodically to ensure data consistency
     */
    @Transactional
    public void syncAllLikeCounts() {
        List<ActivityFeedEntity> allActivityFeeds = activityFeedRepository.findAll();

        for (ActivityFeedEntity activityFeed : allActivityFeeds) {
            Long actualCount = activityFeedLikesRepository.countByActivityId(activityFeed.getActivityId());
            if (!actualCount.equals(activityFeed.getLikesCount().longValue())) {
                activityFeed.setLikesCount(actualCount.intValue());
                activityFeedRepository.save(activityFeed);
            }
        }
    }

    /**
     * Sync like count for a specific activity feed
     */
    @Transactional
    public void syncLikeCount(Integer activityId) {
        ActivityFeedEntity activityFeed = activityFeedRepository.findById(activityId)
                .orElseThrow(() -> new RuntimeException("Activity feed not found"));

        Long actualCount = activityFeedLikesRepository.countByActivityId(activityId);
        if (!actualCount.equals(activityFeed.getLikesCount().longValue())) {
            activityFeed.setLikesCount(actualCount.intValue());
            activityFeedRepository.save(activityFeed);
        }
    }

    public List<ActivityFeedLikes> getLikesForActivity(Integer activityId) {
        return activityFeedLikesRepository.findByActivityId(activityId);
    }
}