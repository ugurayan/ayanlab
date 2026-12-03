#!/usr/bin/env python3
"""Generate HRM job industries + roles seed (Coople-style taxonomy)."""
from __future__ import annotations

import hashlib
import json
import re
import uuid
from pathlib import Path


def java_name_uuid(value: str) -> str:
    """Match Java {@code UUID.nameUUIDFromBytes(utf8)} used by Ids.parse(slug)."""
    digest = bytearray(hashlib.md5(value.encode("utf-8")).digest())
    digest[6] = (digest[6] & 0x0F) | 0x30
    digest[8] = (digest[8] & 0x3F) | 0x80
    return str(uuid.UUID(bytes=bytes(digest)))

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "ayanlab-hrm-backend/src/main/resources/db/hrm-job-catalog.json"
OUT_UI = ROOT / "ayanlab-hrm-ui/src/mock/hrm-job-catalog.json"

INDUSTRIES = [
    ("hospitality", "Hospitality & Food Service", "Restaurants, hotels, bars, and catering"),
    ("retail", "Retail & Sales", "Stores, checkout, merchandising, and promotions"),
    ("logistics", "Logistics & Warehouse", "Warehousing, picking, packing, and inventory"),
    ("healthcare", "Healthcare", "Clinical, care support, and patient-facing roles"),
    ("office", "Office & Administration", "Admin, customer service, and back office"),
    ("events", "Events & Catering", "Conferences, banquets, and on-site event staffing"),
    ("facilities", "Facilities & Maintenance", "Cleaning, maintenance, and building services"),
    ("construction", "Construction & Trades", "Skilled trades, construction labour, and site work"),
    ("manufacturing", "Manufacturing & Production", "Factory, assembly, and production lines"),
    ("transportation", "Transportation & Delivery", "Driving, courier, and fleet support"),
    ("security", "Security", "Venue, retail, and corporate security"),
    ("education", "Education & Childcare", "Teaching, tutoring, and childcare"),
    ("beauty", "Beauty & Wellness", "Salon, spa, and personal care"),
    ("sports", "Sports & Recreation", "Athletics, recreation, and venue operations"),
    ("professional", "Professional & Creative", "Specialist, creative, and knowledge work"),
]

