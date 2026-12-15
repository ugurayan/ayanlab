import '../api/api_client.dart';
import '../models/models.dart';

/// All CRM calls used by the screens. Keeps paths and JSON mapping out of the widgets.
class CrmRepo {
  CrmRepo._();
  static final _api = ApiClient.instance;

  static List<T> _list<T>(dynamic data, T Function(Json) make) =>
      (data as List? ?? const []).whereType<Json>().map(make).toList();

  // ----- sales records -----
  static Future<List<Company>> companies() async =>
      _list(await _api.get('/crm/api/companies'), Company.fromJson);
  static Future<Company> saveCompany(String? id, Json body) async => Company.fromJson(
      (id == null ? await _api.post('/crm/api/companies', body: body) : await _api.put('/crm/api/companies/$id', body: body)) as Json);
  static Future<void> deleteCompany(String id) async => _api.delete('/crm/api/companies/$id');

  static Future<List<Contact>> contacts() async => _list(await _api.get('/crm/api/contacts'), Contact.fromJson);
  static Future<Contact> saveContact(String? id, Json body) async => Contact.fromJson(
      (id == null ? await _api.post('/crm/api/contacts', body: body) : await _api.put('/crm/api/contacts/$id', body: body)) as Json);
  static Future<void> deleteContact(String id) async => _api.delete('/crm/api/contacts/$id');
  static Future<void> setStarred(String id, bool starred) async =>
      _api.patch('/crm/api/contacts/$id/star', body: {'starred': starred});

  static Future<List<Opportunity>> opportunities() async =>
      _list(await _api.get('/crm/api/opportunities'), Opportunity.fromJson);
  static Future<Opportunity> saveOpportunity(String? id, Json body) async => Opportunity.fromJson(
      (id == null ? await _api.post('/crm/api/opportunities', body: body) : await _api.put('/crm/api/opportunities/$id', body: body)) as Json);
  static Future<List<Json>> stages() async => _list(await _api.get('/crm/api/opportunities/stages'), (j) => j);

  static Future<List<Quote>> quotes() async => _list(await _api.get('/crm/api/quotes'), Quote.fromJson);
  static Future<Json> quoteDetail(String id) async => await _api.get('/crm/api/quotes/$id') as Json;
  static Future<Json> saveQuote(String? id, Json body) async =>
      (id == null ? await _api.post('/crm/api/quotes', body: body) : await _api.put('/crm/api/quotes/$id', body: body)) as Json;
  static Future<void> deleteQuote(String id) async => _api.delete('/crm/api/quotes/$id');

  static Future<List<SalesOrder>> orders() async => _list(await _api.get('/crm/api/orders'), SalesOrder.fromJson);
  static Future<Json> saveOrder(String? id, Json body) async =>
      (id == null ? await _api.post('/crm/api/orders', body: body) : await _api.put('/crm/api/orders/$id', body: body)) as Json;

  static Future<List<Product>> products() async => _list(await _api.get('/crm/api/products'), Product.fromJson);
  static Future<Product> saveProduct(String? id, Json body) async => Product.fromJson(
      (id == null ? await _api.post('/crm/api/products', body: body) : await _api.put('/crm/api/products/$id', body: body)) as Json);
  static Future<List<ProductCategory>> productCategories() async =>
      _list(await _api.get('/crm/api/product-categories'), ProductCategory.fromJson);
  static Future<ProductCategory> createProductCategory(String name) async =>
      ProductCategory.fromJson(await _api.post('/crm/api/product-categories', body: {'name': name}) as Json);
  static Future<void> deleteProduct(String id) async => _api.delete('/crm/api/products/$id');

  // ----- tags -----
  static Future<List<TagItem>> tags() async => _list(await _api.get('/crm/api/tags'), TagItem.fromJson);
  static Future<TagItem> createTag(String name, String color) async =>
      TagItem.fromJson(await _api.post('/crm/api/tags', body: {'name': name, 'color': color}) as Json);
  static Future<void> deleteTag(String id) async => _api.delete('/crm/api/tags/$id');

  // ----- directory and access -----
  static Future<List<Department>> departments() async => _list(await _api.get('/crm/api/departments'), Department.fromJson);
  static Future<Department> saveDepartment(String? id, String name, String? code) async {
    final body = {'name': name, 'code': code};
    final data = id == null ? await _api.post('/crm/api/departments', body: body) : await _api.put('/crm/api/departments/$id', body: body);
    return Department.fromJson(data as Json);
  }
  static Future<void> deleteDepartment(String id) async => _api.delete('/crm/api/departments/$id');

