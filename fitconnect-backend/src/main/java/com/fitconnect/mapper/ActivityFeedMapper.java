package com.fitconnect.mapper;

import com.fitconnect.persistence.domain.dto.activityfeed.ActivityFeedDto;
import com.fitconnect.persistence.domain.entity.ActivityFeedEntity;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import java.time.format.DateTimeFormatter;
import java.util.List;

@Mapper(componentModel = "spring", imports = { DateTimeFormatter.class })
public interface ActivityFeedMapper {

    @Mapping(target = "activityId", source = "activityId")
    @Mapping(target = "userId", source = "user.id")
    @Mapping(target = "userName", source = "user.fullName")
    @Mapping(target = "userEmail", source = "user.email")
    @Mapping(target = "userAvatarUrl", source = "user.avatar.url")
    @Mapping(target = "relatedItemId", source = "relatedItemId")
    @Mapping(target = "createdAt", expression = "java(activityFeedEntity.getCreatedAt() != null ? activityFeedEntity.getCreatedAt().format(DateTimeFormatter.ISO_LOCAL_DATE_TIME) : null)")
    @Mapping(target = "programName", ignore = true)
    @Mapping(target = "programCoverImgUrl", ignore = true)
    @Mapping(target = "sessionName", ignore = true)
    @Mapping(target = "sessionWeekNumber", ignore = true)
    @Mapping(target = "sessionDayOfWeek", ignore = true)
    @Mapping(target = "isUserLiked", ignore = true)
    @Mapping(target = "likeCount", source = "likesCount")
    ActivityFeedDto toActivityFeedDto(ActivityFeedEntity activityFeedEntity);

    List<ActivityFeedDto> toActivityFeedDtoList(List<ActivityFeedEntity> activityFeedEntities);
}