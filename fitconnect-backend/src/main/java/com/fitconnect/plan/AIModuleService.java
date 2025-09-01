package com.fitconnect.plan;

import com.fitconnect.common.paging.PageDto;
import com.fitconnect.persistence.domain.dto.workoutplan.WorkoutPlanDto;
import com.fitconnect.persistence.domain.dto.friendship.UserRecommendationDto;
import com.fitconnect.plan.dto.AIRecommendPlanRequest;
import com.fitconnect.plan.dto.AIRecommendFriendRequest;

public interface AIModuleService {

    /**
     * Get AI recommended plans with pagination
     */
    PageDto<WorkoutPlanDto> getRecommendedPlans(AIRecommendPlanRequest request, Integer offset, Integer limit);

    /**
     * Get AI recommended friends with pagination
     */
    PageDto<UserRecommendationDto> getRecommendedFriends(AIRecommendFriendRequest request);
}