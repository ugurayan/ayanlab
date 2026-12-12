package com.ayanlab.core.service;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ObjectNode;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/**
 * Address suggestions for sign-up forms via Google Places (New) Autocomplete.
 * The API key stays on the server (GOOGLE_PLACES_API_KEY). Without a key the search returns no suggestions.
 */
@Service
public class PlacesAutocompleteService {

    static final int MIN_INPUT_LENGTH = 3;
    static final int MAX_SUGGESTIONS = 5;
    private static final URI ENDPOINT = URI.create("https://places.googleapis.com/v1/places:autocomplete");

    private final ObjectMapper mapper = new ObjectMapper();
    private final HttpClient http = HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(5)).build();

    @Value("${GOOGLE_PLACES_API_KEY:}")
    private String apiKey;

    public List<Map<String, String>> suggest(String input, String languageCode) {
        String q = input == null ? "" : input.trim();
        if (q.length() < MIN_INPUT_LENGTH || apiKey == null || apiKey.isBlank()) {
            return List.of();
        }
        try {
            ObjectNode body = mapper.createObjectNode();
            body.put("input", q);
            body.put("languageCode", languageCode == null || languageCode.isBlank() ? "en" : languageCode);
            HttpRequest request = HttpRequest.newBuilder(ENDPOINT)
                    .timeout(Duration.ofSeconds(8))
                    .header("Content-Type", "application/json")
                    .header("X-Goog-Api-Key", apiKey)
                    .header("X-Goog-FieldMask", "suggestions.placePrediction.placeId,suggestions.placePrediction.text.text")
                    .POST(HttpRequest.BodyPublishers.ofString(mapper.writeValueAsString(body)))
                    .build();
            HttpResponse<String> response = http.send(request, HttpResponse.BodyHandlers.ofString());
            if (response.statusCode() / 100 != 2) {
                return List.of();
            }
            JsonNode suggestions = mapper.readTree(response.body()).path("suggestions");
            List<Map<String, String>> out = new ArrayList<>();
            for (JsonNode s : suggestions) {
                JsonNode prediction = s.path("placePrediction");
                String text = prediction.path("text").path("text").asText("");
                if (text.isBlank()) continue;
                out.add(Map.of("placeId", prediction.path("placeId").asText(""), "description", text));
                if (out.size() == MAX_SUGGESTIONS) break;
            }
            return out;
        } catch (Exception e) {
            return List.of();
        }
    }
}
