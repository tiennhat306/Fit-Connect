package com.fitconnect.partner;

import com.fitconnect.common.paging.PageDto;
import com.fitconnect.common.utils.RequestUtils;
import com.fitconnect.persistence.domain.dto.friendship.FriendshipDto;
import com.fitconnect.persistence.domain.dto.friendship.UserRecommendationDto;
import com.fitconnect.plan.dto.AIRecommendFriendRequest;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/friendships")
@RequiredArgsConstructor
public class FriendshipController {
    private final FriendshipService friendshipService;
    private final RequestUtils requestUtils;

    @GetMapping("/current")
    public PageDto<FriendshipDto> getCurrentFriends(
            @RequestParam(defaultValue = "0") Integer offset,
            @RequestParam(defaultValue = "10") Integer limit) {
        Integer userId = requestUtils.getUserIdCurrentRequest();
        return friendshipService.getCurrentFriends(userId, offset, limit);
    }

    @GetMapping("/pending")
    public PageDto<FriendshipDto> getPendingFriendRequests(
            @RequestParam(defaultValue = "0") Integer offset,
            @RequestParam(defaultValue = "10") Integer limit) {
        Integer userId = requestUtils.getUserIdCurrentRequest();
        return friendshipService.getPendingFriendRequests(userId, offset, limit);
    }

    @PostMapping("/ai-recommend")
    public PageDto<UserRecommendationDto> getAIRecommendedFriends(
            @RequestBody AIRecommendFriendRequest request) {
        return friendshipService.getAIRecommendedFriends(request);
    }

    @PostMapping("/send-request")
    public ResponseEntity<Boolean> sendFriendRequest(@RequestParam Integer toUserId) {
        Integer fromUserId = requestUtils.getUserIdCurrentRequest();
        boolean result = friendshipService.sendFriendRequest(fromUserId, toUserId);
        return ResponseEntity.ok(result);
    }

    @PostMapping("/{friendshipId}/accept")
    public ResponseEntity<Boolean> acceptFriendRequest(@PathVariable Long friendshipId) {
        Integer userId = requestUtils.getUserIdCurrentRequest();
        boolean result = friendshipService.acceptFriendRequest(userId, friendshipId);
        return ResponseEntity.ok(result);
    }

    @PostMapping("/{friendshipId}/reject")
    public ResponseEntity<Boolean> rejectFriendRequest(@PathVariable Long friendshipId) {
        Integer userId = requestUtils.getUserIdCurrentRequest();
        boolean result = friendshipService.rejectFriendRequest(userId, friendshipId);
        return ResponseEntity.ok(result);
    }
}