# (name, category_id) — from Coople help/marketing, app screenshots, and extended catalog
ROLES: list[tuple[str, str]] = [
    # Hospitality
    ("Administrative Assistant", "office"),
    ("Alcohol Compliance Monitor", "hospitality"),
    ("Ambassador", "events"),
    ("Assistant / Floor Manager", "hospitality"),
    ("Banquet Captain", "events"),
    ("Barback", "hospitality"),
    ("Barista", "hospitality"),
    ("Bartender", "hospitality"),
    ("Bar Staff", "hospitality"),
    ("Busser", "hospitality"),
    ("Catering Assistant", "events"),
    ("Chef", "hospitality"),
    ("Commis Chef", "hospitality"),
    ("Dish / Prep", "hospitality"),
    ("Dishwasher", "hospitality"),
    ("Food & Hospitality Worker", "hospitality"),
    ("Food Service Worker", "hospitality"),
    ("Host / Hostess", "hospitality"),
    ("Host / Reservationist", "hospitality"),
    ("Hotel Housekeeper", "hospitality"),
    ("Hotel Housekeeping Supervisor", "hospitality"),
    ("Housekeeper - General", "facilities"),
    ("Housekeeping Assistant", "facilities"),
    ("Kitchen Porter", "hospitality"),
    ("Kitchen Assistant", "hospitality"),
    ("Line Cook", "hospitality"),
    ("Prep Cook", "hospitality"),
    ("Runner", "hospitality"),
    ("Server", "hospitality"),
    ("Waiter / Waitress", "hospitality"),
    ("Sous Chef / Kitchen Manager", "hospitality"),
    ("Room Attendant", "hospitality"),
    ("Front Desk Attendant", "hospitality"),
    ("Concierge", "hospitality"),
    ("Cloakroom Attendant", "events"),
    # Retail
    ("Brand Ambassador", "retail"),
    ("Cashier", "retail"),
    ("Counter Staff / Cashier", "retail"),
    ("Concession / Stand Worker", "retail"),
    ("Deli / Grocery", "retail"),
    ("Independent Merchandiser", "retail"),
    ("Retail Sales Assistant", "retail"),
    ("Sales Representative", "retail"),
    ("Stock Replenisher", "retail"),
    ("Visual Merchandiser", "retail"),
    ("Store Supervisor", "retail"),
    ("Fitting Room Associate", "retail"),
    # Logistics & warehouse
    ("Forklift Driver", "logistics"),
    ("Picker and Packer", "logistics"),
    ("Warehouse Operative", "logistics"),
    ("Inventory Clerk", "logistics"),
    ("Logistics Coordinator", "logistics"),
    ("Loading Dock Associate", "logistics"),
    ("Order Fulfillment Associate", "logistics"),
    ("Shipping Clerk", "logistics"),
    ("Receiving Clerk", "logistics"),
    ("Quality Control Inspector", "logistics"),
    # Transportation
    ("Delivery Driver", "transportation"),
    ("Assistant Delivery Driver", "transportation"),
    ("Driver", "transportation"),
    ("Bike Courier", "transportation"),
    ("Last-Mile Courier", "transportation"),
    ("Van Driver", "transportation"),
    ("Transportation Support", "transportation"),
    ("Fleet Washer", "transportation"),
    # Events
    ("Event Captain", "events"),
    ("Event Coordinator", "events"),
    ("Event Server", "events"),
    ("Event Setup and Takedown", "events"),
    ("Event Manager", "events"),
    ("Event Assistant", "events"),
    ("Registration Staff", "events"),
    ("Ticket Scanner", "events"),
    # Office
    ("Customer Service Representative", "office"),
    ("Customer Service Agent", "office"),
    ("Data Entry Clerk", "office"),
    ("Office Assistant", "office"),
    ("Receptionist", "office"),
    ("Executive Assistant", "office"),
    ("HR Specialist", "office"),
    ("Financial Analyst", "professional"),
    ("Growth Manager", "professional"),
    ("Marketing Specialist", "professional"),
    ("Compliance Officer", "office"),
    ("Call Center Agent", "office"),
    ("Payroll Administrator", "office"),
    # Healthcare
    ("Healthcare Professional", "healthcare"),
    ("Healthcare Support", "healthcare"),
    ("Nursing Assistant", "healthcare"),
    ("Caregiver", "healthcare"),
    ("Patient Transport Aide", "healthcare"),
    ("Medical Receptionist", "healthcare"),
    ("Pharmacy Assistant", "healthcare"),
    # Facilities & maintenance
    ("Custodial", "facilities"),
    ("Janitor", "facilities"),
    ("Maintenance Technician", "facilities"),
    ("Handyman", "facilities"),
    ("Groundskeeper", "facilities"),
    ("HVAC Technician", "facilities"),
    ("Service & Maintenance Worker", "facilities"),
    ("Window Cleaner", "facilities"),
    ("Pest Control Technician", "facilities"),
    # Construction & trades
    ("Carpenter", "construction"),
    ("Construction & Trades Worker", "construction"),
    ("Construction & Infrastructure Engineer", "construction"),
    ("Electrician", "construction"),
    ("Plumber", "construction"),
    ("Painter", "construction"),
    ("Roofer", "construction"),
    ("Drywall Installer", "construction"),
    ("General Labor", "construction"),
    ("Heavy Equipment Operator", "construction"),
    # Manufacturing
    ("Manufacturing & Production Worker", "manufacturing"),
    ("Assembly Line Worker", "manufacturing"),
    ("Machine Operator", "manufacturing"),
    ("Production Supervisor", "manufacturing"),
    ("Packaging Operator", "manufacturing"),
    ("Resource Extraction Worker", "manufacturing"),
    # Security
    ("Security", "security"),
    ("Security Officer", "security"),
    ("Door Supervisor", "security"),
    ("CCTV Operator", "security"),
    # Education
    ("Teacher / Tutor", "education"),
    ("Childcare Worker", "education"),
    ("Teaching Assistant", "education"),
    ("After-School Program Leader", "education"),
    # Beauty
    ("Beauty Professional", "beauty"),
    ("Hair Stylist", "beauty"),
    ("Nail Technician", "beauty"),
    ("Spa Attendant", "beauty"),
    # Sports
    ("Sports & Athletics Professionals", "sports"),
    ("Lifeguard", "sports"),
    ("Fitness Instructor", "sports"),
    ("Recreation Attendant", "sports"),
    # Professional / specialist (extended +50)
    ("Creative Professional", "professional"),
    ("Legal Professional", "professional"),
    ("Trading Specialist", "professional"),
    ("Information Technology & Software Professional", "professional"),
    ("Electrical & Computer Systems Technician", "professional"),
    ("Environmental & Resource Engineer", "professional"),
    ("Firefighter", "professional"),
    ("Flight Attendant", "transportation"),
    ("General Manager", "office"),
    ("Supervisor", "office"),
    ("Specialized Service Worker", "professional"),
    ("Business Analyst", "professional"),
    ("Project Coordinator", "professional"),
    ("Social Media Coordinator", "professional"),
    ("Graphic Designer", "professional"),
    ("Photographer", "professional"),
    ("Videographer", "professional"),
    ("Copywriter", "professional"),
    ("Interpreter", "professional"),
    ("Translator", "professional"),
    ("Lab Technician", "healthcare"),
    ("Dental Assistant", "healthcare"),
    ("Veterinary Assistant", "healthcare"),
    ("Landscape Labourer", "construction"),
    ("Solar Panel Installer", "construction"),
    ("Welder", "construction"),
    ("Scaffolder", "construction"),
    ("Demolition Labourer", "construction"),
    ("Traffic Marshal", "construction"),
    ("Parking Attendant", "transportation"),
    ("Rail Support Worker", "transportation"),
    ("Airport Ground Crew", "transportation"),
    ("Agricultural Worker", "manufacturing"),
    ("Baker", "hospitality"),
    ("Butcher", "retail"),
    ("Fishmonger", "retail"),
    ("Florist", "retail"),
    ("Personal Shopper", "retail"),
    ("Mystery Shopper", "retail"),
    ("Inventory Auditor", "logistics"),
    ("Cold Storage Operator", "logistics"),
    ("Recycler / Sorter", "logistics"),
    ("Laundry Attendant", "facilities"),
    ("Pool Maintenance Technician", "facilities"),
    ("AV Technician", "events"),
    ("Stagehand", "events"),
    ("Usher", "events"),
    ("Sommelier", "hospitality"),
    ("Pastry Chef", "hospitality"),
    ("Buffet Attendant", "hospitality"),
    ("Room Service Attendant", "hospitality"),
    ("Night Auditor", "hospitality"),
    ("Valet Attendant", "transportation"),
    ("Warehouse Team Lead", "logistics"),
    ("Retail Inventory Specialist", "retail"),
    ("E-commerce Packer", "logistics"),
]


