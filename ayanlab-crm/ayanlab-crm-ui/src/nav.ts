import type { IconName } from "./components/Icon";

export type PageKey = "dashboard" | "feed" | "companies" | "contacts" | "leads" | "opportunities" | "quotes" | "orders" | "contracts" | "products" | "activities" | "reports" | "reminders" | "tickets" | "forms" | "goals" | "team" | "control" | "settings" | "messages" | "notes" | "automation";

export interface NavItem { key: PageKey; icon: IconName; read?: string }

export const NAV: { section: string; items: NavItem[] }[] = [
  { section: "nav.section.overview", items: [
    { key: "dashboard", icon: "dashboard", read: "crm:dashboard:read" },
    { key: "feed", icon: "feed", read: "crm:feed:read" },
    { key: "reports", icon: "reports", read: "crm:reports:read" },
    { key: "reminders", icon: "reminders", read: "crm:reminders:read" }
  ] },
  { section: "nav.section.sales", items: [
    { key: "leads", icon: "leads", read: "crm:leads:read" },
    { key: "opportunities", icon: "opportunities", read: "crm:opportunities:read" },
    { key: "quotes", icon: "quotes", read: "crm:quotes:read" },
    { key: "orders", icon: "orders", read: "crm:orders:read" },
    { key: "contracts", icon: "contracts", read: "crm:contracts:read" },
    { key: "activities", icon: "activities", read: "crm:activities:read" },
    { key: "products", icon: "products", read: "crm:products:read" }
  ] },
  { section: "nav.section.database", items: [
    { key: "companies", icon: "companies", read: "crm:companies:read" },
    { key: "contacts", icon: "contacts", read: "crm:contacts:read" }
  ] },
  { section: "nav.section.service", items: [
    { key: "tickets", icon: "tickets", read: "crm:tickets:read" },
    { key: "forms", icon: "forms", read: "crm:forms:read" },
    { key: "goals", icon: "goals", read: "crm:goals:read" }
  ] },
  { section: "nav.section.workspace", items: [
    { key: "team", icon: "team", read: "crm:members:read" },
    { key: "notes", icon: "notes" },
    { key: "messages", icon: "messages" },
    { key: "automation", icon: "control", read: "crm:settings:read" },
    { key: "control", icon: "control", read: "crm:settings:read" },
    { key: "settings", icon: "settings" }
  ] }
];

// Helpdesk's page key is "tickets"; its label key is nav.helpdesk.
export const LABEL_KEY: Record<PageKey, string> = {
  dashboard: "nav.dashboard", feed: "nav.feed", reports: "nav.reports", reminders: "nav.reminders",
  leads: "nav.leads", opportunities: "nav.opportunities", quotes: "nav.quotes", orders: "nav.orders",
  contracts: "nav.contracts", activities: "nav.activities", products: "nav.products",
  companies: "nav.companies", contacts: "nav.contacts", tickets: "nav.helpdesk", forms: "nav.forms",
  goals: "nav.goals", team: "nav.team", control: "nav.control", settings: "nav.settings", messages: "nav.messages",
  notes: "nav.notes", automation: "nav.automation"
};
