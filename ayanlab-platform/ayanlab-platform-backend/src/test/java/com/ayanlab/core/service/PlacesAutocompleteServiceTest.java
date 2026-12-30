package com.ayanlab.core.service;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.fasterxml.jackson.databind.ObjectMapper;
import java.util.Map;
import org.junit.jupiter.api.Test;

class PlacesAutocompleteServiceTest {

    private final ObjectMapper mapper = new ObjectMapper();

    @Test
    void parsesUsAddressComponentsIntoFlatFields() throws Exception {
        var place = mapper.readTree("""
                {"id":"ChIJabc_123-x","formattedAddress":"1600 Amphitheatre Pkwy, Mountain View, CA 94043, USA",
                 "location":{"latitude":37.4220,"longitude":-122.0841},
                 "addressComponents":[
                   {"longText":"1600","shortText":"1600","types":["street_number"]},
                   {"longText":"Amphitheatre Parkway","shortText":"Amphitheatre Pkwy","types":["route"]},
                   {"longText":"Mountain View","shortText":"Mountain View","types":["locality","political"]},
                   {"longText":"Santa Clara County","shortText":"Santa Clara County","types":["administrative_area_level_2"]},
                   {"longText":"California","shortText":"CA","types":["administrative_area_level_1"]},
                   {"longText":"94043","shortText":"94043","types":["postal_code"]},
                   {"longText":"1234","shortText":"1234","types":["postal_code_suffix"]},
                   {"longText":"United States","shortText":"US","types":["country"]}
                 ]}""");
        Map<String, Object> out = PlacesAutocompleteService.parseDetails(place);
        assertEquals("ChIJabc_123-x", out.get("placeId"));
        assertEquals("1600 Amphitheatre Parkway", out.get("addressLine1"));
        assertEquals("Mountain View", out.get("city"));
        assertEquals("CA", out.get("state"));
        assertEquals("94043-1234", out.get("postalCode"));
        assertEquals("Santa Clara County", out.get("county"));
        assertEquals("US", out.get("countryCode"));
        assertEquals(37.4220, (Double) out.get("latitude"), 1e-6);
        assertEquals(-122.0841, (Double) out.get("longitude"), 1e-6);
    }

    @Test
    void missingPartsBecomeEmptyStringsAndNullCoordinates() throws Exception {
        var place = mapper.readTree("""
                {"id":"p1","addressComponents":[{"longText":"Main St","shortText":"Main St","types":["route"]}]}""");
        Map<String, Object> out = PlacesAutocompleteService.parseDetails(place);
        assertEquals("Main St", out.get("addressLine1"));
        assertEquals("", out.get("city"));
        assertEquals("", out.get("postalCode"));
        assertNull(out.get("latitude"));
    }

    @Test
    void rejectsMalformedPlaceIds() {
        assertTrue(PlacesAutocompleteService.PLACE_ID.matcher("ChIJ-_09az").matches());
        assertFalse(PlacesAutocompleteService.PLACE_ID.matcher("../x").matches());
        assertFalse(PlacesAutocompleteService.PLACE_ID.matcher("a?b=c").matches());
        assertFalse(PlacesAutocompleteService.PLACE_ID.matcher("").matches());
    }
}
