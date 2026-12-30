package com.ayanlab.core.controller;

import com.ayanlab.core.service.PlacesAutocompleteService;
import com.ayanlab.core.constant.ApiPathPrefixes;
import com.ayanlab.core.dto.response.ApiResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

/**
 * Address autocomplete (GET /core/api/places/autocomplete) and details (GET /core/api/places/details). Public in
 * SecurityConfig, so they work before sign-in (for example during sign-up).
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
@RestController
@RequestMapping(ApiPathPrefixes.CORE + "/places")
@RequiredArgsConstructor
public class PlacesController {

    private final PlacesAutocompleteService placesService;

    /** Address details for a picked suggestion (street, city, state, ZIP, coordinates). Public, like autocomplete. */
    @GetMapping("/details")
    public ResponseEntity<ApiResponse<Map<String, Object>>> details(
            @RequestParam(name = "placeId") String placeId,
            @RequestParam(name = "lang", required = false) String lang) {
        return ResponseEntity.ok(ApiResponse.ok(placesService.details(placeId, lang)));
    }

    /** Address suggestions (max 5, needs at least 3 characters). Public: used on sign-up forms. */
    @GetMapping("/autocomplete")
    public ResponseEntity<ApiResponse<List<Map<String, String>>>> autocomplete(
            @RequestParam(name = "input", defaultValue = "") String input,
            @RequestParam(name = "lang", required = false) String lang) {
        return ResponseEntity.ok(ApiResponse.ok(placesService.suggest(input, lang)));
    }
}
