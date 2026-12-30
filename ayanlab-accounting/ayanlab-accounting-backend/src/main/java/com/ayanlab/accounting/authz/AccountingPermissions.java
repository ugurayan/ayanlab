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
                // Stok sayımı: GET okuma, POST kayıt (accounting:stock_counts:*)
                if (seg.length >= 2 && "counts".equals(seg[1])) {
                    String countAction = "GET".equals(method) ? "read" : "POST".equals(method) ? "create" : null;
                    return countAction == null ? null : APP + ":stock_counts:" + countAction;
                }
                // Depolar arası transfer: onay/ret/düzeltme/tamamlama ayrı yetkilerdir (accounting:stock_transfers:*)
                if (seg.length >= 2 && "delivery-notes".equals(seg[1])) {
                    // İrsaliye onay akışı: yetkiler accounting:stock_deliveries:* altındadır
                    resource = "stock_deliveries";
                    if ("GET".equals(method)) {
                        resource = "stock";
                        action = "read";
                    } else if ("POST".equals(method) && seg.length == 2) {
                        action = "create";
                    } else if ("PUT".equals(method) && seg.length == 3) {
                        action = "update";
                    } else if ("POST".equals(method) && seg.length == 4) {
                        action = switch (last) {
                            case "approve", "reject", "request-changes" -> "approve";
                            case "complete" -> "manage";
                            default -> null;
                        };
                    } else {
                        return null;
                    }
                } else if (seg.length >= 3 && "transfers".equals(seg[1])) {
                    resource = "stock_transfers";
                    if ("GET".equals(method)) {
                        resource = "stock";
                        action = "read";
                    } else if ("POST".equals(method) && seg.length == 4) {
                        action = switch (last) {
                            case "approve", "reject", "request-changes" -> "approve";
                            case "complete" -> "manage";
                            default -> null;
                        };
                    } else if ("PUT".equals(method) && seg.length == 3) {
                        action = "update";
                    } else {
                        return null;
                    }
                } else if (seg.length == 2 && "transfers".equals(seg[1]) && "POST".equals(method)) {
                    resource = "stock_transfers";
                    action = "create";
                } else if (seg.length == 2 && "transfers".equals(seg[1]) && "GET".equals(method)) {
                    resource = "stock";
                    action = "read";
                } else {
                    resource = "stock";
                    action = switch (method) {
                        case "GET" -> "read";
                        case "POST" -> "create";
                        case "PUT" -> "update";
                        default -> null;
                    };
                }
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
            case "suppliers", "employees", "expenses", "checks" -> {
                resource = root;
                action = switch (method) {
                    case "GET" -> "read";
                    case "POST" -> ("payments".equals(last) || "settle".equals(last)) ? "manage" : "create";
                    case "PUT" -> "update";
                    case "DELETE" -> "delete";
                    default -> null;
                };
            }
            case "customers", "products", "document-templates", "cash-accounts" -> {
                // permission segments allow only [a-z0-9_]: URL "document-templates" -> resource "document_templates"
                resource = root.replace('-', '_');
                // /cash-accounts/{id}/transactions: kasa/banka hareketleri ayrı yetkidir
                if ("cash-accounts".equals(root) && seg.length >= 3 && "transactions".equals(seg[2])) {
                    resource = "cash_transactions";
                }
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
