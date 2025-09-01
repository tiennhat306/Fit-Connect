package com.fitconnect.mapper;

import com.fitconnect.persistence.domain.dto.friendship.UserRecommendationDto;
import com.fitconnect.persistence.domain.entity.UserEntity;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import java.util.List;

@Mapper(componentModel = "spring")
public interface UserRecommendationMapper {

    @Mapping(target = "userId", source = "id")
    @Mapping(target = "userName", source = "fullName")
    @Mapping(target = "userEmail", source = "email")
    @Mapping(target = "userAvatarUrl", expression = "java(userEntity.getAvatar() != null ? userEntity.getAvatar().getUrl() : null)")
    UserRecommendationDto toUserRecommendationDto(UserEntity userEntity);

    List<UserRecommendationDto> toUserRecommendationDtoList(List<UserEntity> userEntities);
}