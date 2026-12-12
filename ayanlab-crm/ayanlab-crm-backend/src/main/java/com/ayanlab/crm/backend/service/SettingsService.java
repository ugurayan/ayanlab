package com.ayanlab.crm.backend.service;

import com.ayanlab.crm.backend.domain.Feedback;
import com.ayanlab.crm.backend.domain.Preference;
import com.ayanlab.crm.backend.repository.FeedbackRepository;
import com.ayanlab.crm.backend.repository.PreferenceRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.LinkedHashMap;
import java.util.Map;

import static com.ayanlab.crm.backend.service.CrmValidation.*;

/** Per-user settings (notification switches, notes location, language) and feedback messages. */
@Service
@RequiredArgsConstructor
public class SettingsService {

    private static final int MAX_KEY = 100;

    private final PreferenceRepository preferences;
    private final FeedbackRepository feedback;

    @Transactional(readOnly = true)
    public Map<String, String> preferences(CrmScope s) {
        Map<String, String> out = new LinkedHashMap<>();
        preferences.findByOrgIdAndOwnerProfileId(s.orgId(), s.profileId())
                .forEach(p -> out.put(p.getPrefKey(), p.getPrefValue()));
        return out;
    }

    @Transactional
    public Map<String, String> savePreferences(CrmScope s, Map<String, String> values) {
        if (values != null) {
            values.forEach((key, value) -> {
                String k = required(key, "Preference key");
                if (k.length() > MAX_KEY) throw new com.ayanlab.core.exception.BadRequestException("Preference key too long");
                Preference p = preferences.findByOrgIdAndOwnerProfileIdAndPrefKey(s.orgId(), s.profileId(), k)
                        .orElseGet(() -> {
                            Preference created = new Preference();
                            created.setOrgId(s.orgId());
                            created.setOwnerProfileId(s.profileId());
                            created.setCreatedBy(s.profileId());
                            created.setPrefKey(k);
                            return created;
                        });
                p.setPrefValue(value);
                p.setUpdatedBy(s.profileId());
                preferences.save(p);
            });
        }
        return preferences(s);
    }

    @Transactional
    public Feedback submitFeedback(CrmScope s, String message) {
        Feedback f = new Feedback();
        f.setOrgId(s.orgId());
        f.setOwnerProfileId(s.profileId());
        f.setCreatedBy(s.profileId());
        f.setUpdatedBy(s.profileId());
        f.setMessage(required(message, "Feedback message"));
        return feedback.save(f);
    }
}
