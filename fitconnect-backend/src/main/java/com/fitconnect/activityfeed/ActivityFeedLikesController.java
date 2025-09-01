package com.fitconnect.activityfeed;

import com.fitconnect.common.utils.RequestUtils;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/activity-feed/likes")
@RequiredArgsConstructor
public class ActivityFeedLikesController {

    private final ActivityFeedLikesService activityFeedLikesService;
    private final RequestUtils requestUtils;

    @PostMapping("/{activityId}/toggle")
    public ResponseEntity<Map<String, Object>> toggleLike(
            @PathVariable Integer activityId) {

        Integer userId = requestUtils.getUserIdCurrentRequest();
        boolean success = activityFeedLikesService.toggleLike(activityId, userId);
        boolean isLiked = activityFeedLikesService.isLikedByUser(activityId, userId);
        Long likesCount = activityFeedLikesService.getLikesCount(activityId);

        Map<String, Object> response = new HashMap<>();
        response.put("success", success);
        response.put("isLiked", isLiked);
        response.put("likesCount", likesCount);
        response.put("message", isLiked ? "Activity liked successfully" : "Activity unliked successfully");

        return ResponseEntity.ok(response);
    }

    @GetMapping("/{activityId}/is-liked")
    public ResponseEntity<Map<String, Object>> isLikedByUser(
            @PathVariable Integer activityId,
            @RequestParam Integer userId) {

        boolean isLiked = activityFeedLikesService.isLikedByUser(activityId, userId);

        Map<String, Object> response = new HashMap<>();
        response.put("isLiked", isLiked);
        response.put("likesCount", activityFeedLikesService.getLikesCount(activityId));

        return ResponseEntity.ok(response);
    }

    @GetMapping("/{activityId}/count")
    public ResponseEntity<Map<String, Object>> getLikesCount(@PathVariable Integer activityId) {

        Long count = activityFeedLikesService.getLikesCount(activityId);

        Map<String, Object> response = new HashMap<>();
        response.put("likesCount", count);

        return ResponseEntity.ok(response);
    }

    @PostMapping("/{activityId}/sync-count")
    public ResponseEntity<Map<String, Object>> syncLikeCount(@PathVariable Integer activityId) {
        activityFeedLikesService.syncLikeCount(activityId);
        Long count = activityFeedLikesService.getLikesCount(activityId);

        Map<String, Object> response = new HashMap<>();
        response.put("success", true);
        response.put("message", "Like count synced successfully");
        response.put("likesCount", count);

        return ResponseEntity.ok(response);
    }

    @PostMapping("/sync-all-counts")
    public ResponseEntity<Map<String, Object>> syncAllLikeCounts() {
        activityFeedLikesService.syncAllLikeCounts();

        Map<String, Object> response = new HashMap<>();
        response.put("success", true);
        response.put("message", "All like counts synced successfully");

        return ResponseEntity.ok(response);
    }
}