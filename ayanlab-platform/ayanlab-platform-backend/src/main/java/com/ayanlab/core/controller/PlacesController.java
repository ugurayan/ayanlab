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

@RestController
@RequestMapping(ApiPathPrefixes.CORE + "/places")
@RequiredArgsConstructor
public class PlacesController {

    private final PlacesAutocompleteService placesService;

    /** Address suggestions (max 5, needs at least 3 characters). Public: used on sign-up forms. */
    @GetMapping("/autocomplete")
    public ResponseEntity<ApiResponse<List<Map<String, String>>>> autocomplete(
            @RequestParam(name = "input", defaultValue = "") String input,
            @RequestParam(name = "lang", required = false) String lang) {
        return ResponseEntity.ok(ApiResponse.ok(placesService.suggest(input, lang)));
    }
}
