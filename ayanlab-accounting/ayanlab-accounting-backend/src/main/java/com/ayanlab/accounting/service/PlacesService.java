package com.ayanlab.accounting.service;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.MissingNode;
import java.net.URI;
import java.net.URLEncoder;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.time.Duration;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Pattern;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

/**
 * Adres arama ve adres detayı. Google anahtarı platformda tutulur; bu servis platformun
 * /core/api/places uçlarını kullanıcının token'ıyla çağırır (uçlar oturum ister).
 * Token yoksa veya platform erişilemezse boş sonuç döner, depo formu yine çalışır.
 */
@Service
public class PlacesService {

    private static final Logger log = LoggerFactory.getLogger(PlacesService.class);
    static final int MIN_INPUT = 3;
    private static final Pattern PLACE_ID = Pattern.compile("[A-Za-z0-9_-]{1,256}");

    private final ObjectMapper mapper = new ObjectMapper();
    private final HttpClient http = HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(5)).build();
    private final String baseUrl;

    public PlacesService(@Value("${platform.api-url:http://localhost:8102}") String baseUrl) {
        this.baseUrl = baseUrl.endsWith("/") ? baseUrl.substring(0, baseUrl.length() - 1) : baseUrl;
    }

    /** En fazla 5 öneri: {placeId, description}. 3 karakterden kısa girdide istek yapılmaz. */
    public List<Map<String, Object>> autocomplete(String input, String lang, String authorization) {
        String q = input == null ? "" : input.trim();
        if (q.length() < MIN_INPUT) {
            return List.of();
        }
        JsonNode data = get("/core/api/places/autocomplete?input=" + encode(q) + langParam(lang), authorization);
        List<Map<String, Object>> out = new ArrayList<>();
        for (JsonNode s : data) {
            out.add(Map.of("placeId", s.path("placeId").asText(""), "description", s.path("description").asText("")));
        }
        return out;
    }

    /** Seçilen önerinin adres alanları (addressLine1, city, state, postalCode, latitude, longitude...). */
    public Map<String, Object> details(String placeId, String lang, String authorization) {
        String id = placeId == null ? "" : placeId.trim();
        if (!PLACE_ID.matcher(id).matches()) {
            return Map.of();
        }
        JsonNode data = get("/core/api/places/details?placeId=" + encode(id) + langParam(lang), authorization);
        if (!data.isObject()) {
            return Map.of();
        }
        return mapper.convertValue(data, new TypeReference<LinkedHashMap<String, Object>>() {
        });
    }

    /** Platform uçları oturum ister: kullanıcının bearer token'ı olduğu gibi iletilir. Token yoksa çağrı yapılmaz. */
    private JsonNode get(String pathAndQuery, String authorization) {
        if (authorization == null || !authorization.regionMatches(true, 0, "Bearer ", 0, 7)) {
            return MissingNode.getInstance();
        }
        try {
            HttpRequest request = HttpRequest.newBuilder(URI.create(baseUrl + pathAndQuery))
                    .timeout(Duration.ofSeconds(10))
                    .header("Authorization", authorization)
                    .GET()
                    .build();
            HttpResponse<String> response = http.send(request, HttpResponse.BodyHandlers.ofString());
            if (response.statusCode() / 100 != 2) {
                log.warn("Places call failed with status {}", response.statusCode());
                return MissingNode.getInstance();
            }
            return mapper.readTree(response.body()).path("data");
        } catch (Exception e) {
            log.warn("Places call failed: {}", e.getMessage());
            return MissingNode.getInstance();
        }
    }

    private static String langParam(String lang) {
        return lang == null || lang.isBlank() ? "" : "&lang=" + encode(lang);
    }

    private static String encode(String v) {
        return URLEncoder.encode(v, StandardCharsets.UTF_8);
    }
}
