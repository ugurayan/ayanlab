#!/usr/bin/env python3
"""Generate the CRM mobile ARB files (lib/core/i18n/app_<code>.arb) from the English source below.

- English (template) is defined here, with ICU placeholders for dynamic values.
- For each other locale, a translation is kept when the English source is unchanged since the
  previous ARB; otherwise it is machine-translated with translate_engine (disk cache, placeholders
  masked). A translation whose placeholders do not match the English source falls back to English.

Run from the repo root:  python3 scripts/i18n/build_crm_mobile_arb.py
Then:                    cd ayanlab-crm/ayanlab-crm-mobile && flutter gen-l10n
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from catalog import locale_codes  # noqa: E402
from translate_engine import translate_all_langs  # noqa: E402

ARB_DIR = HERE.parents[1] / "ayanlab-crm" / "ayanlab-crm-mobile" / "lib" / "core" / "i18n"

# key -> English text. Placeholders are {name}; their types are in PLACEHOLDER_TYPES.
EN: dict[str, str] = {
    # App and sign-in
    "appName": "ayanlab CRM",
    "loginTagline": "Sales, contacts and quotes in one place",
    "fieldEmail": "Email",
    "fieldPassword": "Password",
    "enterValidEmail": "Enter a valid email",
    "enterPassword": "Enter your password",
    "signIn": "Sign in",
    "demoAccounts": "Demo accounts",
    "language": "Language",
    "systemDefault": "System default",
    "logout": "Log out",
    "fieldRequired": "{label} is required",
    # Drawer and navigation
    "drawerSearch": "Search",
    "roleMember": "Member",
    "navHome": "Home",
    "navQuotes": "Quotes",
    "navOrders": "Customer orders",
    "navOpportunities": "Opportunities",
    "navLeads": "Leads",
    "navContracts": "Contracts",
    "navContacts": "Contacts",
    "navCompanies": "Companies",
    "navProducts": "Products",
    "navTags": "Tags",
    "navActivities": "Activities",
    "navFeed": "News feed",
    "navGoals": "Goals",
    "navTickets": "Help desk",
    "navForms": "Forms",
    "navUsers": "Users",
    "navDepartments": "Departments",
    "navAccessProfiles": "Access profiles",
    "navSettings": "Settings",
    "groupOverview": "Overview",
    "groupSales": "Sales",
    "groupDatabase": "Database",
    "groupWorkspace": "Workspace",
    "groupService": "Service",
    "groupGeneral": "General",
    "groupOther": "Other",
    # Home
    "homeHello": "Hello, {name}",
    "homeFullAccess": "Full access · {role}",
    "homeRestricted": "{count} modules in your access profile",
    "homeYourModules": "Your modules",
    "homeNoModules": "Your access profile does not include any modules yet. Ask your company administrator.",
    "refresh": "Refresh",
    "kpiOpenPipeline": "Open pipeline",
    "kpiWeighted": "Weighted pipeline",
    "kpiWon": "Won value",
    "kpiOpenQuotes": "Open quotes",
    "kpiOrdersMonth": "Orders this month",
    "kpiContacts": "Contacts",
    # Errors and common actions
    "errorGeneric": "Something went wrong",
    "tryAgain": "Try again",
    "errorNoServer": "Cannot reach the server. Check that the backend is running.",
    "errorNoPermission": "Your access profile does not allow this action.",
    "errorRequestFailed": "Request failed ({code}).",
    "nothingHere": "Nothing here yet",
    "noMatches": "No matches",
    "untitled": "(untitled)",
    "noName": "(no name)",
    "all": "All",
    "search": "Search",
    "save": "Save",
    "cancel": "Cancel",
    "delete": "Delete",
    "edit": "Edit",
    "add": "Add",
    "done": "Done",
    "none": "None",
    "nothingFound": "Nothing found",
    "yes": "Yes",
    "no": "No",
    "inactive": "Inactive",
    "published": "Published",
    "draft": "Draft",
    "star": "Star",
    "unstar": "Unstar",
    "starred": "Starred",
    "starredOnly": "Starred only",
    "send": "Send",
    "manageTags": "Manage tags",
    # Settings and feedback
    "settingsTitle": "Settings",
    "settingsAccess": "Access",
    "settingsAccessFull": "Full access for your role",
    "settingsAccessProfile": "{count} modules through your access profile",
    "sectionAccounts": "Accounts",
    "sectionNotes": "Notes",
    "sectionOther": "Other",
    "addLocationToNotes": "Add location to notes",
    "sendFeedback": "Send feedback",
    "notificationSettings": "Notification settings",
    "notificationSettingsHint": "To receive notifications, allow notifications for ayanlab CRM in the iOS Settings app.",
    "feedbackTitle": "Feedback",
    "feedbackHint": "Enter your comments here.",
    "feedbackSent": "Thanks — feedback sent",
    # Shared record fields
    "sectionAccessRights": "Access rights",
    "whoMayAccess": "Who may access this record?",
    "sectionOtherInfo": "Other information",
    "sectionAddress": "Address",
    "sectionLocation": "Location",
    "sectionCustomer": "Customer",
    "sectionName": "Name",
    "sectionContact": "Contact",
    "sectionContactDetails": "Contact details",
    "sectionBusinessAddress": "Business address",
    "sectionCompany": "Company",
    "sectionProduct": "Product",
    "sectionProfile": "Profile",
    "sectionPeople": "People",
    "sectionOrders": "Orders",
    "sectionOrderItems": "Order items",
    "sectionOpportunity": "Opportunity",
    "sectionTotalPrice": "Total price",
    "fieldName": "Name",
    "fieldDescription": "Description",
    "fieldNotes": "Notes",
    "fieldSubject": "Subject",
    "fieldQuantity": "Quantity",
    "fieldUnitPrice": "Unit price",
    "fieldProduct": "Product",
    "fieldCompany": "Company",
    "fieldCustomer": "Customer",
    "fieldPrimaryContact": "Primary contact",
    "fieldCurrency": "Currency",
    "fieldStatus": "Status",
    "fieldStage": "Stage",
    "fieldDetails": "Details",
    "fieldProbability": "Probability",
    "fieldCity": "City",
    "fieldCountry": "Country",
    "fieldPostalCode": "Postal code",
    "fieldStateRegion": "State / region",
    "fieldWebsite": "Website",
    "fieldWorkPhone": "Work phone",
    "fieldMobilePhone": "Mobile phone",
    "fieldFax": "Fax",
    "fieldAddress": "Address",
    "fieldAddressLine": "Address line",
    "fieldBusinessAddress": "Business address",
    "fieldBusinessEmail": "Business e-mail",
    "fieldPaymentDueDays": "Payment due days",
    "fieldCodeOptional": "Code (optional)",
    "fieldActive": "Active",
    "fieldSku": "SKU",
    "fieldTaxRate": "Tax rate %",
    "fieldTaxNo": "Tax no",
    "fieldTradingName": "Trading name",
    "fieldCompanyName": "Company name",
    "fieldWhatsapp": "WhatsApp",
    "fieldWorkFax": "Work fax",
    "fieldFirstName": "First name",
    "fieldLastName": "Last name",
    "fieldJobTitle": "Job title",
    "fieldDueDate": "Due date",
    "fieldOrderDate": "Order date",
    "fieldExpectedAmount": "Expected amount",
    "fieldExpectedClosingDate": "Expected closing date",
    "fieldOpportunityName": "Opportunity name",
    "fieldRelatedOpportunity": "Related opportunity",
    "fieldDiscount": "Discount",
    "fieldDiscountType": "Discount type",
    "fieldPricesAre": "Prices are",
    "priceExclTax": "Excl. tax",
    "priceInclTax": "Incl. tax",
    "discountPercent": "%",
    "discountAmount": "Amount",
    "labelSubtotal": "Subtotal",
    "labelEstimatedTotal": "Estimated total",
    "taxNotice": "Tax and the final total are recalculated by the server when you save.",
    "statOpen": "Open",
    "statOpenValue": "Open value",
    "fullAccess": "Full access",
    "fullAccessHint": "Every module the role allows",
    "profileFallback": "Profile",
    "ownerLabel": "Owner",
    "recordLabel": "Record",
    "accessRightsTitle": "Access rights",
    "editors": "Editors",
    "readers": "Readers",
    "allUsers": "All users",
    "chooseCustomerFirst": "Choose a customer first",
    "chooseProduct": "Choose a product",
    "chooseProductOptional": "Optional — or type a custom item below",
    "addItem": "Add item",
    "itemLabel": "Item",
    "addNewItem": "Add new item",
    "addNewTitle": "Add new title",
    "sectionTitle": "Section title",
    "sectionTitleHint": "e.g. Installation",
    # Module list
    "detailContact": "Contact",
    "detailEmail": "Email",
    "detailPhone": "Phone",
    "detailSource": "Source",
    "detailRating": "Rating",
    "detailEstimatedValue": "Estimated value",
    "detailStatus": "Status",
    "detailType": "Type",
    "detailDue": "Due",
    "detailDurationMinutes": "Duration (min)",
    "detailNotes": "Notes",
    "detailPriority": "Priority",
    "detailCategory": "Category",
    "detailDescription": "Description",
    "detailStart": "Start",
    "detailEnd": "End",
    "detailValue": "Value",
    "detailMetric": "Metric",
    "detailPeriod": "Period",
    "detailTarget": "Target",
    "detailActive": "Active",
    "detailPublished": "Published",
    "detailPosted": "Posted",
    "detailMessage": "Message",
    "likesCount": "{count} likes",
    "commentsCount": "{count} comments",
    # Companies
    "newCompany": "New company",
    "editCompany": "Edit company",
    "noCompanies": "No companies yet",
    "searchCompanies": "Search companies",
    "deleteCompanyTitle": "Delete company?",
    "companyWillBeRemoved": "{name} will be removed.",
    "companyLogo": "Company logo",
    "publishToFeed": "Publish this on news feed",
    # Contacts
    "newContact": "New contact",
    "editContact": "Edit contact",
    "addContact": "Add contact",
    "noContacts": "No contacts yet",
    "addFirstContact": "Add your first contact to start tracking people.",
    "searchContactsHint": "Name, title, company or email",
    "contactTitle": "Contact",
    "deleteContactTitle": "Delete contact?",
    "contactWillBeRemoved": "{name} will be removed from the CRM.",
    # Quotes
    "newQuote": "New quote",
    "addNewQuote": "Add new quote",
    "noQuotesFound": "No quotes found.",
    "quoteFallback": "Quote",
    "editQuote": "Edit quote",
    "createQuote": "Create quote",
    "quoteNeedsRelated": "A quote needs a related opportunity and a customer",
    "statusAll": "All",
    "statusDraft": "Draft",
    "statusSent": "Sent",
    "statusAccepted": "Accepted",
    "statusRejected": "Rejected",
    "statusExpired": "Expired",
    # Orders
    "newOrder": "New order",
    "openOrders": "Open orders",
    "allOrders": "All orders",
    "noOrdersHere": "No orders here",
    "ordersEmptyHint": "Orders appear here once a quote is accepted or created directly.",
    "orderFallback": "Order",
    "newCustomerOrder": "New customer order",
    "statusNew": "New",
    "statusConfirmed": "Confirmed",
    "statusShipped": "Shipped",
    "statusClosed": "Closed",
    "statusCancelled": "Cancelled",
    # Opportunities
    "newOpportunity": "New opportunity",
    "noOpportunities": "No opportunities yet",
    "opportunitiesEmptyHint": "Opportunities track deals through your sales stages.",
    "editOpportunity": "Edit opportunity",
    "createOpportunity": "Create opportunity",
    "currencyUsd": "US Dollar",
    "currencyEur": "Euro",
    "currencyGbp": "British Pound",
    "currencyTry": "Turkish Lira",
    # Products
    "newProduct": "New product",
    "editProduct": "Edit product",
    "noProducts": "No products yet",
    "productSearchHint": "Name or SKU",
    # Tags
    "tagInputHint": "Type a tag here and tap return",
    "noTags": "No tags yet",
    "tagsEmptyHint": "Tags help you group contacts, companies and deals.",
    # Admin
    "newProfile": "New profile",
    "editProfile": "Edit profile",
    "noAccessProfiles": "No access profiles",
    "accessProfilesEmptyHint": "Without a profile a user sees every module their role allows.",
    "chooseAtLeastOneModule": "Choose at least one module",
    "profileSummary": "{modules} modules · {members} members",
    "newDepartment": "New department",
    "editDepartment": "Edit department",
    "noDepartments": "No departments yet",
    "noUsers": "No users yet",
    "usersEmptyHint": "Users join through the platform sign-up and appear here.",
    "usersTapHint": "Tap a user to change the access profile that limits their modules.",
    "accessProfileFor": "Access profile for {name}",
    # Activity form
    "actNewActivity": "New activity",
    "actType": "Activity type",
    "actKindTask": "Task",
    "actKindCall": "Call",
    "actKindMeeting": "Meeting",
    "actKindVisit": "Visit",
    "actKindEvent": "Event",
    "actKindOther": "Other",
    "actSubject": "Subject",
    "actSubjectRequired": "Subject is required.",
    "actDetails": "Details",
    "actAssignedTo": "Assigned to",
    "actAssigneeRequired": "Choose at least one assignee.",
    "actNoMembers": "No team members available. The activity will be assigned to you.",
    "actScheduledStart": "Scheduled start",
    "actShowTime": "Show time of day",
    "actDueDate": "Due date",
    "actRepeat": "Repeat",
    "actRepeatNone": "Do not repeat",
    "actRepeatDaily": "Daily",
    "actRepeatWeekly": "Weekly",
    "actRepeatMonthly": "Monthly",
    "actRepeatYearly": "Yearly",
    "actPrimaryRelation": "Primary relation (customer)",
    "actCompanyBadge": "Company",
    "actContactBadge": "Contact",
    "actSeparatePerRelation": "Create separate activities for each primary relation",
    "actChecklist": "Checklist",
    "actChecklistHint": "Add a checklist item",
    "actAddItem": "Add",
    "actRelations": "Relations",
    "actRelationCount": "{count} linked",
    "actSaved": "Activity saved.",
    # Product form
    "prodBrand": "Brand",
    "prodModel": "Model",
    "prodMeasurementUnit": "Measurement unit",
    "prodCategory": "Product category",
    "prodNoCategory": "No category",
    "prodCreateCategory": "Create a new product category",
    "prodNewCategoryName": "Category name",
    "prodImageNote": "Product images are added on the web app.",
    "presenceAvailable": "Available",
    "presenceBusy": "Busy",
    "presenceInMeeting": "At meeting",
    "presenceNotAvailable": "Not available",
    "presenceSetStatus": "Set your status",
    "presenceSoundHint": "Chat sound plays only when your status is Available.",
    "inboxNotifications": "Notifications",
    "inboxNoNotifications": "No new notifications.",
    "inboxMarkRead": "Mark as read",
    "inboxMarkAllRead": "Mark all as read",
    "inboxExpiresOn": "Shown until {date}",
    "inboxChat": "Chat",
    "inboxTeam": "Team",
    "inboxMailbox": "Mailbox",
    "inboxOnline": "Online",
    "inboxOffline": "Offline",
    "inboxNoColleagues": "No colleagues to chat with yet.",
    "inboxChatHint": "Write a message…",
    "inboxSend": "Send",
    "inboxNoMessages": "No messages yet.",
    "inboxFolderInbox": "Inbox",
    "inboxFolderSent": "Sent",
    "inboxCompose": "New message",
    "inboxReply": "Reply",
    "inboxDelete": "Delete",
    "inboxSubject": "Subject",
    "inboxBody": "Message",
    "inboxRecipients": "To",
    "inboxRecipientRequired": "Choose at least one recipient.",
    "inboxBodyRequired": "Write a message.",
    "inboxNoSubject": "(no subject)",
    "inboxFrom": "From",
    "inboxTo": "To",
    "inboxUnknown": "Unknown member",
    "inboxNew": "New",
    "retentionTitle": "In-app notification duration",
    "retentionSubtitle": "How long new notifications stay in the top-right panel",
    "retentionHint": "A new notification stays in the panel for this many days unless someone reads it first. Applies to notifications created from now on.",
    "retentionDays": "Days in the panel",
    "retentionRange": "Enter a whole number of days from 1 to {max}.",
    "retentionSaved": "Saved.",
}

# Placeholder types for keys that take arguments (default: String).
PLACEHOLDER_TYPES: dict[str, dict[str, str]] = {
    "homeRestricted": {"count": "int"},
    "settingsAccessProfile": {"count": "int"},
    "actRelationCount": {"count": "int"},
    "retentionRange": {"max": "int"},
}

PH = re.compile(r"\{([a-zA-Z]+)\}")


def placeholders(text: str) -> list[str]:
    return PH.findall(text)


def key_placeholders(key: str, text: str) -> dict[str, dict]:
    names = placeholders(text)
    return {n: {"type": PLACEHOLDER_TYPES.get(key, {}).get(n, "String")} for n in names}


def load_old_en(snapshot: Path) -> dict[str, str]:
    if not snapshot.exists():
        return {}
    data = json.loads(snapshot.read_text(encoding="utf-8"))
    return {k: v for k, v in data.items() if not k.startswith("@")}


def build() -> None:
    # Snapshot of the previous English ARB, used to decide which existing translations are still valid.
    # The on-disk English ARB is the previous source; read it before it is overwritten below.
    old_en = load_old_en(ARB_DIR / "app_en.arb")
    # Keys from the previous template that unreachable mock screens still use stay defined, so the
    # package keeps compiling. They keep their old English text and existing translations.
    for key, text in old_en.items():
        if key not in EN:
            EN[key] = text
    codes = [c for c in locale_codes() if c != "en"]

    translated = translate_all_langs(EN, langs=codes, workers=4)

    # Write template first.
    def arb_for(code: str, values: dict[str, str]) -> dict:
        out: dict = {"@@locale": code}
        for key, text in EN.items():
            if not text:
                continue
            value = values.get(key, text)
            out[key] = value
            ph = key_placeholders(key, text)
            if ph:
                out[f"@{key}"] = {"placeholders": ph}
        return out

    (ARB_DIR / "app_en.arb").write_text(
        json.dumps(arb_for("en", EN), ensure_ascii=False, indent=2) + "\n", encoding="utf-8")

    fallbacks = 0
    for code in codes:
        existing_path = ARB_DIR / f"app_{code}.arb"
        existing = {}
        if existing_path.exists():
            existing = json.loads(existing_path.read_text(encoding="utf-8"))
        values: dict[str, str] = {}
        for key, en_text in EN.items():
            # Keep an existing translation when the English source did not change.
            if key in existing and old_en.get(key) == en_text and existing[key]:
                candidate = existing[key]
            else:
                candidate = translated.get(code, {}).get(key, en_text)
            if sorted(placeholders(candidate)) != sorted(placeholders(en_text)):
                candidate = en_text
                fallbacks += 1
            values[key] = candidate
        existing_path.write_text(
            json.dumps(arb_for(code, values), ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        print(f"wrote app_{code}.arb")
    print(f"done: {len(EN)} keys, {len(codes)} locales, {fallbacks} placeholder fallbacks to English")


if __name__ == "__main__":
    build()
