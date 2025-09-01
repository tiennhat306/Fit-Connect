package com.fitconnect.persistence.domain.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;
import java.util.List;

@Data
@EqualsAndHashCode
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "activity_feed")
@ToString(exclude = { "user", "likes" })
public class ActivityFeedEntity {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "activity_id")
    private Integer activityId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id")
    private UserEntity user;

    @Column(name = "activity_type")
    private String activityType;

    @Column(name = "related_item_id")
    private Integer relatedItemId;

    private String message;

    @Column(name = "likes_count")
    private Integer likesCount = 0;

    @Column(name = "created_at")
    private LocalDateTime createdAt;

    @OneToMany(mappedBy = "activityFeed", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<ActivityFeedLikes> likes;

    @PrePersist
    public void prePersist() {
        createdAt = LocalDateTime.now();
    }
}