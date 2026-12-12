package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.CrmEnums.*;
import com.ayanlab.crm.backend.domain.Opportunity;
import com.ayanlab.crm.backend.domain.Quote;
import com.ayanlab.crm.backend.domain.Reminder;
import com.ayanlab.crm.backend.domain.SalesOrder;
import com.ayanlab.crm.backend.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.time.YearMonth;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

/** Dashboard and reports. Every figure only includes records the caller is allowed to see. */
@Service
@RequiredArgsConstructor
public class ReportService {

    private final CompanyRepository companies;
    private final ContactRepository contacts;
    private final OpportunityRepository opportunities;
    private final QuoteRepository quotes;
    private final SalesOrderRepository orders;
    private final ReminderRepository reminders;
    private final NoteRepository notes;
    private final AccessService access;
    private final RecordLookup lookup;

    @Transactional(readOnly = true)
    public Map<String, Object> dashboard(CrmScope s) {
        long companyCount = companies.findByOrgIdOrderByNameAsc(s.orgId()).stream()
                .filter(c -> access.canView(s, RecordType.COMPANY, c.getId(), c.getOwnerProfileId())).count();
        long contactCount = contacts.findByOrgIdOrderByLastNameAscFirstNameAsc(s.orgId()).stream()
                .filter(c -> access.canView(s, RecordType.CONTACT, c.getId(), c.getOwnerProfileId())).count();
        List<Opportunity> visibleOpps = visibleOpportunities(s);
        List<Quote> visibleQuotes = visibleQuotes(s);
        List<SalesOrder> visibleOrders = visibleOrders(s, OrderDirection.CUSTOMER);

        BigDecimal openPipeline = BigDecimal.ZERO;
        BigDecimal weighted = BigDecimal.ZERO;
        BigDecimal won = BigDecimal.ZERO;
        for (Opportunity o : visibleOpps) {
            if (o.getStatus() == OpportunityStatus.OPEN) {
                openPipeline = openPipeline.add(o.getExpectedAmount());
                weighted = weighted.add(o.getExpectedAmount().multiply(BigDecimal.valueOf(o.getProbability()))
                        .divide(BigDecimal.valueOf(100), 2, RoundingMode.HALF_UP));
            } else if (o.getStatus() == OpportunityStatus.WON) {
                won = won.add(o.getExpectedAmount());
            }
        }
        long openQuotes = visibleQuotes.stream()
                .filter(q -> q.getStatus() == QuoteStatus.DRAFT || q.getStatus() == QuoteStatus.SENT).count();
        YearMonth thisMonth = YearMonth.now();
        BigDecimal ordersThisMonth = visibleOrders.stream()
                .filter(o -> o.getOrderDate() != null && YearMonth.from(o.getOrderDate()).equals(thisMonth))
                .map(SalesOrder::getTotal).reduce(BigDecimal.ZERO, BigDecimal::add);

        Map<String, Object> result = new LinkedHashMap<>();
        result.put("companies", companyCount);
        result.put("contacts", contactCount);
        result.put("openOpportunities", visibleOpps.stream().filter(o -> o.getStatus() == OpportunityStatus.OPEN).count());
        result.put("openPipelineValue", openPipeline);
        result.put("weightedPipelineValue", weighted);
        result.put("wonValue", won);
        result.put("openQuotes", openQuotes);
        result.put("ordersThisMonth", ordersThisMonth);
        result.put("pipeline", pipelineRows(visibleOpps));
        result.put("upcomingReminders", reminders.findTop5ByOrgIdAndDoneFalseOrderByDueAtAsc(s.orgId()).stream()
                .limit(5).toList());
        result.put("recentNotes", recentVisibleNotes(s));
        return result;
    }

    @Transactional(readOnly = true)
    public List<Map<String, Object>> pipeline(CrmScope s) {
        return pipelineRows(visibleOpportunities(s));
    }

    @Transactional(readOnly = true)
    public List<Map<String, Object>> revenue(CrmScope s, int months) {
        int span = Math.max(1, Math.min(months, 24));
        YearMonth end = YearMonth.now();
        List<SalesOrder> customerOrders = visibleOrders(s, OrderDirection.CUSTOMER);
        List<Map<String, Object>> rows = new ArrayList<>();
        for (int i = span - 1; i >= 0; i--) {
            YearMonth ym = end.minusMonths(i);
            BigDecimal amount = BigDecimal.ZERO;
            long count = 0;
            for (SalesOrder o : customerOrders) {
                LocalDate d = o.getOrderDate();
                if (d != null && YearMonth.from(d).equals(ym) && o.getStatus() != OrderStatus.CANCELLED) {
                    amount = amount.add(o.getTotal());
                    count++;
                }
            }
            Map<String, Object> row = new LinkedHashMap<>();
            row.put("month", ym.toString());
            row.put("orders", count);
            row.put("amount", amount);
            rows.add(row);
        }
        return rows;
    }

    private List<Map<String, Object>> pipelineRows(List<Opportunity> opps) {
        List<Map<String, Object>> rows = new ArrayList<>();
        for (OpportunityService.Stage stage : OpportunityService.STAGES) {
            List<Opportunity> inStage = opps.stream().filter(o -> stage.name().equals(o.getStage())).toList();
            BigDecimal amount = inStage.stream().map(Opportunity::getExpectedAmount)
                    .reduce(BigDecimal.ZERO, BigDecimal::add);
            Map<String, Object> row = new LinkedHashMap<>();
            row.put("stage", stage.name());
            row.put("probability", stage.probability());
            row.put("count", inStage.size());
            row.put("amount", amount);
            rows.add(row);
        }
        return rows;
    }

    private List<Opportunity> visibleOpportunities(CrmScope s) {
        return opportunities.findByOrgIdOrderByUpdatedAtDesc(s.orgId()).stream()
                .filter(o -> access.canView(s, RecordType.OPPORTUNITY, o.getId(), o.getOwnerProfileId())).toList();
    }

    private List<Quote> visibleQuotes(CrmScope s) {
        return quotes.findByOrgIdOrderByCreatedAtDesc(s.orgId()).stream()
                .filter(q -> access.canView(s, RecordType.QUOTE, q.getId(), q.getOwnerProfileId())).toList();
    }

    private List<SalesOrder> visibleOrders(CrmScope s, OrderDirection direction) {
        return orders.findByOrgIdAndDirectionOrderByOrderDateDescCreatedAtDesc(s.orgId(), direction).stream()
                .filter(o -> access.canView(s, RecordType.ORDER, o.getId(), o.getOwnerProfileId())).toList();
    }

    private List<Map<String, Object>> recentVisibleNotes(CrmScope s) {
        List<Map<String, Object>> out = new ArrayList<>();
        for (var note : notes.findTop10ByOrgIdOrderByCreatedAtDesc(s.orgId())) {
            try {
                UUID owner = lookup.ownerOf(s, note.getRecordType(), note.getRecordId());
                if (!access.canView(s, note.getRecordType(), note.getRecordId(), owner)) continue;
            } catch (ResourceNotFoundException e) {
                continue;
            }
            Map<String, Object> row = new LinkedHashMap<>();
            row.put("id", note.getId());
            row.put("recordType", note.getRecordType());
            row.put("recordId", note.getRecordId());
            row.put("body", note.getBody());
            row.put("createdAt", note.getCreatedAt());
            row.put("authorProfileId", note.getOwnerProfileId());
            out.add(row);
        }
        return out;
    }
}
