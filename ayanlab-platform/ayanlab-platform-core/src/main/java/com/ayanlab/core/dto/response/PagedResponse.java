package com.ayanlab.core.dto.response;

import lombok.*;
import java.util.List;

/**
 * A page of results: the items, the page number and size, the total count and page count, and a
 * last flag. Lets list endpoints return one shape that UIs can paginate.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-25
 */
@Data
@Builder
public class PagedResponse<T> {
    private List<T> content;
    private int page;
    private int size;
    private long totalElements;
    private int totalPages;
    private boolean last;
}
