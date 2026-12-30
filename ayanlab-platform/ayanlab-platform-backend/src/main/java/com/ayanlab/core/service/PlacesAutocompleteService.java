package com.ayanlab.core.service;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ObjectNode;
import com.ayanlab.core.infra.gcp.GcpServiceAccount;
import com.google.auth.oauth2.GoogleCredentials;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Pattern;

/**
 * Address suggestions for sign-up forms, from Google Places (New) Autocomplete.
 *
 * What: suggest(input, languageCode) returns up to 5 suggestions, each with a placeId and a text description.
 * Why: the sign-up form can offer addresses as the user types, without the Google key being sent to the browser.
 * How:
 *  - Input shorter than 3 characters returns nothing, to save calls.
 *  - Without GOOGLE_PLACES_API_KEY the method returns nothing and makes no network call.
 *  - The request goes out with an 8 second timeout. Any failure, including a non-2xx reply, returns an empty
 *    list, so a Google outage never breaks sign-up.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
@Service
public class PlacesAutocompleteService {

    private static final org.slf4j.Logger log = org.slf4j.LoggerFactory.getLogger(PlacesAutocompleteService.class);

    static final int MIN_INPUT_LENGTH = 3;
    static final int MAX_SUGGESTIONS = 5;
    private static final URI ENDPOINT = URI.create("https://places.googleapis.com/v1/places:autocomplete");
    private static final String DETAILS_BASE = "https://places.googleapis.com/v1/places/";
    /** Google place ids are URL-safe tokens; anything else is rejected before a request is made. */
    static final Pattern PLACE_ID = Pattern.compile("[A-Za-z0-9_-]{1,256}");

    private final ObjectMapper mapper = new ObjectMapper();
    private final HttpClient http = HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(5)).build();

    @Value("${GOOGLE_PLACES_API_KEY:}")
    private String apiKey;

    private static final String CLOUD_PLATFORM = "https://www.googleapis.com/auth/cloud-platform";

    /**
     * Auth headers for Places calls. An API key is used when set (GOOGLE_PLACES_API_KEY). Otherwise the platform
     * service account (gcp-service-account.json) gets an OAuth access token with the cloud-platform scope.
     * Returns null when neither is available, so the caller makes no request.
     */
    Map<String, String> authHeaders() {
        if (apiKey != null && !apiKey.isBlank()) {
            return Map.of("X-Goog-Api-Key", apiKey);
        }
        try {
            GcpServiceAccount.Loaded loaded = GcpServiceAccount.load("");
            GoogleCredentials scoped = loaded.credentials().createScoped(List.of(CLOUD_PLATFORM));
            scoped.refreshIfExpired();
            Map<String, String> headers = new LinkedHashMap<>();
            headers.put("Authorization", "Bearer " + scoped.getAccessToken().getTokenValue());
            if (loaded.projectId() != null && !loaded.projectId().isBlank()) {
                headers.put("X-Goog-User-Project", loaded.projectId());
            }
            return headers;
        } catch (Exception e) {
            log.warn("Places: servis hesabı token alınamadı: {}", e.getMessage());
            return null;
        }
    }

    /** Google hata gövdesi: anahtar içermez, yalnızca mesaj için kısaltılır. */
    private static String truncate(String body) {
        if (body == null) return "";
        return body.length() > 400 ? body.substring(0, 400) + "..." : body;
    }

    private static String[] headerPairs(Map<String, String> headers) {
        List<String> pairs = new ArrayList<>();
        headers.forEach((k, v) -> { pairs.add(k); pairs.add(v); });
        return pairs.toArray(String[]::new);
    }

    public List<Map<String, String>> suggest(String input, String languageCode) {
        String q = input == null ? "" : input.trim();
        if (q.length() < MIN_INPUT_LENGTH) {
            return List.of();
        }
        Map<String, String> auth = authHeaders();
        if (auth == null) {
            return List.of();
        }
        try {
            ObjectNode body = mapper.createObjectNode();
            body.put("input", q);
            body.put("languageCode", languageCode == null || languageCode.isBlank() ? "en" : languageCode);
            HttpRequest request = HttpRequest.newBuilder(ENDPOINT)
                    .timeout(Duration.ofSeconds(8))
                    .header("Content-Type", "application/json")
                    .headers(headerPairs(auth))
                    .header("X-Goog-FieldMask", "suggestions.placePrediction.placeId,suggestions.placePrediction.text.text")
                    .POST(HttpRequest.BodyPublishers.ofString(mapper.writeValueAsString(body)))
                    .build();
            HttpResponse<String> response = http.send(request, HttpResponse.BodyHandlers.ofString());
            if (response.statusCode() / 100 != 2) {
                log.warn("Places autocomplete HTTP {}: {}", response.statusCode(), truncate(response.body()));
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
            log.warn("Places autocomplete istek hatası: {}", e.toString());
            return List.of();
        }
    }

    /**
     * Address details for a suggestion picked by the user: street line, city, state, ZIP, county, country and
     * coordinates, read from Google's address components. Empty map when the key is missing, the id is malformed,
     * or Google fails.
     */
    public Map<String, Object> details(String placeId, String languageCode) {
        String id = placeId == null ? "" : placeId.trim();
        Map<String, String> auth = PLACE_ID.matcher(id).matches() ? authHeaders() : null;
        if (auth == null) {
            return Map.of();
        }
        try {
            String lang = languageCode == null || languageCode.isBlank() ? "en" : languageCode;
            HttpRequest request = HttpRequest.newBuilder(URI.create(DETAILS_BASE + id + "?languageCode=" + lang))
                    .timeout(Duration.ofSeconds(8))
                    .headers(headerPairs(auth))
                    .header("X-Goog-FieldMask", "id,formattedAddress,location,addressComponents")
                    .GET()
                    .build();
            HttpResponse<String> response = http.send(request, HttpResponse.BodyHandlers.ofString());
            if (response.statusCode() / 100 != 2) {
                return Map.of();
            }
            return parseDetails(mapper.readTree(response.body()));
        } catch (Exception e) {
            return Map.of();
        }
    }

    /** Google place JSON → flat US address fields. Package-private for tests. */
    static Map<String, Object> parseDetails(JsonNode place) {
        Map<String, String> byType = new HashMap<>();
        for (JsonNode component : place.path("addressComponents")) {
            String longText = component.path("longText").asText("");
            String shortText = component.path("shortText").asText("");
            for (JsonNode type : component.path("types")) {
                byType.putIfAbsent(type.asText(), longText);
                byType.putIfAbsent(type.asText() + "#short", shortText);
            }
        }
        String street = (byType.getOrDefault("street_number", "") + " " + byType.getOrDefault("route", "")).trim();
        String zip = byType.getOrDefault("postal_code", "");
        String suffix = byType.getOrDefault("postal_code_suffix", "");
        String city = firstNonBlank(byType.get("locality"), byType.get("postal_town"),
                byType.get("sublocality"), byType.get("administrative_area_level_3"));

        Map<String, Object> out = new LinkedHashMap<>();
        out.put("placeId", place.path("id").asText(""));
        out.put("formattedAddress", place.path("formattedAddress").asText(""));
        out.put("addressLine1", street);
        out.put("city", city);
        out.put("state", byType.getOrDefault("administrative_area_level_1#short", ""));
        out.put("postalCode", suffix.isBlank() || zip.isBlank() ? zip : zip + "-" + suffix);
        out.put("county", byType.getOrDefault("administrative_area_level_2", ""));
        out.put("countryCode", byType.getOrDefault("country#short", ""));
        out.put("latitude", place.path("location").path("latitude").isNumber()
                ? place.path("location").path("latitude").asDouble() : null);
        out.put("longitude", place.path("location").path("longitude").isNumber()
                ? place.path("location").path("longitude").asDouble() : null);
        return out;
    }

    private static String firstNonBlank(String... values) {
        for (String v : values) {
            if (v != null && !v.isBlank()) return v;
        }
        return "";
    }
}
