# Technical Specification: HRM Buildium-Inspired Flow & Contextual Information Panel

**Date:** 2026-11-28  
**Status:** Approved (Direct Instruction)  
**Target App:** `ayanlab-hrm` (React Web UI)

---

## 1. Executive Summary & Product Vision

The goal of this redesign is to transition **AyanLabs HRM** from a fragmented sidebar-heavy layout to a clean, hierarchy-first experience inspired by **Buildium** (the gold standard of property and community management software), optimized for employee, location, and staffing administration.

To bridge the gap between complex staffing workflows and non-technical operational managers, we introduce a persistent yet collapsible **Contextual Information Panel (Right Drawer)** on every screen. This panel acts as an interactive coach, presenting contextual explanations, active rules, and helpful descriptions specific to the current page's domain.

### Core Enhancements:
1. **Buildium-Inspired Navigation Consolidation:** Reduce sidebar fatigue by grouping 24 raw links into 5 parent hubs (Dashboard, Staffing, Locations & Assets, Finance, Settings).
2. **Contextual Info Drawer (Slide-out Right Panel):** A responsive drawer container on the right side of the viewport. It automatically updates its informational markdown content as the user navigates between pages.
3. **User-Controlled Visibility:** Toggle state (expanded/collapsed) is saved in `localStorage` so a user's workflow preferences persist across sessions.

---

## 2. Navigation Architecture (Buildium Model)

Instead of a raw list of flat links, sidebar navigation is restructured into distinct, highly descriptive hubs. This is a visual representation of how Buildium groups assets and operations:

```
[ STAFFING PORTAL ] (Sidebar Hubs)
  ├── 📊 Dashboard (Direct access)
  ├── 👥 Staffing (Collapsible Hub)
  │     ├── Workers & Applicants
  │     ├── Job Creation & Listings
  │     ├── Applications
  │     └── Job Roles & Skills
  ├── 📍 Locations & Assets (Collapsible Hub)
  │     ├── Organizations & Brands
  │     ├── Legal Entities
  │     ├── Locations
  │     └── Shift Templates
  ├── 💰 Finance & Ledger (Collapsible Hub)
  │     ├── Payroll Ledger
  │     ├── Transaction Register
  │     └── Invoices
  └── ⚙️ System Settings (Collapsible Hub)
        ├── Verification Center
        ├── Audit Logs
        └── Document Types
```

---

## 3. UI Layout & Spatial Arrangement

With the Contextual Right Panel, the viewport is partitioned into a three-column grid on desktop screens, optimizing screen real estate for maximum productivity:

```
+-----------------------------------------------------------------------------------+
| Top Bar: Global Profile Controls, Language, Scale, Dark Mode Theme                |
+-----------------------------------------------------------------------------------+
|               |                                                     |             |
|  Restructured |                 Main Active Page Content            |  Contextual |
|    Sidebar    |                                                     | Info Drawer |
|               |  (List view, tabular grids, wizards, detail cards)  |             |
|   (Buildium   |                                                     |  (Dynamic   |
|   Hierarchy)  |                                                     | Markdown &  |
|               |                                                     | Help Guide) |
|               |                                                     |             |
|   (240px)     |                     (Flexible Width)                |   (320px)   |
|               |                                                     |             |
+---------------+-----------------------------------------------------+-------------+
```

### 3.1. Drawer Behavior Specs:
* **Collapse/Expand Trigger:** A floating button or toggle link labeled `Help` / `Info` positioned in the sub-header of every page.
* **Responsive Scaling:** On mobile screens, the drawer hides by default and overlays the entire viewport when triggered. On desktop, it takes a fixed `320px` width on the right, pushing the main content to fit gracefully.
* **Persistent Memory:** Key `"hrm-info-panel-expanded"` is saved in `localStorage` (default: `true`).

---

## 4. Page-by-Page Context Catalog

The Right Panel displays localized guide content for each view. Here is the exhaustive directory of help strings, status meanings, and active guardrails:

### 4.1. Dashboard View
*   **Context Header:** "HRM Operational Hub"
*   **Key Guide Content:**
    *   Provides an instant snapshot of today's ongoing shifts, active listings, and critical verification bottlenecks.
    *   *Quick tip:* The "Critical Bottlenecks" card highlights workers who are scheduled today but missing mandatory document verifications.
*   **Stat Explanations:**
    *   *Pending Applications:* Number of candidates who completed registration but have not yet been approved.
    *   *Ongoing Shifts:* Number of staff currently clocked into a location.

### 4.2. Workers Directory View
*   **Context Header:** "Staff and Applicant Roster"
*   **Key Guide Content:**
    *   Manage full employee profiles, skills, and compliance tracking here.
    *   *Verification rules:* Every candidate must have verified identification and certificates on file before being allocated to active shifts.
*   **Status Definitions:**
    *   `SUBSCRIBED / ACTIVE`: Fully vetted and cleared to pick up shifts.
    *   `PENDING_VERIFICATION`: Missing crucial documentation; restricted from matching.
    *   `BLOCKED`: Temporarily suspended due to policy violations.

### 4.3. Job Creation Wizard View
*   **Context Header:** "Staffing Demand Generator"
*   **Key Guide Content:**
    *   A step-by-step assistant to create new staffing listings.
    *   *Step checklist:* 1. Define role -> 2. Select Location -> 3. Setup Schedule -> 4. Specify Dress Code -> 5. Finalize Budget.
*   **Best Practices:** Always define clear uniform guidelines (Dress Code Step) to reduce arrival complaints by 40%.

### 4.4. Locations View
*   **Context Header:** "Spatial & Location Assets"
*   **Key Guide Content:**
    *   Define the exact work zones, check-in boundaries, and manager contacts.
    *   *Geofence notice:* Geofences are programmed based on the location address. Workers can only clock-in if they are within 200m of the pin.

### 4.5. Finance Ledger View
*   **Context Header:** "Payroll and Ledger Control"
*   **Key Guide Content:**
    *   Maintains double-entry ledger listings for shifts worked.
    *   *Payment process:* Completed shifts trigger a `PENDING_PAYMENT` ledger line. Once verified by the shift supervisor, payments are processed automatically during the next billing cycle.

---

## 5. Technical Implementation Details (React Views)

To achieve this cleanly without repeating code, we introduce:

1. **`InfoDrawerContext` & `InfoDrawerProvider`:** State manager wrapping the routing shell. Holds `{ isExpanded, setIsExpanded, content, setContent }`.
2. **`PageWithInfo` custom wrapper / HOC:** Each page component hooks into this context on mount using `useEffect` to define its specific guidelines content.
3. **CSS Layout Update:**
   ```css
   .hrm-main-layout {
     display: grid;
     grid-template-columns: 240px 1fr var(--info-panel-width);
     transition: grid-template-columns 0.3s ease;
   }
   ```

---

Let's proceed directly with the step-by-step code implementation in `ayanlab-hrm-ui`. No placeholders, pristine React development only.