def slug(name: str) -> str:
    s = name.lower()
    s = re.sub(r"[^a-z0-9]+", "_", s)
    s = re.sub(r"_+", "_", s).strip("_")
    return s[:64] or "role"


def main() -> None:
    seen: set[str] = set()
    categories = [
        {
            "id": cat_id,
            "uuid": java_name_uuid(cat_id),
            "name": name,
            "description": desc,
        }
        for cat_id, name, desc in INDUSTRIES
    ]
    roles = []
    for name, cat_id in ROLES:
        role_id = slug(name)
        base = role_id
        n = 2
        while role_id in seen:
            role_id = f"{base}_{n}"
            n += 1
        seen.add(role_id)
        roles.append(
            {
                "id": role_id,
                "uuid": java_name_uuid(role_id),
                "name": name,
                "nameKey": f"roles.{role_id}",
                "description": f"Flexible staffing role: {name}.",
                "descriptionKey": f"roles.{role_id}.description",
                "categoryId": cat_id,
                "requiredSkills": ["customer_service", "teamwork"],
            }
        )

    payload = {
        "$schema": "ayanlab-hrm-job-catalog",
        "version": 1,
        "source": "Coople public job profiles + employer catalog (inferred taxonomy)",
        "jobRoleCategories": categories,
        "jobRoles": roles,
    }
    text = json.dumps(payload, indent=2, ensure_ascii=False) + "\n"
    for path in (OUT, OUT_UI):
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text, encoding="utf-8")
        print(f"Wrote {len(categories)} industries, {len(roles)} roles → {path}")


if __name__ == "__main__":
    main()