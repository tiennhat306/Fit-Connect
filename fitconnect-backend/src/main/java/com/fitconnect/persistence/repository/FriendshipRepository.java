package com.fitconnect.persistence.repository;

import com.fitconnect.persistence.domain.entity.FriendshipEntity;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface FriendshipRepository extends JpaRepository<FriendshipEntity, Long> {

        @Query("SELECT f FROM FriendshipEntity f WHERE " +
                        "(f.user1.id = :userId OR f.user2.id = :userId) AND f.status = 'ACCEPTED'")
        Page<FriendshipEntity> findAcceptedFriendshipsByUserId(@Param("userId") Integer userId, Pageable pageable);

        @Query("SELECT f FROM FriendshipEntity f WHERE f.user2.id = :userId AND f.status = 'PENDING'")
        Page<FriendshipEntity> findPendingFriendRequestsByUserId(@Param("userId") Integer userId, Pageable pageable);

        @Query("SELECT f FROM FriendshipEntity f WHERE f.user1.id = :userId AND f.status = 'PENDING'")
        Page<FriendshipEntity> findSentFriendRequestsByUserId(@Param("userId") Integer userId, Pageable pageable);

        @Query("SELECT f FROM FriendshipEntity f WHERE " +
                        "(f.user1.id = :user1Id AND f.user2.id = :user2Id) OR " +
                        "(f.user1.id = :user2Id AND f.user2.id = :user1Id)")
        Optional<FriendshipEntity> findByUserIds(@Param("user1Id") Integer user1Id, @Param("user2Id") Integer user2Id);

        @Query("SELECT f FROM FriendshipEntity f WHERE " +
                        "(f.user1.id = :user1Id AND f.user2.id = :user2Id) OR " +
                        "(f.user1.id = :user2Id AND f.user2.id = :user1Id)")
        List<FriendshipEntity> findAllByUserIds(@Param("user1Id") Integer user1Id, @Param("user2Id") Integer user2Id);

        @Query("SELECT f FROM FriendshipEntity f WHERE " +
                        "((f.user1.id IN :userIds AND f.user2.id = :currentUserId) OR " +
                        "(f.user2.id IN :userIds AND f.user1.id = :currentUserId)) " +
                        "ORDER BY f.friendshipId")
        Page<FriendshipEntity> findByUserIdsInOrderByFriendshipId(
                        @Param("userIds") List<Integer> userIds,
                        @Param("currentUserId") Integer currentUserId,
                        Pageable pageable);

        @Query("SELECT f FROM FriendshipEntity f WHERE " +
                        "((f.user1.id IN :userIds AND f.user2.id = :currentUserId) OR " +
                        "(f.user2.id IN :userIds AND f.user1.id = :currentUserId))")
        List<FriendshipEntity> findAllByUserIdsIn(
                        @Param("userIds") List<Integer> userIds,
                        @Param("currentUserId") Integer currentUserId);
}