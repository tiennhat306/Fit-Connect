package com.fitconnect.persistence.domain.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

@Data
@EqualsAndHashCode
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "users")
@ToString(exclude = { "siteReviews", "reviewReactions", "travelPlans", "siteEntities", "siteReactions", "reports",
        "avatar", "userWorkoutHistories", "friendshipsAsUser1", "friendshipsAsUser2", "activityFeeds" })
public class UserEntity {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    private String email;

    private String password;

    private String nickname;

    @Column(name = "enabled")
    private boolean enabled = false;

    private String fullName;

    private String gender;

    private String phoneNumber;

    @Column(name = "birth_date")
    private LocalDate birthDate;

    private String address;

    @Column(name = "social_url")
    private String socialUrl;

    private Double score;

    @Column(name = "created_at")
    private LocalDateTime createdAt;

    @Column(name = "updated_at")
    private LocalDateTime updatedAt;

    @OneToOne(cascade = CascadeType.ALL, fetch = FetchType.LAZY, orphanRemoval = true)
    @JoinColumn(name = "avatar_id", referencedColumnName = "id")
    private FileEntity avatar;

    // New relationships for workout planning system
    @OneToMany(mappedBy = "user", fetch = FetchType.LAZY)
    private List<UserWorkoutHistoryEntity> userWorkoutHistories;

    @OneToMany(mappedBy = "user1", fetch = FetchType.LAZY)
    private List<FriendshipEntity> friendshipsAsUser1;

    @OneToMany(mappedBy = "user2", fetch = FetchType.LAZY)
    private List<FriendshipEntity> friendshipsAsUser2;

    @OneToMany(mappedBy = "user", fetch = FetchType.LAZY)
    private List<ActivityFeedEntity> activityFeeds;

    @PrePersist
    public void prePersist() {
        createdAt = LocalDateTime.now();
    }

    @PreUpdate
    public void preUpdate() {
        updatedAt = LocalDateTime.now();
    }
}