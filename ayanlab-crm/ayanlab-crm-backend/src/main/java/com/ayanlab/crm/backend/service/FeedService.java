package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.Post;
import com.ayanlab.crm.backend.domain.PostComment;
import com.ayanlab.crm.backend.domain.PostLike;
import com.ayanlab.crm.backend.dto.CrmDtos.CommentRequest;
import com.ayanlab.crm.backend.dto.CrmDtos.PostRequest;
import com.ayanlab.crm.backend.repository.PostCommentRepository;
import com.ayanlab.crm.backend.repository.PostLikeRepository;
import com.ayanlab.crm.backend.repository.PostRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.UUID;
import java.util.function.Function;
import java.util.stream.Collectors;

import static com.ayanlab.crm.backend.service.CrmValidation.*;

/** News feed (Teamgram "Haber akışı"): posts, comments and likes. Pinned posts come first. */
@Service
@RequiredArgsConstructor
public class FeedService {

    private final PostRepository posts;
    private final PostCommentRepository comments;
    private final PostLikeRepository likes;

    @Transactional(readOnly = true)
    public List<Map<String, Object>> feed(CrmScope s) {
        List<Post> all = posts.findByOrgIdOrderByCreatedAtDesc(s.orgId());
        Map<UUID, Long> commentCounts = comments.findByOrgIdOrderByCreatedAtDesc(s.orgId()).stream()
                .collect(Collectors.groupingBy(PostComment::getPostId, Collectors.counting()));
        Map<UUID, Long> likeCounts = likes.findByOrgIdOrderByCreatedAtDesc(s.orgId()).stream()
                .collect(Collectors.groupingBy(PostLike::getPostId, Collectors.counting()));
        Set<UUID> likedByMe = likes.findByOrgIdAndProfileId(s.orgId(), s.profileId()).stream()
                .map(PostLike::getPostId).collect(Collectors.toSet());
        return all.stream()
                .sorted((a, b) -> Boolean.compare(Boolean.TRUE.equals(b.getPinned()), Boolean.TRUE.equals(a.getPinned())))
                .map(p -> {
                    Map<String, Object> row = new HashMap<>();
                    row.put("id", p.getId());
                    row.put("body", p.getBody());
                    row.put("authorProfileId", p.getAuthorProfileId());
                    row.put("relatedType", p.getRelatedType());
                    row.put("relatedId", p.getRelatedId());
                    row.put("pinned", Boolean.TRUE.equals(p.getPinned()));
                    row.put("createdAt", p.getCreatedAt());
                    row.put("commentCount", commentCounts.getOrDefault(p.getId(), 0L));
                    row.put("likeCount", likeCounts.getOrDefault(p.getId(), 0L));
                    row.put("likedByMe", likedByMe.contains(p.getId()));
                    return row;
                }).toList();
    }

    @Transactional
    public Post create(CrmScope s, PostRequest r) {
        Post p = new Post();
        p.setOrgId(s.orgId());
        p.setOwnerProfileId(s.profileId());
        p.setCreatedBy(s.profileId());
        p.setUpdatedBy(s.profileId());
        p.setAuthorProfileId(s.profileId());
        p.setBody(required(r.body(), "Post body"));
        p.setRelatedType(trimOrNull(r.relatedType()));
        p.setRelatedId(r.relatedId());
        p.setPinned(Boolean.TRUE.equals(r.pinned()));
        return posts.save(p);
    }

    @Transactional
    public void delete(CrmScope s, UUID id) {
        Post p = load(s, id);
        if (!s.admin() && !s.profileId().equals(p.getAuthorProfileId())) {
            throw new BadRequestException("Only the author or an administrator can delete this post");
        }
        comments.deleteByOrgIdAndPostId(s.orgId(), id);
        likes.deleteByOrgIdAndPostId(s.orgId(), id);
        posts.delete(p);
    }

    @Transactional(readOnly = true)
    public List<PostComment> comments(CrmScope s, UUID postId) {
        load(s, postId);
        return comments.findByOrgIdAndPostIdOrderByCreatedAtAsc(s.orgId(), postId);
    }

    @Transactional
    public PostComment addComment(CrmScope s, UUID postId, CommentRequest r) {
        load(s, postId);
        PostComment c = new PostComment();
        c.setOrgId(s.orgId());
        c.setOwnerProfileId(s.profileId());
        c.setCreatedBy(s.profileId());
        c.setUpdatedBy(s.profileId());
        c.setPostId(postId);
        c.setAuthorProfileId(s.profileId());
        c.setBody(required(r.body(), "Comment"));
        return comments.save(c);
    }

    /** Toggles the caller's like. Returns the new state. */
    @Transactional
    public Map<String, Object> toggleLike(CrmScope s, UUID postId) {
        load(s, postId);
        var existing = likes.findByOrgIdAndPostIdAndProfileId(s.orgId(), postId, s.profileId());
        boolean liked;
        if (existing.isPresent()) {
            likes.delete(existing.get());
            liked = false;
        } else {
            PostLike like = new PostLike();
            like.setOrgId(s.orgId());
            like.setOwnerProfileId(s.profileId());
            like.setCreatedBy(s.profileId());
            like.setUpdatedBy(s.profileId());
            like.setPostId(postId);
            like.setProfileId(s.profileId());
            likes.save(like);
            liked = true;
        }
        return Map.of("liked", liked);
    }

    Post load(CrmScope s, UUID id) {
        return posts.findById(id).filter(p -> p.getOrgId().equals(s.orgId()))
                .orElseThrow(() -> new ResourceNotFoundException("Post", "id", id));
    }
}