  /// Creates activities. Returns one entry per created activity (several when split per relation).
  static Future<List<Json>> createActivities(Json body) async =>
      _list(await _api.post('/crm/api/activities', body: body), (j) => j);

  // ----- in-app notifications -----
  static Future<List<AppNotification>> notifications() async =>
      _list(await _api.get('/crm/api/notifications'), AppNotification.fromJson);
  static Future<void> markNotificationRead(String id) async => _api.post('/crm/api/notifications/$id/read');
  static Future<void> markAllNotificationsRead() async => _api.post('/crm/api/notifications/read-all');
  static Future<int> notificationRetentionDays() async {
    final j = await _api.get('/crm/api/notification-settings') as Json;
    return (j['retentionDays'] as num?)?.toInt() ?? 7;
  }
  static Future<void> saveNotificationRetentionDays(int days) async =>
      _api.put('/crm/api/notification-settings', body: {'retentionDays': days});

  // ----- internal messages and presence -----
  static Future<List<InternalMessage>> messages(String folder) async =>
      _list(await _api.get('/crm/api/messages?folder=$folder'), InternalMessage.fromJson);
  static Future<int> unreadMessages() async {
    final j = await _api.get('/crm/api/messages/unread-count') as Json;
    return (j['unread'] as num?)?.toInt() ?? 0;
  }
  static Future<List<InternalMessage>> conversation(String peerId) async =>
      _list(await _api.get('/crm/api/messages/conversation/$peerId'), InternalMessage.fromJson);
  static Future<void> sendMessage(List<String> recipients, String? subject, String body, String? parentId) async =>
      _api.post('/crm/api/messages', body: {
        'recipientProfileIds': recipients,
        'subject': subject,
        'body': body,
        'parentId': parentId,
      });
  static Future<void> markMessageRead(String id) async => _api.post('/crm/api/messages/$id/read');
  static Future<void> hideMessage(String id) async => _api.delete('/crm/api/messages/$id');
  static Future<void> heartbeat() async => _api.post('/crm/api/presence/heartbeat');
  static Future<String> myPresenceStatus() async {
    final j = await _api.get('/crm/api/presence/me') as Json;
    return j['status']?.toString() ?? 'AVAILABLE';
  }
  static Future<void> setMyPresenceStatus(String status) async =>
      _api.put('/crm/api/presence/me', body: {'status': status});
  static Future<List<PresenceEntry>> presenceRoster() async =>
      _list(await _api.get('/crm/api/presence/roster'), PresenceEntry.fromJson);
  static Future<Set<String>> onlineProfileIds() async {
    final list = await _api.get('/crm/api/presence') as List<dynamic>;
    return list.map((e) => e.toString()).toSet();
  }

  static Future<List<Member>> members() async => _list(await _api.get('/crm/api/members'), Member.fromJson);
  static Future<Member> assignAccessProfile(String memberId, String? profileId) async => Member.fromJson(
      await _api.put('/crm/api/members/$memberId/access-profile', body: {'accessProfileId': profileId}) as Json);

  static Future<List<AccessProfile>> accessProfiles() async =>
      _list(await _api.get('/crm/api/access-profiles'), AccessProfile.fromJson);
  static Future<AccessProfile> saveAccessProfile(String? id, String name, String? description, List<String> modules) async {
    final body = {'name': name, 'description': description, 'modules': modules};
    final data = id == null
        ? await _api.post('/crm/api/access-profiles', body: body)
        : await _api.put('/crm/api/access-profiles/$id', body: body);
    return AccessProfile.fromJson(data as Json);
  }
  static Future<void> deleteAccessProfile(String id) async => _api.delete('/crm/api/access-profiles/$id');

  static Future<Json> access(String type, String id) async => await _api.get('/crm/api/records/$type/$id/access') as Json;
  static Future<void> saveAccess(String type, String id, Json body) async =>
      _api.put('/crm/api/records/$type/$id/access', body: body);

  // ----- home and other modules -----
  static Future<Json> dashboard() async => await _api.get('/crm/api/dashboard') as Json;
  static Future<List<Json>> list(String path) async => _list(await _api.get(path), (j) => j);
  static Future<void> sendFeedback(String message) async =>
      _api.post('/crm/api/settings/feedback', body: {'message': message});
  static Future<Json> me() async => await _api.get('/crm/api/members/me') as Json;
}
