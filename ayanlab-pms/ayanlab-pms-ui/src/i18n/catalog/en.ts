import type { MessageTree } from "../types";

export const en: MessageTree = {
  common: {
    language: "Language",
    save: "Save",
    cancel: "Cancel",
    loading: "Loading…",
    legalDisclaimer:
      "Demo legal copy for product review only. Have counsel review before production."
  },
  shell: {
    dashboard: "Dashboard",
    apsisLite: "Apsis lite mode",
    mockOnly: "Mock only",
    signOut: "Sign out",
    myProfile: "My profile"
  },
  nav: {
    rentals: "Rentals",
    leasing: "Leasing",
    associations: "Associations",
    accounting: "Accounting",
    maintenance: "Maintenance",
    tasks: "Tasks",
    communication: "Communication",
    files: "Files",
    reports: "Reports",
    shortcuts: "Shortcuts",
    portals: "Portals",
    tr: "TR (Apsiyon)",
    marketplace: "Marketplace",
    settings: "Settings",
    supportLegal: "Support, Info & Legal",
    properties: "Properties",
    rentRoll: "Rent roll",
    tenants: "Tenants",
    owners: "Rental owners",
    balances: "Outstanding balances",
    listings: "Listings",
    prospects: "Prospects",
    applications: "Applications",
    leases: "Leases",
    commercial: "Commercial terms",
    renewals: "Renewals",
    associationsList: "Associations",
    occupants: "Owner / occupant",
    violations: "Violations",
    architectural: "Architectural",
    assessments: "Assessments / aidat",
    coopShares: "Co-op shares",
    boardPackets: "Board packets",
    coa: "Chart of accounts",
    transactions: "Transactions",
    bank: "Bank accounts",
    bills: "Bills",
    recurring: "Recurring",
    eft: "EFT approvals",
    budget: "Budget",
    companyFinancials: "Company financials",
    maintRequests: "Requests",
    workOrders: "Work orders",
    vendors: "Vendors",
    inspections: "Inspections",
    tasksList: "Tasks",
    recurringTasks: "Recurring tasks",
    announcements: "Announcements",
    emailTemplates: "Email templates",
    smsLog: "SMS log",
    mailing: "Mailing campaigns",
    messages: "Messages",
    fileLibrary: "File library",
    reportsList: "Reports",
    analyticsHub: "Analytics Hub",
    quickActions: "Quick actions",
    residentCenter: "Resident Center",
    tenantPreview: "Tenant preview",
    ownerPreview: "Owner preview",
    publicSite: "Public site",
    trLatePenalty: "Late penalty",
    trMeters: "Meter readings",
    trEnforcement: "Enforcement",
    trAts: "Debt inquiry code",
    trParcels: "Parcel locker",
    trPatrol: "Patrol routes",
    trAccess: "Access control",
    trTimesheets: "Staff timesheets",
    trWhatsapp: "WhatsApp templates",
    addons: "Add-on services",
    marketplaceApps: "Marketplace",
    orgSettings: "Org settings",
    subscriptions: "Subscriptions",
    profile: "My profile",
    application: "Application settings",
    about: "About / About us",
    helpFaq: "Help center / FAQ",
    contact: "Contact us / Support",
    feedback: "Feedback / Report a bug",
    terms: "Terms of service",
    privacy: "Privacy policy",
    cookies: "Cookie policy",
    licenses: "Licenses / Open source",
    kvkk: "KVKK notice (TR)",
    distanceSales: "Distance sales agreement (TR)",
    preInformation: "Pre-information form (TR)",
    cancellation: "Cancellation & refund (TR)",
    accountDeletion: "Account & data deletion"
  },
  profile: {
    title: "My profile",
    subtitle: "Your identity in this organization",
    displayName: "Display name",
    email: "Email",
    roles: "Roles",
    organization: "Organization",
    password: "Password",
    passwordHint: "Change password via platform account (mock)",
    updateMock: "Save profile (mock)"
  },
  appSettings: {
    title: "Application settings",
    subtitle: "Language, region, and notifications",
    theme: "Appearance",
    themeSystem: "Match system",
    themeLight: "Light",
    themeDark: "Dark",
    locale: "Interface language",
    timezone: "Timezone",
    dateFormat: "Date format",
    emailNotif: "Email notifications",
    pushNotif: "Push notifications (mobile)",
    denseTables: "Dense table layout",
    saved: "Preferences saved (local mock)"
  },
  login: {
    title: "AyanLab Property Management",
    demoAccounts: "Demo accounts",
    oneClick: "1-click sign-in",
    manual: "Manual sign-in",
    email: "Email",
    password: "Password",
    signIn: "Sign in with email",
    signUp: "Create an account",
    demoHint: "Demo review — quick accounts (password:"
  },
  dashboard: {
    title: "Dashboard",
    subtitleMock: "Role-based widgets (mock)",
    subtitleApi: "Role-based widgets (API)",
    customize: "Customize widgets",
    reset: "Reset to role default",
    view: "View",
    roleLabel: "View as",
    hiddenCount: "hidden",
    patrolTonight: "Checkpoints tonight",
    eftPending: "EFT approvals pending",
    vacant: "Vacant",
    pendingApps: "Pending apps",
    openViolations: "open violations",
    delinquent: "Delinquent",
    widgets: {
      balances: "Outstanding balances",
      tasks: "Open tasks",
      maintenance: "Maintenance (overdue)",
      insurance: "Renters insurance",
      expiringLeases: "Expiring leases",
      listings: "Listings & applications",
      activity: "Recent activity",
      violations: "Violations & association balances",
      bank: "Bank feed (unmatched)",
      billsEft: "Bills & EFT",
      patrol: "Patrol progress"
    }
  },
  "modules": {
    "core": {
      "name": "Core",
      "description": "Dashboard, tasks, files, settings, users and roles. Included with every account."
    },
    "rentals": {
      "name": "Rentals",
      "description": "Properties, units, tenants, rent roll, rental owners and outstanding balances."
    },
    "leasing": {
      "name": "Leasing",
      "description": "Listings, applicants, leases, draft leases and renewals."
    },
    "associations": {
      "name": "Associations",
      "description": "HOA and condo associations, ownership accounts, violations and architectural requests."
    },
    "accounting": {
      "name": "Accounting",
      "description": "General ledger, banking, bills, recurring transactions, EFT approvals, budgets and chart of accounts."
    },
    "maintenance": {
      "name": "Maintenance",
      "description": "Maintenance requests, work orders, vendors and property inspections."
    },
    "communication": {
      "name": "Communication",
      "description": "Announcements, text messages, mailings and email templates."
    },
    "portals": {
      "name": "Portals",
      "description": "Resident Center, owner and tenant portals and the public website."
    },
    "analytics": {
      "name": "Analytics Hub",
      "description": "Advanced reports: leasing performance, expenses and association performance."
    },
    "trCompliance": {
      "name": "Turkey operations",
      "description": "Late penalties, meter readings, enforcement, debt inquiry codes, parcels, patrol, access control and timesheets."
    },
    "locked": "Not purchased",
    "perMonth": "per month",
    "perMonthShort": "/mo",
    "priceNote": "Billed monthly for this module.",
    "addModule": "Add module",
    "roleRestricted": "Not available for your role",
    "notPurchased": "Not purchased",
    "roleRestrictedHint": "Ask your organization administrator if you need access to this module."
  },
  "signup": {
    "title": "Create your account",
    "subtitle": "Set up your property management workspace in a few steps.",
    "progress": "Signup progress",
    "stepOf": "Step",
    "steps": {
      "account": "Account",
      "verify": "Verify",
      "category": "Account type",
      "details": "Details",
      "modules": "Modules",
      "review": "Review"
    },
    "next": "Next",
    "back": "Back",
    "finish": "Create account",
    "backToLogin": "Back to sign in",
    "errors": {
      "required": "Please fill in all required fields.",
      "emailInvalid": "Enter a valid email address.",
      "passwordShort": "Password must be at least 8 characters.",
      "passwordMismatch": "Passwords do not match.",
      "generic": "Something went wrong. Please try again."
    },
    "account": {
      "firstName": "First name",
      "lastName": "Last name",
      "email": "Email",
      "country": "Phone country",
      "phone": "Mobile number",
      "password": "Password",
      "confirmPassword": "Confirm password",
      "hint": "Use at least 8 characters. We will send codes to your email and mobile number."
    },
    "verify": {
      "subtitle": "Enter the codes we sent to your email and mobile number.",
      "emailCode": "Email code",
      "mobileCode": "Mobile code",
      "mockHint": "Demo mode: use 123456 for both codes."
    },
    "category": {
      "title": "Who is this account for?",
      "personal": "Personal",
      "personalDesc": "You use or manage properties yourself: resident, owner, vendor or maintenance worker.",
      "organization": "Organization",
      "organizationDesc": "A management company, association or service business with a shared workspace."
    },
    "personalType": {
      "title": "Your role",
      "TENANT_RENTER": "Resident / renter",
      "TENANT_RENTERDesc": "Pay rent, submit maintenance requests and read announcements.",
      "PROPERTY_OWNER": "Rental owner",
      "PROPERTY_OWNERDesc": "See statements, balances and leases on your properties.",
      "VENDOR": "Vendor",
      "VENDORDesc": "Receive and update work orders assigned to your company.",
      "MAINTENANCE": "Maintenance worker",
      "MAINTENANCEDesc": "Work on the tasks and requests assigned to you."
    },
    "org": {
      "modeTitle": "How do you want to set up the organization?",
      "modeNew": "Create a new organization",
      "modeInvite": "Join with an invite code",
      "modeRequest": "Request to join an existing organization",
      "companyType": "Organization type",
      "legalName": "Legal name",
      "workspaceShortCode": "Workspace short code",
      "companyEmail": "Company email",
      "companyPhone": "Company phone",
      "address": "Street address",
      "city": "City",
      "state": "State / region",
      "zip": "ZIP / postal code",
      "newRoleHint": "You will be the organization administrator.",
      "inviteCode": "Invite code",
      "searchLabel": "Search organizations by name",
      "searchHint": "Type at least 3 letters.",
      "search": "Search",
      "noResults": "No organizations found yet."
    },
    "companyType": {
      "LANDLORD_PROPERTY_OWNER": "Landlord / property owner",
      "HOA": "HOA / condo association",
      "REAL_ESTATE": "Real estate company",
      "VENDOR": "Vendor company",
      "MAINTENANCE": "Maintenance company"
    },
    "modules": {
      "title": "Choose your modules",
      "subtitle": "Each module is priced separately. Core is included. You can change modules later in Settings → Subscriptions.",
      "included": "Included",
      "total": "Monthly total"
    },
    "review": {
      "title": "Review",
      "name": "Name",
      "email": "Email",
      "accountType": "Account type",
      "organization": "Organization",
      "modules": "Modules",
      "note": "Your selected modules are shown as purchased after sign-up in this demo."
    }
  }
};