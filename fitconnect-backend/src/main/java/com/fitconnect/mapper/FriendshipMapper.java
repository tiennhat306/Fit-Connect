package com.fitconnect.mapper;

import com.fitconnect.persistence.domain.dto.friendship.FriendshipDto;
import com.fitconnect.persistence.domain.entity.FriendshipEntity;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.ArrayList;

@Mapper(componentModel = "spring", imports = { DateTimeFormatter.class })
public interface FriendshipMapper {

    @Mapping(target = "userId", expression = "java(friendshipEntity.getUser1().getId().equals(currentUserId) ? friendshipEntity.getUser2().getId() : friendshipEntity.getUser1().getId())")
    @Mapping(target = "userName", expression = "java(friendshipEntity.getUser1().getId().equals(currentUserId) ? friendshipEntity.getUser2().getFullName() : friendshipEntity.getUser1().getFullName())")
    @Mapping(target = "userEmail", expression = "java(friendshipEntity.getUser1().getId().equals(currentUserId) ? friendshipEntity.getUser2().getEmail() : friendshipEntity.getUser1().getEmail())")
    @Mapping(target = "userAvatarUrl", expression = "java(friendshipEntity.getUser1().getId().equals(currentUserId) ? friendshipEntity.getUser2().getAvatar().getUrl() : friendshipEntity.getUser1().getAvatar().getUrl())")
    @Mapping(target = "initiatedAt", expression = "java(friendshipEntity.getInitiatedAt() != null ? friendshipEntity.getInitiatedAt().format(DateTimeFormatter.ISO_LOCAL_DATE_TIME) : null)")
    @Mapping(target = "respondedAt", expression = "java(friendshipEntity.getRespondedAt() != null ? friendshipEntity.getRespondedAt().format(DateTimeFormatter.ISO_LOCAL_DATE_TIME) : null)")
    FriendshipDto toFriendshipDto(FriendshipEntity friendshipEntity, Integer currentUserId);

    default List<FriendshipDto> toFriendshipDtoList(List<FriendshipEntity> friendshipEntities, Integer currentUserId) {
        if (friendshipEntities == null) {
            return new ArrayList<>();
        }
        List<FriendshipDto> result = new ArrayList<>();
        for (FriendshipEntity entity : friendshipEntities) {
            result.add(toFriendshipDto(entity, currentUserId));
        }
        return result;
    }

    default ArrayList<FriendshipDto> createFriendshipDtoList() {
        return new ArrayList<>();
    }
}