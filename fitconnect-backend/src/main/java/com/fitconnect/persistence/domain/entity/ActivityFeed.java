package com.fitconnect.persistence.domain.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.List;

@Entity
@Table(name = "activity_feed")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class ActivityFeed {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "activity_id")
    private Integer activityId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id", nullable = false)
    private UserEntity user;

    @Column(name = "activity_type", nullable = false)
    private String activityType;

    @Column(name = "related_item_id")
    private Integer relatedItemId;

    @Column(name = "message")
    private String message;

    @Column(name = "likes_count")
    private Integer likesCount = 0;

    @Column(name = "created_at")
    private LocalDateTime createdAt;

    @OneToMany(mappedBy = "activityFeed", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<ActivityFeedLikes> likes;
}