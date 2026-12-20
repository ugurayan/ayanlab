package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.Post;
import com.ayanlab.crm.backend.domain.PostAttachment;
import com.ayanlab.crm.backend.domain.PostComment;
import com.ayanlab.crm.backend.domain.PostLike;
import com.ayanlab.crm.backend.dto.CrmDtos.CommentRequest;
import com.ayanlab.crm.backend.dto.CrmDtos.AttachmentRef;
import com.ayanlab.crm.backend.dto.CrmDtos.PostRequest;
import com.ayanlab.crm.backend.domain.CrmEnums.RecordType;
import com.ayanlab.crm.backend.repository.PostAttachmentRepository;
import com.ayanlab.crm.backend.repository.PostCommentRepository;
import com.ayanlab.crm.backend.repository.PostLikeRepository;
import com.ayanlab.crm.backend.repository.PostRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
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
    private final PostAttachmentRepository attachments;
    private final RecordLookup lookup;
    private final AccessService access;

    @Transactional(readOnly = true)
    public List<Map<String, Object>> feed(CrmScope s) {
        List<Post> all = posts.findByOrgIdOrderByCreatedAtDesc(s.orgId());
        Map<UUID, Long> commentCounts = comments.findByOrgIdOrderByCreatedAtDesc(s.orgId()).stream()
                .collect(Collectors.groupingBy(PostComment::getPostId, Collectors.counting()));
        Map<UUID, Long> likeCounts = likes.findByOrgIdOrderByCreatedAtDesc(s.orgId()).stream()
                .collect(Collectors.groupingBy(PostLike::getPostId, Collectors.counting()));
        Set<UUID> likedByMe = likes.findByOrgIdAndProfileId(s.orgId(), s.profileId()).stream()
                .map(PostLike::getPostId).collect(Collectors.toSet());
        Map<UUID, List<Map<String, Object>>> attached = visibleAttachments(s, all.stream().map(Post::getId).toList());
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
                    row.put("attachments", attached.getOrDefault(p.getId(), List.of()));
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
        Post saved = posts.save(p);
        // Every attached record must exist and be readable by the author; otherwise the post is refused.
        if (r.attachments() != null) {
            for (AttachmentRef ref : r.attachments()) {
                if (ref == null || ref.type() == null || ref.id() == null) continue;
                UUID owner = lookup.ownerOf(s, ref.type(), ref.id());
                access.requireView(s, ref.type(), ref.id(), owner);
                PostAttachment a = new PostAttachment();
                a.setOrgId(s.orgId());
                a.setOwnerProfileId(s.profileId());
                a.setCreatedBy(s.profileId());
                a.setUpdatedBy(s.profileId());
                a.setPostId(saved.getId());
                a.setRecordType(ref.type());
                a.setRecordId(ref.id());
                attachments.save(a);
            }
        }
        return saved;
    }

    /** Attachments per post, keeping only records the caller can read. Records that were deleted are skipped. */
    private Map<UUID, List<Map<String, Object>>> visibleAttachments(CrmScope s, List<UUID> postIds) {
        Map<UUID, List<Map<String, Object>>> out = new HashMap<>();
        if (postIds.isEmpty()) return out;
        for (PostAttachment a : attachments.findByOrgIdAndPostIdIn(s.orgId(), postIds)) {
            try {
                UUID owner = lookup.ownerOf(s, a.getRecordType(), a.getRecordId());
                if (!access.canView(s, a.getRecordType(), a.getRecordId(), owner)) continue;
                Map<String, Object> item = new HashMap<>();
                item.put("type", a.getRecordType());
                item.put("id", a.getRecordId());
                item.put("label", lookup.label(s, a.getRecordType(), a.getRecordId()));
                out.computeIfAbsent(a.getPostId(), k -> new ArrayList<>()).add(item);
            } catch (ResourceNotFoundException gone) {
                // The attached record was deleted; the post stays, the chip disappears.
            }
        }
        return out;
    }

    @Transactional
    public void delete(CrmScope s, UUID id) {
        Post p = load(s, id);
        if (!s.admin() && !s.profileId().equals(p.getAuthorProfileId())) {
            throw new BadRequestException("Only the author or an administrator can delete this post");
        }
        comments.deleteByOrgIdAndPostId(s.orgId(), id);
        likes.deleteByOrgIdAndPostId(s.orgId(), id);
        attachments.deleteByOrgIdAndPostId(s.orgId(), id);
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
