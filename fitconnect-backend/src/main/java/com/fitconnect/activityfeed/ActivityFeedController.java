package com.fitconnect.activityfeed;

import com.fitconnect.common.paging.PageDto;
import com.fitconnect.persistence.domain.dto.activityfeed.ActivityFeedDto;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/activity-feed")
@RequiredArgsConstructor
public class ActivityFeedController {
    private final ActivityFeedService activityFeedService;

    @GetMapping("")
    public PageDto<ActivityFeedDto> getActivityFeed(
            @RequestParam Integer userId,
            @RequestParam(defaultValue = "0") Integer offset,
            @RequestParam(defaultValue = "10") Integer limit) {
        return activityFeedService.getActivityFeed(userId, offset, limit);
    }

    @GetMapping("/personal")
    public PageDto<ActivityFeedDto> getPersonalActivityFeed(
            @RequestParam Integer userId,
            @RequestParam(defaultValue = "0") Integer offset,
            @RequestParam(defaultValue = "10") Integer limit) {
        return activityFeedService.getPersonalActivityFeed(userId, offset, limit);
    }
}