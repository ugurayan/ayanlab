// Depo, adres araması, depolar arası transfer ve irsaliye modelleri (web UI ile aynı alanlar).

double _num(dynamic v) => v == null ? 0 : (v as num).toDouble();

double? _numOrNull(dynamic v) => v == null ? null : (v as num).toDouble();

String _str(dynamic v) => v == null ? '' : v.toString();

/// Onay akışı durumu. IN_PROGRESS → APPROVED → COMPLETED; CHANGES_REQUESTED ve REJECTED ayrı dallardır.
enum StockStatus {
  inProgress('IN_PROGRESS'),
  changesRequested('CHANGES_REQUESTED'),
  approved('APPROVED'),
  rejected('REJECTED'),
  completed('COMPLETED');

  const StockStatus(this.wire);
  final String wire;

  static StockStatus parse(String? v) => StockStatus.values.firstWhere(
        (s) => s.wire == v,
        orElse: () => StockStatus.inProgress,
      );
}

/// Depo tipi: OWN, WAREHOUSE_ONLY, THIRD_PARTY, TRANSIT.
class Warehouse {
  final int id;
  final String code;
  final String warehouseType;
  final String name;
  final String displayName;
  final String address;
  final String addressLine2;
  final String city;
  final String stateCode;
  final String postalCode;
  final String countryCode;
  final String contactName;
  final String contactPhone;
  final String description;
  final String placeId;
  final double? latitude;
  final double? longitude;
  final bool defaultWarehouse;
  final bool allowNegativeStock;
  final bool active;
  final int productCount;
  final double units;
  final double saleValue;

  Warehouse({
    required this.id,
    required this.code,
    required this.warehouseType,
    required this.name,
    required this.displayName,
    required this.address,
    required this.addressLine2,
    required this.city,
    required this.stateCode,
    required this.postalCode,
    required this.countryCode,
    required this.contactName,
    required this.contactPhone,
    required this.description,
    required this.placeId,
    required this.latitude,
    required this.longitude,
    required this.defaultWarehouse,
    required this.allowNegativeStock,
    required this.active,
    required this.productCount,
    required this.units,
    required this.saleValue,
  });

  factory Warehouse.fromJson(Map<String, dynamic> j) => Warehouse(
        id: j['id'] as int,
        code: _str(j['code']),
        warehouseType: _str(j['warehouseType']).isEmpty ? 'OWN' : _str(j['warehouseType']),
        name: _str(j['name']),
        displayName: _str(j['displayName']).isEmpty ? _str(j['name']) : _str(j['displayName']),
        address: _str(j['address']),
        addressLine2: _str(j['addressLine2']),
        city: _str(j['city']),
        stateCode: _str(j['stateCode']),
        postalCode: _str(j['postalCode']),
        countryCode: _str(j['countryCode']).isEmpty ? 'US' : _str(j['countryCode']),
        contactName: _str(j['contactName']),
        contactPhone: _str(j['contactPhone']),
        description: _str(j['description']),
        placeId: _str(j['placeId']),
        latitude: _numOrNull(j['latitude']),
        longitude: _numOrNull(j['longitude']),
        defaultWarehouse: j['defaultWarehouse'] as bool? ?? false,
        allowNegativeStock: j['allowNegativeStock'] as bool? ?? false,
        active: j['active'] as bool? ?? true,
        productCount: (j['productCount'] as int?) ?? 0,
        units: _num(j['units']),
        saleValue: _num(j['saleValue']),
      );

  /// "1 Market St, Floor 2, Los Angeles, CA 90001" — boş parçalar atlanır.
  String get formattedAddress {
    final cityLine = [city, [stateCode, postalCode].where((e) => e.isNotEmpty).join(' ')]
        .where((e) => e.isNotEmpty)
        .join(', ');
    return [address, addressLine2, cityLine].where((e) => e.trim().isNotEmpty).join(', ');
  }
}

/// Google adres önerisi (en fazla 5; en az 3 karakter).
class PlaceSuggestion {
  final String placeId;
  final String description;

  PlaceSuggestion({required this.placeId, required this.description});

  factory PlaceSuggestion.fromJson(Map<String, dynamic> j) =>
      PlaceSuggestion(placeId: _str(j['placeId']), description: _str(j['description']));
}

/// Seçilen önerinin adres alanları. Satır 2 (oda/kat) kullanıcı tarafından elle girilir.
class PlaceDetails {
  final String placeId;
  final String formattedAddress;
  final String addressLine1;
  final String city;
  final String state;
  final String postalCode;
  final String countryCode;
  final double? latitude;
  final double? longitude;

  PlaceDetails({
    required this.placeId,
    required this.formattedAddress,
    required this.addressLine1,
    required this.city,
    required this.state,
    required this.postalCode,
    required this.countryCode,
    required this.latitude,
    required this.longitude,
  });

