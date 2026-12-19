package com.ayanlab.accounting.authz;

import com.ayanlab.accounting.service.ApiException;
import com.ayanlab.core.provider.AuthorizationSnapshots;
import java.util.Collection;
import java.util.Set;
import java.util.stream.Collectors;

/**
 * Accounting permissions in the platform format {@code accounting:<resource>:<action>} (catalog: authz/accounting.json).
 * Grants may use wildcards ({@code accounting:*:read}, {@code accounting:*:*}), as CRM does.
 */
public final class AccountingPermissions {

    public static final String APP = "accounting";
    public static final String PREFIX = "/accounting/api/";
    /** Only needs an authenticated caller; the platform filter enforces that. */
    public static final String CONTEXT_PATH = PREFIX + "authorization/context";

    private AccountingPermissions() {
    }

    /** Permission a request needs, or {@code null} when the request is not granted to anyone. */
    public static String required(String method, String path) {
        if (!path.startsWith(PREFIX)) {
            return null;
        }
        String[] seg = path.substring(PREFIX.length()).split("/");
        String root = seg[0];
        String last = seg[seg.length - 1];
        String resource;
        String action;
        switch (root) {
            case "tax" -> {
                if (!"GET".equals(method) && !"POST".equals(method)) return null;
                resource = "tax";
                action = "read";
            }
            case "reports" -> {
                if (!"GET".equals(method)) return null;
                resource = "reports";
                action = "read";
            }
            case "stock" -> {
                resource = "stock";
                action = switch (method) {
                    case "GET" -> "read";
                    case "POST" -> "create";
                    default -> null;
                };
            }
            case "invoices" -> {
                if ("POST".equals(method) && seg.length == 3 && "payments".equals(last)) {
                    resource = "payments";
                    action = "create";
                } else {
                    resource = "invoices";
                    action = switch (method) {
                        case "GET" -> "read";
                        case "PUT" -> "update";
                        case "POST" -> ("send".equals(last) || "void".equals(last)) ? "update" : "create";
                        default -> null;
                    };
                }
            }
            case "quotes" -> {
                resource = "quotes";
                action = switch (method) {
                    case "GET" -> "read";
                    case "PUT" -> "update";
                    case "POST" -> switch (last) {
                        case "send" -> "update";
                        case "accept", "reject" -> "approve";
                        case "convert" -> "manage";
                        default -> "create";
                    };
                    default -> null;
                };
            }
            case "business" -> {
                resource = "business";
                action = switch (method) {
                    case "GET" -> "read";
                    case "PUT" -> "update";
                    default -> null;
                };
            }
            case "customers", "products", "document-templates", "cash-accounts" -> {
                resource = root;
                action = switch (method) {
                    case "GET" -> "read";
                    case "POST" -> "create";
                    case "PUT" -> "update";
                    case "DELETE" -> "delete";
                    default -> null;
                };
            }
            default -> {
                return null;
            }
        }
        return action == null ? null : APP + ":" + resource + ":" + action;
    }

    /** Permissions of the current request, from the platform JWT (empty when not authenticated). */
    public static Set<String> current() {
        Object raw = AuthorizationSnapshots.currentPrincipal().get("permissions");
        return raw instanceof Collection<?> c
                ? c.stream().map(String::valueOf).collect(Collectors.toSet())
                : Set.of();
    }

    public static void require(String permission) {
        if (!has(current(), permission)) {
            throw ApiException.forbidden("Missing permission: " + permission);
        }
    }

    /** True when a grant matches exactly or through a wildcard on each segment. */
    public static boolean has(Set<String> grants, String permission) {
        String[] p = permission.split(":", -1);
        for (String grant : grants) {
            if (grant.equals(permission)) {
                return true;
            }
            String[] g = grant.split(":", -1);
            if (g.length == 3 && p.length == 3 && g[0].equals(p[0])
                    && (g[1].equals("*") || g[1].equals(p[1]))
                    && (g[2].equals("*") || g[2].equals(p[2]))) {
                return true;
            }
        }
        return false;
    }
}
