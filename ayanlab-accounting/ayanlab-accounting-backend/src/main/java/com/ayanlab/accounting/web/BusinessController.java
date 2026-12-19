package com.ayanlab.accounting.web;

import com.ayanlab.accounting.domain.Business;
import com.ayanlab.accounting.service.BusinessService;
import jakarta.validation.Valid;
import java.util.Map;
import java.util.Set;
import java.util.stream.Collectors;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/accounting/api/business")
public class BusinessController {

    private final BusinessService service;

    public BusinessController(BusinessService service) {
        this.service = service;
    }

    @GetMapping
    public Map<String, Object> get() {
        return view(service.get());
    }

    @PutMapping
    public Map<String, Object> upsert(@Valid @RequestBody Api.BusinessRequest req) {
        Set<String> nexus = req.nexusStates() == null ? Set.of() : req.nexusStates().stream()
                .filter(s -> s != null && !s.isBlank()).collect(Collectors.toSet());
        return view(service.upsert(req.name(), req.stateCode(), req.timezone(), nexus));
    }

    private static Map<String, Object> view(Business b) {
        return Map.of(
                "id", b.getId(),
                "name", b.getName(),
                "stateCode", b.getStateCode(),
                "timezone", b.getTimezone(),
                "nexusStates", b.getNexusStates().stream().sorted().toList());
    }
}
