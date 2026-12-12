package com.ayanlab.crm.backend.service;

import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.stream.Collectors;

/**
 * The CRM modules an access profile can grant, and the mapping from REST paths to modules.
 * Paths that map to {@code null} are never restricted (health, authorization context, own profile, feedback).
 */
public final class AccessModules {

    private AccessModules() {}

    public record Module(String key, String label, String group) {}

    public static final List<Module> CATALOG = List.of(
            new Module("dashboard", "Dashboard", "Overview"),
            new Module("reports", "Reports", "Overview"),
            new Module("leads", "Leads", "Sales"),
            new Module("opportunities", "Opportunities", "Sales"),
            new Module("quotes", "Quotes", "Sales"),
            new Module("orders", "Customer orders", "Sales"),
            new Module("contracts", "Contracts", "Sales"),
            new Module("contacts", "Contacts", "Database"),
            new Module("companies", "Companies", "Database"),
            new Module("products", "Products", "Database"),
            new Module("tags", "Tags", "Database"),
            new Module("attachments", "Attachments", "Database"),
            new Module("activities", "Activities", "Activities"),
            new Module("tickets", "Help desk", "Service"),
            new Module("forms", "Forms", "Service"),
            new Module("feed", "News feed", "Workspace"),
            new Module("goals", "Goals", "Workspace"),
            new Module("members", "Users", "Administration"),
            new Module("departments", "Departments", "Administration"),
            new Module("settings", "Settings", "Administration"),
            new Module("access", "Access profiles", "Administration"));

    private static final Set<String> KEYS = CATALOG.stream().map(Module::key).collect(Collectors.toUnmodifiableSet());

    public static boolean isKnown(String key) {
        return key != null && KEYS.contains(key);
    }

    /** Parses a stored comma separated list, dropping unknown keys and duplicates. */
    public static List<String> parse(String csv) {
        if (csv == null || csv.isBlank()) return List.of();
        return Arrays.stream(csv.split(","))
                .map(s -> s.trim().toLowerCase(Locale.ROOT))
                .filter(AccessModules::isKnown)
                .distinct()
                .toList();
    }

    public static String join(List<String> keys) {
        return keys == null ? "" : keys.stream()
                .map(s -> s == null ? "" : s.trim().toLowerCase(Locale.ROOT))
                .filter(AccessModules::isKnown)
                .distinct()
                .collect(Collectors.joining(","));
    }

    /** Module that governs a request path, or {@code null} when the path is not restricted by profiles. */
    public static String forPath(String uri) {
        if (uri == null) return null;
        int idx = uri.indexOf("/crm/api/");
        if (idx < 0) return null;
        String[] seg = uri.substring(idx + "/crm/api/".length()).split("/");
        if (seg.length == 0 || seg[0].isBlank()) return null;
        return switch (seg[0]) {
            case "dashboard" -> "dashboard";
            case "reports" -> "reports";
            case "leads" -> "leads";
            case "opportunities" -> "opportunities";
            case "quotes" -> "quotes";
            case "orders" -> "orders";
            case "contracts" -> "contracts";
            case "contacts" -> "contacts";
            case "companies" -> "companies";
            case "products" -> "products";
            case "tags" -> "tags";
            case "attachments" -> "attachments";
            case "activities", "reminders" -> "activities";
            case "tickets" -> "tickets";
            case "forms" -> "forms";
            case "feed" -> "feed";
            case "goals" -> "goals";
            case "departments" -> "departments";
            case "members" -> (seg.length > 1 && "me".equals(seg[1])) ? null : "members";
            case "settings" -> (seg.length > 1 && "feedback".equals(seg[1])) ? null : "settings";
            case "access-profiles" -> "access";
            case "records" -> recordModule(seg);
            default -> null;
        };
    }

    private static String recordModule(String[] seg) {
        if (seg.length < 2) return null;
        if (seg.length >= 4 && "tags".equals(seg[3])) return "tags";
        return switch (seg[1].toLowerCase(Locale.ROOT)) {
            case "company" -> "companies";
            case "contact" -> "contacts";
            case "opportunity" -> "opportunities";
            case "quote" -> "quotes";
            case "order" -> "orders";
            case "product" -> "products";
            default -> null;
        };
    }
}
