package com.fitconnect.activityfeed;

import com.fitconnect.common.paging.PageDto;
import com.fitconnect.persistence.domain.dto.activityfeed.ActivityFeedDto;

public interface ActivityFeedService {

    // Get activity feed for user and their friends
    PageDto<ActivityFeedDto> getActivityFeed(Integer userId, Integer offset, Integer limit);

    // Get personal activity feed
    PageDto<ActivityFeedDto> getPersonalActivityFeed(Integer userId, Integer offset, Integer limit);
}