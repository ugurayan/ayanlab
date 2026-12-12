// Lightweight view models for the CRM JSON. Only the fields the mobile screens use are mapped.

String? _s(Object? v) => v?.toString();
double _d(Object? v) => v == null ? 0 : (v is num ? v.toDouble() : double.tryParse(v.toString()) ?? 0);
int _i(Object? v) => v == null ? 0 : (v is num ? v.toInt() : int.tryParse(v.toString()) ?? 0);
bool _b(Object? v) => v == true;

class Company {
  final String id, name;
  final String? tradingName, phone, mobile, fax, email, website, addressLine1, city, state, postalCode, country;
  final String? taxId, description, industry;
  final int? paymentDueDays;
  final bool publishToFeed;

  Company.fromJson(Map<String, dynamic> j)
      : id = _s(j['id'])!,
        name = _s(j['name']) ?? '',
        tradingName = _s(j['tradingName']),
        phone = _s(j['phone']),
        mobile = _s(j['mobile']),
        fax = _s(j['fax']),
        email = _s(j['email']),
        website = _s(j['website']),
        addressLine1 = _s(j['addressLine1']),
        city = _s(j['city']),
        state = _s(j['state']),
        postalCode = _s(j['postalCode']),
        country = _s(j['country']),
        taxId = _s(j['taxId']),
        description = _s(j['description']),
        industry = _s(j['industry']),
        paymentDueDays = j['paymentDueDays'] == null ? null : _i(j['paymentDueDays']),
        publishToFeed = _b(j['publishToFeed']);
}

class Contact {
  final String id, firstName, lastName;
  final String? jobTitle, email, mobile, whatsapp, workPhone, fax, website, addressLine1, city, state;
  final String? postalCode, country, description, companyId;
  final bool starred;
  final int? paymentDueDays;

  Contact.fromJson(Map<String, dynamic> j)
      : id = _s(j['id'])!,
        firstName = _s(j['firstName']) ?? '',
        lastName = _s(j['lastName']) ?? '',
        jobTitle = _s(j['jobTitle']),
        email = _s(j['email']),
        mobile = _s(j['mobile']),
        whatsapp = _s(j['whatsapp']),
        workPhone = _s(j['workPhone']),
        fax = _s(j['fax']),
        website = _s(j['website']),
        addressLine1 = _s(j['addressLine1']),
        city = _s(j['city']),
        state = _s(j['state']),
        postalCode = _s(j['postalCode']),
        country = _s(j['country']),
        description = _s(j['description']),
        companyId = _s(j['companyId']),
        starred = _b(j['starred']),
        paymentDueDays = j['paymentDueDays'] == null ? null : _i(j['paymentDueDays']);

  String get fullName => '$firstName $lastName'.trim();
}

class Opportunity {
  final String id, name, currency, status, stage;
  final String? companyId, contactId, details, expectedCloseDate;
  final double expectedAmount;
  final int probability;

  Opportunity.fromJson(Map<String, dynamic> j)
      : id = _s(j['id'])!,
        name = _s(j['name']) ?? '',
        currency = _s(j['currency']) ?? 'USD',
        status = _s(j['status']) ?? 'OPEN',
        stage = _s(j['stage']) ?? '',
        companyId = _s(j['companyId']),
        contactId = _s(j['contactId']),
        details = _s(j['details']),
        expectedCloseDate = _s(j['expectedCloseDate']),
        expectedAmount = _d(j['expectedAmount']),
        probability = _i(j['probability']);
}

class Quote {
  final String id, currency, status;
  final String? quoteNumber, subject, companyId, contactId, opportunityId, discountType;
  final bool pricesIncludeTax;
  final double discountValue, total;

  Quote.fromJson(Map<String, dynamic> j)
      : id = _s(j['id'])!,
        currency = _s(j['currency']) ?? 'USD',
        status = _s(j['status']) ?? 'DRAFT',
        quoteNumber = _s(j['quoteNumber']),
        subject = _s(j['subject']),
        companyId = _s(j['companyId']),
        contactId = _s(j['contactId']),
        opportunityId = _s(j['opportunityId']),
        discountType = _s(j['discountType']),
        pricesIncludeTax = _b(j['pricesIncludeTax']),
        discountValue = _d(j['discountValue']),
        total = _d(j['total']);
}

class SalesOrder {
  final String id, currency, status, direction;
  final String? orderNumber, companyId, notes;
  final double total;

  SalesOrder.fromJson(Map<String, dynamic> j)
      : id = _s(j['id'])!,
        currency = _s(j['currency']) ?? 'USD',
        status = _s(j['status']) ?? 'NEW',
        direction = _s(j['direction']) ?? 'CUSTOMER',
        orderNumber = _s(j['orderNumber']),
        companyId = _s(j['companyId']),
        notes = _s(j['notes']),
        total = _d(j['total']);
}

class Product {
  final String id, name, currency;
  final String? sku, description;
  final double unitPrice, taxRate;
  final bool active;

  Product.fromJson(Map<String, dynamic> j)
      : id = _s(j['id'])!,
        name = _s(j['name']) ?? '',
        currency = _s(j['currency']) ?? 'USD',
        sku = _s(j['sku']),
        description = _s(j['description']),
        unitPrice = _d(j['unitPrice']),
        taxRate = _d(j['taxRate']),
        active = j['active'] != false;
}

class Member {
  final String id, profileId;
  final String displayName;
  final String? email, jobTitle, departmentId, accessProfileId;
  final bool active;

  Member.fromJson(Map<String, dynamic> j)
      : id = _s(j['id'])!,
        profileId = _s(j['profileId']) ?? '',
        displayName = _s(j['displayName']) ?? '',
        email = _s(j['email']),
        jobTitle = _s(j['jobTitle']),
        departmentId = _s(j['departmentId']),
        accessProfileId = _s(j['accessProfileId']),
        active = j['active'] != false;
}

class Department {
  final String id, name;
  final String? code;

  Department.fromJson(Map<String, dynamic> j)
      : id = _s(j['id'])!,
        name = _s(j['name']) ?? '',
        code = _s(j['code']);
}

class AccessProfile {
  final String id, name;
  final String? description;
  final List<String> modules;
  final int memberCount;

  AccessProfile.fromJson(Map<String, dynamic> j)
      : id = _s(j['id'])!,
        name = _s(j['name']) ?? '',
        description = _s(j['description']),
        modules = (j['modules'] as List? ?? const []).map((e) => e.toString()).toList(),
        memberCount = _i(j['memberCount']);
}

class TagItem {
  final String id, name, color;
  TagItem.fromJson(Map<String, dynamic> j)
      : id = _s(j['id']) ?? _s(j['name'])!,
        name = _s(j['name']) ?? '',
        color = _s(j['color']) ?? '#7C8B99';
}

/// A record as a generic map, for modules that only need list and detail rendering.
typedef Json = Map<String, dynamic>;