  factory PlaceDetails.fromJson(Map<String, dynamic> j) => PlaceDetails(
        placeId: _str(j['placeId']),
        formattedAddress: _str(j['formattedAddress']),
        addressLine1: _str(j['addressLine1']),
        city: _str(j['city']),
        state: _str(j['state']),
        postalCode: _str(j['postalCode']),
        countryCode: _str(j['countryCode']).isEmpty ? 'US' : _str(j['countryCode']),
        latitude: _numOrNull(j['latitude']),
        longitude: _numOrNull(j['longitude']),
      );
}

class StockLineRow {
  final int productId;
  final double quantity;

  StockLineRow({required this.productId, required this.quantity});

  factory StockLineRow.fromJson(Map<String, dynamic> j) =>
      StockLineRow(productId: j['productId'] as int, quantity: _num(j['quantity']));

  Map<String, dynamic> toJson() => {'productId': productId, 'quantity': quantity};
}

class StockWorkflowEvent {
  final String action;
  final String actor;
  final String note;
  final DateTime? createdAt;

  StockWorkflowEvent({required this.action, required this.actor, required this.note, required this.createdAt});

  factory StockWorkflowEvent.fromJson(Map<String, dynamic> j) => StockWorkflowEvent(
        action: _str(j['action']),
        actor: _str(j['actor']),
        note: _str(j['note']),
        createdAt: j['createdAt'] == null ? null : DateTime.tryParse(_str(j['createdAt'])),
      );
}

/// Depolar arası transfer.
class WarehouseTransfer {
  final int id;
  final String number;
  final String title;
  final StockStatus status;
  final String statusNote;
  final int fromWarehouseId;
  final int toWarehouseId;
  final String deliveredBy;
  final String receivedBy;
  final String issueDate;
  final String? shipAt;
  final String createdBy;
  final String approvedBy;
  final String completedBy;
  final List<StockLineRow> lines;
  final List<StockWorkflowEvent> events;

  WarehouseTransfer({
    required this.id,
    required this.number,
    required this.title,
    required this.status,
    required this.statusNote,
    required this.fromWarehouseId,
    required this.toWarehouseId,
    required this.deliveredBy,
    required this.receivedBy,
    required this.issueDate,
    required this.shipAt,
    required this.createdBy,
    required this.approvedBy,
    required this.completedBy,
    required this.lines,
    required this.events,
  });

  factory WarehouseTransfer.fromJson(Map<String, dynamic> j) => WarehouseTransfer(
        id: j['id'] as int,
        number: _str(j['number']),
        title: _str(j['title']),
        status: StockStatus.parse(j['status'] as String?),
        statusNote: _str(j['statusNote']),
        fromWarehouseId: j['fromWarehouseId'] as int,
        toWarehouseId: j['toWarehouseId'] as int,
        deliveredBy: _str(j['deliveredBy']),
        receivedBy: _str(j['receivedBy']),
        issueDate: _str(j['issueDate']),
        shipAt: j['shipAt'] as String?,
        createdBy: _str(j['createdBy']),
        approvedBy: _str(j['approvedBy']),
        completedBy: _str(j['completedBy']),
        lines: ((j['lines'] as List?) ?? const [])
            .map((e) => StockLineRow.fromJson(e as Map<String, dynamic>))
            .toList(),
        events: ((j['events'] as List?) ?? const [])
            .map((e) => StockWorkflowEvent.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}

/// Giden (OUT) veya gelen (IN) irsaliye.
class DeliveryNote {
  final int id;
  final String number;
  final String direction;
  final String title;
  final int warehouseId;
  final int? customerId;
  final String counterparty;
  final String deliveryMethod;
  final String issueDate;
  final StockStatus status;
  final String statusNote;
  final String createdBy;
  final String approvedBy;
  final String completedBy;
  final List<StockLineRow> lines;
  final List<StockWorkflowEvent> events;

  DeliveryNote({
    required this.id,
    required this.number,
    required this.direction,
    required this.title,
    required this.warehouseId,
    required this.customerId,
    required this.counterparty,
    required this.deliveryMethod,
    required this.issueDate,
    required this.status,
    required this.statusNote,
    required this.createdBy,
    required this.approvedBy,
    required this.completedBy,
    required this.lines,
    required this.events,
  });

  bool get isOutgoing => direction == 'OUT';

  factory DeliveryNote.fromJson(Map<String, dynamic> j) => DeliveryNote(
        id: j['id'] as int,
        number: _str(j['number']),
        direction: _str(j['direction']),
        title: _str(j['title']),
        warehouseId: j['warehouseId'] as int,
        customerId: j['customerId'] as int?,
        counterparty: _str(j['counterparty']),
        deliveryMethod: _str(j['deliveryMethod']).isEmpty ? 'CARRIER' : _str(j['deliveryMethod']),
        issueDate: _str(j['issueDate']),
        status: StockStatus.parse(j['status'] as String?),
        statusNote: _str(j['statusNote']),
        createdBy: _str(j['createdBy']),
        approvedBy: _str(j['approvedBy']),
        completedBy: _str(j['completedBy']),
        lines: ((j['lines'] as List?) ?? const [])
            .map((e) => StockLineRow.fromJson(e as Map<String, dynamic>))
            .toList(),
        events: ((j['events'] as List?) ?? const [])
            .map((e) => StockWorkflowEvent.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}
