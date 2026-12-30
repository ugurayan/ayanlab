// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appName => 'Ayanlab Kế toán';

  @override
  String get appTagline => 'Thuế bán hàng dành cho doanh nghiệp nhỏ ở Hoa Kỳ';

  @override
  String get commonLanguage => 'Ngôn ngữ';

  @override
  String get commonUnexpectedError => 'Đã xảy ra lỗi. Vui lòng thử lại.';

  @override
  String get commonSave => 'Lưu';

  @override
  String get commonCancel => 'Hủy bỏ';

  @override
  String get commonRemove => 'Xóa';

  @override
  String get commonAdd => 'Thêm';

  @override
  String get commonSelect => 'Chọn';

  @override
  String get commonYes => 'Có';

  @override
  String get commonNo => 'Không';

  @override
  String get commonNone => '—';

  @override
  String get commonOnFile => 'Trong hồ sơ';

  @override
  String get navDashboard => 'Trang tổng quan';

  @override
  String get navInvoices => 'Hóa đơn';

  @override
  String get navCustomers => 'Khách hàng';

  @override
  String get navProducts => 'Sản phẩm';

  @override
  String get navReports => 'Thuế bán hàng';

  @override
  String get navSettings => 'Cài đặt';

  @override
  String get dashboardTitle => 'Trang tổng quan';

  @override
  String get dashboardOpenReceivable => 'Mở các khoản phải thu';

  @override
  String get dashboardOpenInvoices => 'Hóa đơn chưa thanh toán';

  @override
  String get dashboardTaxCollected => 'Đã thu thuế (tất cả hóa đơn)';

  @override
  String get statusDraft => 'Bản nháp';

  @override
  String get statusSent => 'Đã gửi';

  @override
  String get statusPartiallyPaid => 'Trả một phần';

  @override
  String get statusPaid => 'Đã trả tiền';

  @override
  String get statusVoid => 'Vô hiệu';

  @override
  String get invoicesTitle => 'Hóa đơn';

  @override
  String get invoicesNew => 'Hóa đơn mới';

  @override
  String get invoicesColNumber => 'Không.';

  @override
  String get invoicesColDate => 'Ngày';

  @override
  String get invoicesColState => 'Tiểu bang';

  @override
  String get invoicesColStatus => 'Trạng thái';

  @override
  String get invoicesColTax => 'Thuế';

  @override
  String get invoicesColTotal => 'Tổng cộng';

  @override
  String get invoicesColBalance => 'Cân bằng';

  @override
  String get invoicesEmpty => 'Chưa có hóa đơn.';

  @override
  String get invoicesSend => 'Gửi';

  @override
  String get invoicesRecordPayment => 'Ghi nhận thanh toán';

  @override
  String get invoicesPaymentAmountPrompt => 'Số tiền thanh toán';

  @override
  String get invoiceFormTitle => 'Hóa đơn mới';

  @override
  String get invoiceFormCustomer => 'Khách hàng';

  @override
  String get invoiceFormIssueDate => 'Ngày lập hóa đơn';

  @override
  String get invoiceFormColProduct => 'Sản phẩm';

  @override
  String get invoiceFormColDescription => 'Mô tả';

  @override
  String get invoiceFormColQty => 'Số lượng';

  @override
  String get invoiceFormColUnitPrice => 'Đơn giá';

  @override
  String get invoiceFormColTaxable => 'Chịu thuế';

  @override
  String get invoiceFormAddLine => 'Thêm dòng';

  @override
  String get invoiceFormRemoveLine => 'Xóa';

  @override
  String get invoiceFormSubtotal => 'Tổng phụ';

  @override
  String get invoiceFormStateTax => 'Thuế tiểu bang';

  @override
  String get invoiceFormLocalTax => 'Thuế địa phương';

  @override
  String get invoiceFormTotal => 'Tổng cộng';

  @override
  String get invoiceFormTaxHint => 'Chọn khách hàng để tính thuế.';

  @override
  String get invoiceFormSaveDraft => 'Lưu dưới dạng bản nháp';

  @override
  String get invoiceFormDiscard => 'Bỏ đi';

  @override
  String get customersTitle => 'Khách hàng';

  @override
  String get customersAdd => 'Thêm khách hàng';

  @override
  String get customersFieldName => 'Tên';

  @override
  String get customersFieldEmail => 'Email';

  @override
  String get customersFieldShipState => 'Tình trạng vận chuyển';

  @override
  String get customersFieldShipCity => 'Thành phố vận chuyển';

  @override
  String get customersFieldShipZip => 'Mã ZIP';

  @override
  String get customersFieldExemption => 'Giấy miễn trừ';

  @override
  String get customersColName => 'Tên';

  @override
  String get customersColEmail => 'Email';

  @override
  String get customersColShipState => 'Tình trạng vận chuyển';

  @override
  String get customersColExempt => 'Miễn';

  @override
  String get productsTitle => 'Sản phẩm';

  @override
  String get productsAdd => 'Thêm sản phẩm';

  @override
  String get productsFieldName => 'Tên';

  @override
  String get productsFieldUnitPrice => 'Đơn giá';

  @override
  String get productsFieldTaxable => 'Chịu thuế';

  @override
  String get productsColName => 'Tên';

  @override
  String get productsColUnitPrice => 'Đơn giá';

  @override
  String get productsColTaxable => 'Chịu thuế';

  @override
  String get reportsTitle => 'Báo cáo thuế bán hàng';

  @override
  String get reportsFrom => 'From';

  @override
  String get reportsTo => 'To';

  @override
  String get reportsRun => 'Nhận báo cáo';

  @override
  String get reportsColState => 'Tiểu bang';

  @override
  String get reportsColInvoices => 'Hóa đơn';

  @override
  String get reportsColSales => 'Bán hàng';

  @override
  String get reportsColStateTax => 'Thuế tiểu bang';

  @override
  String get reportsColLocalTax => 'Thuế địa phương';

  @override
  String get reportsColTotalTax => 'Tổng thuế';

  @override
  String get reportsEmpty => 'Không có dữ liệu cho giai đoạn này.';

  @override
  String get settingsTitle => 'Cài đặt doanh nghiệp';

  @override
  String get settingsNote =>
      'Chọn các tiểu bang nơi bạn phải thu thuế bán hàng.';

  @override
  String get settingsFieldName => 'Tên doanh nghiệp';

  @override
  String get settingsFieldState => 'Trang chủ (2 chữ cái)';

  @override
  String get settingsFieldNexus =>
      'Trạng thái thuế bán hàng (được phân tách bằng dấu phẩy)';

  @override
  String settingsSaved(String name, String nexus, String state) {
    return 'Đã lưu: $name · $state · trạng thái thuế bán hàng: $nexus';
  }

  @override
  String get invoiceFormProductOptional => 'Sản phẩm (tùy chọn)';

  @override
  String get invoiceFormSaving => 'Đang lưu…';

  @override
  String mobilePaymentRecorded(String amount, String number) {
    return '$number: $amount đã thu thập';
  }

  @override
  String mobileLoadFailed(String error) {
    return 'Không thể tải: $error';
  }

  @override
  String mobileInvoiceSubtitle(String date, String state, String tax) {
    return '$date · $state · thuế $tax';
  }

  @override
  String get dashboardPanelReceivables => 'Các khoản phải thu';

  @override
  String get dashboardPanelTax => 'Thuế bán hàng';

  @override
  String get dashboardGaugeCollected => 'Đã sưu tầm';

  @override
  String get dashboardGaugeOverdue => 'Overdue';

  @override
  String get dashboardStatUnpaid => 'Số dư chưa thanh toán';

  @override
  String get dashboardStatOverdue => 'Số dư quá hạn';

  @override
  String get dashboardStatInvoices => 'Hóa đơn được phát hành';

  @override
  String get dashboardStatTax => 'Thuế trên hóa đơn đã phát hành';

  @override
  String get dashboardPanelCollections => 'Bộ sưu tập dự kiến';

  @override
  String get dashboardPanelMonthly => 'Đã lập hoá đơn và đã thu tiền';

  @override
  String get dashboardPanelTaxStates => 'Thuế bán hàng theo tiểu bang';

  @override
  String get dashboardKpiOverdue => 'Overdue';

  @override
  String get dashboardKpiCollected => 'Đã sưu tầm';

  @override
  String get dashboardKpiUnpaid => 'Không thanh toán';

  @override
  String get dashboardChartWeekTitle => '12 tuần tới, trước ngày đáo hạn';

  @override
  String get dashboardChartOverdueBucket => 'Overdue';

  @override
  String get dashboardLegendInvoiced => 'Đã lập hoá đơn';

  @override
  String get dashboardLegendCollected => 'Đã sưu tầm';

  @override
  String get dashboardLegendExpected => 'Dự kiến';

  @override
  String get dashboardNoData => 'Chưa có dữ liệu.';

  @override
  String get dashboardStateUnknown => 'Không có trạng thái';

  @override
  String get settingsAccountTitle => 'Tài khoản';

  @override
  String get settingsAccountNote =>
      'Hồ sơ không gian làm việc cho tài khoản này. Đăng nhập chưa được kết nối.';

  @override
  String get settingsBusinessTitle => 'Chi tiết doanh nghiệp';

  @override
  String get notificationsTitle => 'Thông báo';

  @override
  String get notificationsOpen => 'Mở thông báo';

  @override
  String get notificationsEmpty => 'Không có hóa đơn quá hạn.';

  @override
  String notificationsOverdue(String amount, String number) {
    return '$number quá hạn: $amount đến hạn';
  }

  @override
  String get navStockGroup => 'Có hàng';

  @override
  String get navWarehouses => 'Nhà kho';

  @override
  String get navTransfers => 'Chuyển khoản';

  @override
  String get navDeliveriesOut => 'Giao hàng đi';

  @override
  String get navDeliveriesIn => 'Giao hàng đến';

  @override
  String get navPriceLists => 'Bảng giá';

  @override
  String get navMovements => 'Lịch sử chứng khoán';

  @override
  String get navStockReport => 'Báo cáo tồn kho';

  @override
  String get stockProductsTitle => 'Sản phẩm & dịch vụ';

  @override
  String get stockWarehousesTitle => 'Nhà kho';

  @override
  String get stockTransfersTitle => 'Chuyển kho';

  @override
  String get stockDeliveriesOutTitle => 'Phiếu giao hàng đi';

  @override
  String get stockDeliveriesInTitle => 'Phiếu giao hàng đến';

  @override
  String get stockPriceListsTitle => 'Bảng giá';

  @override
  String get stockHistoryTitle => 'Lịch sử chứng khoán';

  @override
  String get stockReportTitle => 'Hàng có sẵn';

  @override
  String get stockHistoryEmpty => 'Chưa có biến động hàng tồn kho.';

  @override
  String get stockFieldSku => 'SKU';

  @override
  String get stockFieldBarcode => 'Mã vạch';

  @override
  String get stockFieldCategory => 'Danh mục';

  @override
  String get stockFieldUnit => 'Đơn vị đo';

  @override
  String get stockFieldPurchasePrice => 'Giá mua';

  @override
  String get stockFieldTrack => 'Theo dõi hàng tồn kho';

  @override
  String get stockFieldOpeningStock => 'Khai trương hàng';

  @override
  String get stockFieldOpeningWarehouse => 'Mở kho hàng';

  @override
  String get stockFieldCritical => 'Mức tồn kho quan trọng';

  @override
  String get stockFieldCriticalAlert => 'Thông báo khi sắp hết hàng';

  @override
  String get stockChooseWarehouse => 'Chọn kho';

  @override
  String get stockChooseCustomer => 'Chọn khách hàng';

  @override
  String get stockChooseProduct => 'Chọn sản phẩm';

  @override
  String get stockAddWarehouse => 'Thêm kho';

  @override
  String get stockFieldWarehouseName => 'Tên kho';

  @override
  String get stockFieldAddress => 'Địa chỉ';

  @override
  String get stockFieldState => 'Tiểu bang';

  @override
  String get stockFieldFromWarehouse => 'Từ kho';

  @override
  String get stockFieldToWarehouse => 'Đến kho';

  @override
  String get stockFieldDeliveredBy => 'Giao hàng bởi';

  @override
  String get stockFieldReceivedBy => 'Nhận được bởi';

  @override
  String get stockFieldIssueDate => 'Ngày';

  @override
  String get stockCreateTransfer => 'Tạo chuyển khoản';

  @override
  String get stockFieldShipFrom => 'Giao hàng từ kho';

  @override
  String get stockFieldReceiveInto => 'Nhận vào kho';

  @override
  String get stockFieldCustomer => 'Khách hàng';

  @override
  String get stockFieldCounterpartyOut => 'Tên khách hàng';

  @override
  String get stockFieldCounterpartyIn => 'Tên nhà cung cấp';

  @override
  String get stockFieldTitle => 'Tiêu đề';

  @override
  String get stockFieldShipAddress => 'Địa chỉ giao hàng';

  @override
  String get stockFieldCity => 'Thành phố';

  @override
  String get stockFieldZip => 'Mã ZIP';

  @override
  String get stockFieldDeliveryMethod => 'Phương thức vận chuyển';

  @override
  String get stockMethodCarrier => 'Nhà vận chuyển';

  @override
  String get stockMethodCourier => 'Chuyển phát nhanh';

  @override
  String get stockFieldDriver => 'Tên tài xế';

  @override
  String get stockFieldVehiclePlate => 'Biển số xe';

  @override
  String get stockCreateDeliveryOut => 'Tạo phiếu giao hàng đi';

  @override
  String get stockCreateDeliveryIn => 'Tạo phiếu giao hàng đến';

  @override
  String get stockFieldListName => 'Tên bảng giá';

  @override
  String get stockFieldScope => 'Giảm giá áp dụng cho';

  @override
  String get stockScopeAll => 'Tất cả sản phẩm';

  @override
  String get stockScopeCategory => 'Một danh mục';

  @override
  String get stockScopeSelected => 'Sản phẩm chọn lọc';

  @override
  String get stockFieldBulkDiscount => 'Giảm giá %';

  @override
  String get stockColSelect => 'Chọn';

  @override
  String get stockColDiscount => 'Giảm giá %';

  @override
  String get stockColNewPrice => 'Giá mới';

  @override
  String get stockCreatePriceList => 'Tạo bảng giá';

  @override
  String get stockColProduct => 'Sản phẩm';

  @override
  String get stockColQuantity => 'Số lượng';

  @override
  String get stockAddLine => 'Thêm dòng';

  @override
  String get stockColNumber => 'Số';

  @override
  String get stockColDate => 'Ngày';

  @override
  String get stockColFrom => 'From';

  @override
  String get stockColTo => 'To';

  @override
  String get stockColMovement => 'Chuyển động';

  @override
  String get stockColWarehouse => 'Kho hàng';

  @override
  String get stockColCounterparty => 'Khách hàng/nhà cung cấp';

  @override
  String get stockColSku => 'SKU';

  @override
  String get stockColProductCode => 'Sản phẩm';

  @override
  String get stockColOnHand => 'Trên tay';

  @override
  String get stockColCostValue => 'Giá trị chi phí';

  @override
  String get stockColSaleValue => 'Giá trị bán';

  @override
  String get stockColProfit => 'Lợi nhuận tiềm năng';

  @override
  String get stockTotalSaleValue => 'Giá trị bán hàng ước tính';

  @override
  String get stockTotalCostValue => 'Giá trị chi phí ước tính';

  @override
  String get stockTotalProfit => 'Lợi nhuận tiềm năng';

  @override
  String get stockUnitEach => 'Mỗi';

  @override
  String get stockUnitBox => 'Hộp';

  @override
  String get stockUnitPair => 'Cặp';

  @override
  String get stockUnitPound => 'Bảng Anh';

  @override
  String get stockUnitKilogram => 'Kilôgam';

  @override
  String get stockUnitLiter => 'Lít';

  @override
  String get stockUnitHour => 'Giờ';

  @override
  String get stockTypeOpening => 'Khai trương hàng';

  @override
  String get stockTypeDeliveryOut => 'Giao hàng đi';

  @override
  String get stockTypeDeliveryIn => 'Giao hàng đến';

  @override
  String get stockTypeTransferOut => 'Chuyển ra';

  @override
  String get stockTypeTransferIn => 'Chuyển vào';

  @override
  String get navCash => 'Tiền mặt & ngân hàng';

  @override
  String get navTemplates => 'Mẫu';

  @override
  String get cashTitle => 'Tiền mặt & ngân hàng';

  @override
  String get cashReportTitle => 'Báo cáo tiền mặt/ngân hàng';

  @override
  String get cashAccountsTitle => 'Tài khoản';

  @override
  String get cashPeriodDay => 'Ngày';

  @override
  String get cashPeriodWeek => 'Tuần';

  @override
  String get cashPeriodMonth => 'Tháng';

  @override
  String get cashPeriodYear => 'Năm';

  @override
  String get cashTotalInflow => 'Tổng tiền mặt vào';

  @override
  String get cashTotalBalance => 'Tổng số dư';

  @override
  String get cashColName => 'Tài khoản';

  @override
  String get cashColType => 'Loại';

  @override
  String get cashColInflow => 'Tiền mặt';

  @override
  String get cashColBalance => 'Cân bằng';

  @override
  String get cashReportEmpty => 'Chưa có tài khoản.';

  @override
  String get cashTypeCash => 'Tiền mặt';

  @override
  String get cashTypeBank => 'Ngân hàng';

  @override
  String get cashFieldName => 'Tên tài khoản';

  @override
  String get cashFieldType => 'Loại';

  @override
  String get cashFieldCurrency => 'Tiền tệ';

  @override
  String get cashFieldOpeningBalance => 'Số dư đầu kỳ';

  @override
  String get cashFieldOpeningDate => 'Ngày khai trương';

  @override
  String get cashAdd => 'Lưu tài khoản';

  @override
  String get cashColCurrency => 'Tiền tệ';

  @override
  String get cashColOpening => 'Số dư đầu kỳ';

  @override
  String get cashColOpeningDate => 'Ngày khai trương';

  @override
  String get cashColActive => 'Đang hoạt động';

  @override
  String get cashDeactivate => 'Vô hiệu hóa';

  @override
  String get cashActivate => 'Kích hoạt';

  @override
  String get cashEmpty => 'Chưa có tài khoản.';

  @override
  String get templatesTitle => 'Mẫu tài liệu';

  @override
  String get templatesTypeInvoice => 'Mẫu hóa đơn';

  @override
  String get templatesTypeQuote => 'Mẫu trích dẫn';

  @override
  String get templatesFieldName => 'Tên mẫu';

  @override
  String get templatesFieldTitle => 'Tiêu đề tài liệu';

  @override
  String get templatesFieldHeader => 'Ghi chú tiêu đề';

  @override
  String get templatesFieldFooter => 'Ghi chú chân trang';

  @override
  String get templatesFieldTaxBreakdown => 'Hiển thị chi tiết về thuế';

  @override
  String get templatesFieldDefault => 'Đặt làm mặc định';

  @override
  String get templatesAdd => 'Lưu mẫu';

  @override
  String get templatesColName => 'Mẫu';

  @override
  String get templatesColTitle => 'Tiêu đề';

  @override
  String get templatesColFooter => 'Ghi chú chân trang';

  @override
  String get templatesColTaxBreakdown => 'Chi tiết thuế';

  @override
  String get templatesColDefault => 'Mặc định';

  @override
  String get templatesDefaultBadge => 'Mặc định';

  @override
  String get templatesMakeDefault => 'Đặt làm mặc định';

  @override
  String get templatesEmpty => 'Chưa có mẫu nào.';

  @override
  String get navQuotes => 'Trích dẫn';

  @override
  String get quotesTitle => 'Trích dẫn';

  @override
  String get quotesNew => 'Báo giá mới';

  @override
  String get quotesFormTitle => 'Báo giá mới';

  @override
  String get quotesEmpty => 'Chưa có báo giá nào.';

  @override
  String get quotesColNumber => 'Trích dẫn';

  @override
  String get quotesColCustomer => 'Khách hàng';

  @override
  String get quotesColDate => 'Ngày';

  @override
  String get quotesColStatus => 'Trạng thái';

  @override
  String get quotesColTotal => 'Tổng cộng';

  @override
  String get quotesColProduct => 'Sản phẩm';

  @override
  String get quotesColDescription => 'Mô tả';

  @override
  String get quotesColQty => 'Số lượng';

  @override
  String get quotesColUnitPrice => 'Đơn giá';

  @override
  String get quotesColTaxable => 'Chịu thuế';

  @override
  String get quotesStatusDraft => 'Bản nháp';

  @override
  String get quotesStatusSent => 'Đã gửi';

  @override
  String get quotesStatusAccepted => 'Được chấp nhận';

  @override
  String get quotesStatusRejected => 'Bị từ chối';

  @override
  String get quotesStatusConverted => 'Chuyển thành hóa đơn';

  @override
  String get quotesSend => 'Gửi';

  @override
  String get quotesAccept => 'Chấp nhận';

  @override
  String get quotesReject => 'Từ chối';

  @override
  String get quotesConvert => 'Chuyển sang hóa đơn';

  @override
  String get quotesConvertedNote => 'Đã lập hoá đơn';

  @override
  String get quotesFieldCustomer => 'Khách hàng';

  @override
  String get quotesFieldTitle => 'Tiêu đề trích dẫn';

  @override
  String get quotesFieldIssueDate => 'Ngày phát hành';

  @override
  String get quotesFieldValidUntil => 'Áp dụng đến hết';

  @override
  String get quotesFieldConditions => 'Điều kiện';

  @override
  String get quotesAddLine => 'Thêm dòng';

  @override
  String get quotesTotalEstimate => 'Tổng số ước tính';

  @override
  String get quotesSave => 'Lưu báo giá';

  @override
  String get quotesConvertedMsg => 'Chuyển thành hóa đơn';

  @override
  String get navSalesReport => 'Báo cáo bán hàng';

  @override
  String get navCollectionsReport => 'Báo cáo bộ sưu tập';

  @override
  String get navIncomeReport => 'Thu nhập và chi phí';

  @override
  String get salesReportTitle => 'Báo cáo bán hàng';

  @override
  String get salesReportWithTax => 'Đã bao gồm thuế';

  @override
  String get salesReportWithoutTax => 'Không bao gồm thuế';

  @override
  String get salesReportColAmount => 'Amount';

  @override
  String get salesReportEmpty => 'Không có hóa đơn trong thời gian này.';

  @override
  String get salesReportTotal => 'Tổng cộng';

  @override
  String get collectionsTitle => 'Báo cáo bộ sưu tập';

  @override
  String get collectionsUnplanned => 'Không có kế hoạch';

  @override
  String get collectionsOverdue => 'Overdue';

  @override
  String get collectionsCollected => 'Thu trong kỳ';

  @override
  String get collectionsAvgOverdue => 'Trung bình quá hạn';

  @override
  String get collectionsDays => 'ngày';

  @override
  String get collectionsColBucket => 'Xô';

  @override
  String get collectionsColCount => 'Hóa đơn';

  @override
  String get collectionsColAmount => 'Số dư mở';

  @override
  String get collectionsBucketUnplanned =>
      'Không có kế hoạch (không có ngày đáo hạn)';

  @override
  String get collectionsBucketCurrent => 'Hiện tại';

  @override
  String get collectionsBucketDays130 => 'Quá hạn 1–30 ngày';

  @override
  String get collectionsBucketDays3160 => 'Quá hạn 31–60 ngày';

  @override
  String get collectionsBucketDays6190 => '61–90 ngày quá hạn';

  @override
  String get collectionsBucketDays91120 => '91–120 ngày quá hạn';

  @override
  String get collectionsBucketDays120Plus => '120+ ngày quá hạn';

  @override
  String get incomeReportTitle => 'Báo cáo thu nhập và chi phí';

  @override
  String get incomeReportIncome => 'Thu nhập (được lập hoá đơn)';

  @override
  String get incomeReportCollected => 'Đã sưu tầm';

  @override
  String get incomeReportExpenses => 'Chi phí';

  @override
  String get incomeReportNoExpenseModule =>
      'Tính năng theo dõi chi phí chưa có nên chưa tính chi phí.';

  @override
  String get navReportsHub => 'Báo cáo';

  @override
  String get navGroupSales => 'Bán hàng';

  @override
  String get navGroupFinance => 'Tài chính';

  @override
  String get navGroupStock => 'Có hàng';

  @override
  String get loginTitle => 'Đăng nhập';

  @override
  String get loginSubtitle => 'Sử dụng tài khoản nền tảng Ayanlab của bạn.';

  @override
  String get loginEmail => 'Email';

  @override
  String get loginPassword => 'Mật khẩu';

  @override
  String get loginSubmit => 'Đăng nhập';

  @override
  String get loginSigningIn => 'Đang đăng nhập…';

  @override
  String get loginFailed => 'Email hoặc mật khẩu không hợp lệ.';

  @override
  String get loginLoadingPermissions => 'Đang tải quyền truy cập của bạn…';

  @override
  String get navLogout => 'Đăng xuất';

  @override
  String get authCreateAccount => 'Tạo tài khoản';

  @override
  String get authHaveAccount => 'Bạn đã có tài khoản? Đăng nhập';

  @override
  String get authForgotPassword => 'Quên mật khẩu?';

  @override
  String get authForgotUsername => 'Quên tên người dùng?';

  @override
  String get authSignupTitle => 'Tạo tài khoản của bạn';

  @override
  String get authSignupSub =>
      'Quản trị viên của bạn chỉ định quyền truy cập của bạn sau khi bạn tham gia.';

  @override
  String get authFirstName => 'Tên';

  @override
  String get authLastName => 'Họ';

  @override
  String get authPhone => 'Điện thoại di động (Mỹ)';

  @override
  String get authConfirmPassword => 'Xác nhận mật khẩu';

  @override
  String get authPasswordShort => 'Sử dụng ít nhất 8 ký tự.';

  @override
  String get authPasswordMismatch => 'Mật khẩu không khớp.';

  @override
  String get authSignupDone =>
      'Tài khoản đã được tạo. Kiểm tra email của bạn để xác nhận nó, sau đó đăng nhập.';

  @override
  String get authForgotTitle => 'Đặt lại mật khẩu của bạn';

  @override
  String get authForgotSub =>
      'Nhập email hoặc điện thoại di động của bạn. Nếu tài khoản tồn tại, chúng tôi sẽ gửi liên kết đặt lại.';

  @override
  String get authSendLink => 'Gửi liên kết đặt lại';

  @override
  String get authSentGeneric =>
      'Nếu tài khoản tồn tại, chúng tôi đã gửi hướng dẫn tới tài khoản đó. Mở liên kết trong email của bạn hoặc dán mã bên dưới.';

  @override
  String get authEmailOrPhone => 'Email hoặc điện thoại di động';

  @override
  String get authBackToLogin => 'Quay lại để đăng nhập';

  @override
  String get authResetTitle => 'Chọn mật khẩu mới';

  @override
  String get authResetSub => 'Dán mã từ email của bạn và chọn mật khẩu mới.';

  @override
  String get authResetToken => 'Đặt lại mã';

  @override
  String get authNewPassword => 'Mật khẩu mới';

  @override
  String get authResetSubmit => 'Đặt mật khẩu mới';

  @override
  String get authResetDone =>
      'Mật khẩu đã được cập nhật. Đăng nhập bằng mật khẩu mới của bạn.';

  @override
  String get authUsernameTitle => 'Quên tên người dùng của bạn?';

  @override
  String get authUsernameSub =>
      'Nhập email hoặc số điện thoại di động của bạn. Chúng tôi gửi email đăng nhập của bạn đến địa chỉ trong hồ sơ.';

  @override
  String get authUsernameSubmit => 'Gửi tên người dùng';

  @override
  String get authUsernameSent =>
      'Nếu tài khoản tồn tại, chúng tôi đã gửi tên người dùng cho tài khoản đó.';

  @override
  String get authPendingAccess =>
      'Tài khoản của bạn chưa có quyền truy cập. Hãy yêu cầu quản trị viên tổ chức của bạn chỉ định một vai trò.';

  @override
  String get customersColCompany => 'Công ty';

  @override
  String get customersColTaxId => 'EIN / SSN';

  @override
  String get customersColCurrency => 'Tiền tệ';

  @override
  String get quotesConvertUsdOnly =>
      'Hiện tại chỉ có thể chuyển đổi báo giá USD';

  @override
  String get quoteFormNamePlaceholder => 'e.g. Báo giá giấy phép hàng năm';

  @override
  String get quoteFormCustomer => 'Khách hàng';

  @override
  String get quoteFormCustomerPlaceholder =>
      'Nhập ít nhất 3 chữ cái để tìm kiếm khách hàng';

  @override
  String get quoteFormCustomerHint =>
      'Tìm kiếm theo tên, công ty, email hoặc mã số thuế.';

  @override
  String get quoteFormTypeMore => 'Nhập ít nhất 3 chữ cái để tìm kiếm.';

  @override
  String get quoteFormNoMatch =>
      'Không tìm thấy khách hàng phù hợp. Thêm một cái mới từ bảng điều khiển.';

  @override
  String get quoteFormAddNewCustomer => 'Thêm khách hàng mới';

  @override
  String get quoteFormChangeCustomer => 'Thay đổi';

  @override
  String get quoteFormTerms => 'Điều khoản';

  @override
  String get quoteFormTermSameDay => 'Cùng ngày';

  @override
  String quoteFormTermDays(String days) {
    return 'Net $days';
  }

  @override
  String get quoteFormCurrency => 'Tiền tệ';

  @override
  String get quoteFormChangeCurrency => 'Đổi tiền tệ';

  @override
  String quoteFormExchangeRate(String code) {
    return 'Tỷ giá hối đoái (USD trên 1 $code)';
  }

  @override
  String get quoteFormNeedRate => 'Nhập tỷ giá hối đoái cho loại tiền tệ này.';

  @override
  String get quoteFormConditionsPlaceholder =>
      'Thời hạn hiệu lực, điều khoản thanh toán và các lưu ý khác dành cho khách hàng.';

  @override
  String get quoteFormColAmount => 'Amount';

  @override
  String get quoteFormSubtotal => 'Tổng phụ';

  @override
  String get quoteFormTaxNote => 'Thuế bán hàng (tính trên tiền tiết kiệm)';

  @override
  String get quoteFormUsdEquivalent => 'USD tương đương';

  @override
  String get customerDrawerTitle => 'Thêm thông tin khách hàng';

  @override
  String get customerDrawerType => 'Loại';

  @override
  String get customerDrawerTypeBusiness => 'Kinh doanh';

  @override
  String get customerDrawerTypeIndividual => 'Cá nhân';

  @override
  String get customerDrawerTypeBusinessNote =>
      'Bao gồm LLC, tập đoàn, công ty hợp danh và tất cả các công ty khác.';

  @override
  String get customerDrawerTypeIndividualNote =>
      'Một người hành động dưới danh nghĩa của chính mình.';

  @override
  String get customerDrawerTaxIdEin => 'EIN';

  @override
  String get customerDrawerTaxIdSsn => 'SSN';

  @override
  String get customerDrawerTaxIdInvalid => 'Nhập 9 chữ số.';

  @override
  String get customerDrawerCompanyName => 'Tên công ty';

  @override
  String get customerDrawerShortName => 'Tên hiển thị';

  @override
  String get customerDrawerFullName => 'Họ tên đầy đủ';

  @override
  String get customerDrawerPhone => 'Điện thoại';

  @override
  String get customerDrawerEmail => 'Email';

  @override
  String get customerDrawerAddress => 'Địa chỉ';

  @override
  String get customerDrawerForeignAddress => 'Địa chỉ ở bên ngoài Hoa Kỳ';

  @override
  String get customerDrawerZip => 'Mã ZIP';

  @override
  String get customerDrawerCity => 'Thành phố';

  @override
  String get customerDrawerStateCounty => 'Tiểu bang, quận';

  @override
  String get customerDrawerState => 'Tiểu bang';

  @override
  String get customerDrawerCounty => 'Quận';

  @override
  String get customerDrawerExemption => 'Giấy chứng nhận miễn thuế bán hàng';

  @override
  String get customerDrawerCurrency => 'Tiền tệ';

  @override
  String get customerDrawerRateType => 'Tỷ giá hối đoái';

  @override
  String get customerDrawerRateBuy => 'Mua';

  @override
  String get customerDrawerRateSell => 'Bán';

  @override
  String get customerDrawerOk => 'Được';

  @override
  String get commonLoading => 'Đang tải…';

  @override
  String get navTransferApprovals => 'Chuyển phê duyệt';

  @override
  String get whTitle => 'Nhà kho';

  @override
  String get whAdd => 'Thêm kho';

  @override
  String get whSearch => 'Tìm kiếm theo tên hoặc địa chỉ';

  @override
  String get whColName => 'Kho hàng';

  @override
  String get whColAddress => 'Địa chỉ';

  @override
  String get whColProducts => 'Sản phẩm';

  @override
  String get whColUnits => 'Đơn vị còn hàng';

  @override
  String get whColValue => 'Giá trị bán hàng (chưa bao gồm thuế)';

  @override
  String get whEmpty => 'Chưa có kho.';

  @override
  String get whNoMatch => 'Không có kho nào phù hợp với tìm kiếm của bạn.';

  @override
  String get whDefaultBadge => 'Mặc định';

  @override
  String get whInactiveBadge => 'Không hoạt động';

  @override
  String get whNewTitle => 'Kho mới';

  @override
  String get whEditTitle => 'Chỉnh sửa kho';

  @override
  String get whEdit => 'Chỉnh sửa';

  @override
  String get whBack => 'Quay lại';

  @override
  String get whCancel => 'Hủy bỏ';

  @override
  String get whSave => 'Lưu';

  @override
  String get whSectionInfo => 'Kho hàng';

  @override
  String get whFieldName => 'Tên chính thức';

  @override
  String get whFieldDisplayName => 'Tên hiển thị';

  @override
  String get whFieldDisplayHint =>
      'Hiển thị trong danh sách. Để trống để sử dụng tên chính thức.';

  @override
  String get whSectionAddress => 'Địa chỉ';

  @override
  String get whSearchLabel => 'Địa chỉ tìm kiếm (Google)';

  @override
  String get whSearchPlaceholder => 'Bắt đầu nhập địa chỉ đường phố…';

  @override
  String get whSearchHint =>
      'Nhập ít nhất 3 ký tự. Chọn một kết quả để điền vào các trường địa chỉ.';

  @override
  String get whFieldAddress1 => 'Dòng địa chỉ 1';

  @override
  String get whFieldAddress2 => 'Dòng địa chỉ 2';

  @override
  String get whFieldAddress2Hint => 'Phòng, tầng, dãy phòng, v.v.';

  @override
  String get whFieldCity => 'Thành phố';

  @override
  String get whFieldState => 'Tiểu bang';

  @override
  String get whFieldZip => 'Mã ZIP';

  @override
  String get whSectionMore => 'Chi tiết kho hàng';

  @override
  String get whFieldDescription => 'Mô tả';

  @override
  String get whFieldDefault => 'Kho mặc định (dùng khi giao dịch không có kho)';

  @override
  String get whFieldActive => 'Đang hoạt động';

  @override
  String get whAddressHeading => 'Địa chỉ';

  @override
  String get whNoAddress => 'Không có địa chỉ trong hồ sơ.';

  @override
  String get whTabProducts => 'Sản phẩm';

  @override
  String get whTabHistory => 'Lịch sử chứng khoán';

  @override
  String get whColProduct => 'Tên sản phẩm';

  @override
  String get whColOnHand => 'Số lượng còn hàng';

  @override
  String get whColCost => 'Mua hàng (chưa bao gồm thuế)';

  @override
  String get whColSale => 'Giảm giá (chưa bao gồm thuế)';

  @override
  String get whProductsEmpty => 'Không có sản phẩm nào trong kho này.';

  @override
  String get whColDate => 'Ngày';

  @override
  String get whColMovement => 'Chuyển động';

  @override
  String get whColQuantity => 'Số lượng';

  @override
  String get whColReference => 'Reference';

  @override
  String get whHistoryEmpty => 'Chưa có biến động hàng tồn kho.';

  @override
  String get trNew => 'Chuyển khoản mới';

  @override
  String get trNewTitle => 'Chuyển kho mới';

  @override
  String get trEditTitle => 'Chỉnh sửa chuyển kho';

  @override
  String get trBack => 'Quay lại';

  @override
  String get trEdit => 'Chỉnh sửa';

  @override
  String get trPrint => 'In';

  @override
  String get trSaveNew => 'Lưu chuyển khoản';

  @override
  String get trSaveEdit => 'Lưu thay đổi';

  @override
  String get trApprovalsTitle => 'Chuyển phê duyệt';

  @override
  String get trFilterLabel => 'Lọc chuyển theo trạng thái';

  @override
  String get trFilterAll => 'Tất cả';

  @override
  String get trEmpty => 'Không có chuyển khoản nào phù hợp với bộ lọc này.';

  @override
  String get trColTitle => 'Tiêu đề';

  @override
  String get trColStatus => 'Trạng thái';

  @override
  String get trFieldTitle => 'Chuyển tên';

  @override
  String get trFieldIssueDate => 'Được tạo vào';

  @override
  String get trFieldShipAt => 'Giao hàng tại';

  @override
  String get trStatusInProgress => 'Đang tiến hành';

  @override
  String get trStatusChangesRequested => 'Yêu cầu thay đổi';

  @override
  String get trStatusApproved => 'Đã được phê duyệt';

  @override
  String get trStatusCompleted => 'Completed';

  @override
  String get trStatusRejected => 'Bị từ chối';

  @override
  String get trApprove => 'Phê duyệt';

  @override
  String get trRequestChanges => 'Yêu cầu thay đổi';

  @override
  String get trReject => 'Từ chối';

  @override
  String get trComplete => 'Đánh dấu là đã vận chuyển (đã hoàn thành)';

  @override
  String get trCompleteHint =>
      'Đã được phê duyệt. Khi hàng đã rời kho nguồn, đánh dấu việc chuyển hoàn tất để cập nhật hàng.';

  @override
  String get trNoteLabel => 'Lưu ý (bắt buộc khi thay đổi hoặc từ chối)';

  @override
  String get trNoteRequiredChanges => 'Mô tả những gì cần sửa.';

  @override
  String get trNoteRequiredReject => 'Nêu lý do từ chối chuyển khoản.';

  @override
  String get trLastNote => 'Lưu ý cuối cùng';

  @override
  String get trResubmitHint =>
      'Chỉnh sửa và lưu chuyển khoản để gửi lại phê duyệt.';

  @override
  String get trEventsHeading => 'Lịch sử';

  @override
  String get trEventCreated => 'Đã tạo';

  @override
  String get trEventUpdated => 'Đã chỉnh sửa';

  @override
  String get trEventResubmitted => 'Gửi lại để phê duyệt';

  @override
  String get trEventApproved => 'Đã được phê duyệt';

  @override
  String get trEventChangesRequested => 'Yêu cầu thay đổi';

  @override
  String get trEventRejected => 'Bị từ chối';

  @override
  String get trEventCompleted => 'Đã hoàn thành (hàng đã chuyển)';

  @override
  String get trSlipTitle => 'Phiếu chuyển kho';

  @override
  String get trApprovedBy => 'Đã phê duyệt vào';

  @override
  String get navDeliveryApprovals => 'Phê duyệt giao hàng';

  @override
  String get whFieldCode => 'Mã kho';

  @override
  String get whFieldCodeHint =>
      'Mã ngắn gọn duy nhất, ví dụ WH-001. Để trống để tạo một cái.';

  @override
  String get whFieldType => 'Loại nhà kho';

  @override
  String get whFieldContactName => 'Người liên hệ';

  @override
  String get whFieldContactPhone => 'Điện thoại liên hệ';

  @override
  String get whFieldNegative => 'Cho phép tồn kho âm (lô hàng không bị chặn)';

  @override
  String get whNegativeAllowed => 'Cho phép tồn kho âm';

  @override
  String get whTypeOwn => 'Có kho riêng';

  @override
  String get whTypeWarehouseOnly => 'Chỉ có kho';

  @override
  String get whTypeThirdParty => 'Bên thứ ba (3PL)';

  @override
  String get whTypeTransit => 'Chuyển tải/gửi hàng';

  @override
  String get dlApprovalsTitle => 'Phê duyệt phiếu giao hàng';

  @override
  String get dlNewOut => 'Phiếu giao hàng mới gửi đi';

  @override
  String get dlNewIn => 'Phiếu giao hàng mới đến';

  @override
  String get dlColDirection => 'Direction';

  @override
  String get dlDirOut => 'Đi';

  @override
  String get dlDirIn => 'Đang đến';

  @override
  String get dlFormOut => 'Phiếu giao hàng đi';

  @override
  String get dlFormIn => 'Phiếu giao hàng đến';

  @override
  String get dlSaveNew => 'Lưu phiếu giao hàng';

  @override
  String get dlSaveEdit => 'Lưu thay đổi';

  @override
  String get dlCompletedHint =>
      'Đã hoàn thành. Biến động chứng khoán đã được ghi lại.';

  @override
  String get dlCompleteHintOut =>
      'Đã được phê duyệt. Khi hàng đã ra khỏi kho, đánh dấu ghi chú hoàn thành để giảm tồn kho.';

  @override
  String get dlCompleteHintIn =>
      'Đã được phê duyệt. Khi hàng đã về, đánh dấu vào ghi chú là đã hoàn thành để bổ sung hàng.';

  @override
  String get dlCompleteOut => 'Đánh dấu là đã vận chuyển (đã hoàn thành)';

  @override
  String get dlCompleteIn => 'Đánh dấu là đã nhận (đã hoàn thành)';

  @override
  String get dlSlipTitle => 'Phiếu giao hàng';

  @override
  String get dlSignSender => 'Gửi bởi';

  @override
  String get dlSignReceiver => 'Nhận được bởi';

  @override
  String get navGroupExpenses => 'Chi phí';

  @override
  String get navGroupCash => 'Tiền mặt';

  @override
  String get navStockCount => 'Số lượng hàng tồn kho';

  @override
  String get navExpenses => 'Chi phí';

  @override
  String get navSuppliers => 'Nhà cung cấp';

  @override
  String get navEmployees => 'Nhân viên';

  @override
  String get navExpenseReport => 'Báo cáo chi phí';

  @override
  String get navPaymentReport => 'Báo cáo thanh toán';

  @override
  String get navChecks => 'Séc';

  @override
  String get navCashBankReport => 'Báo cáo tiền mặt & ngân hàng';

  @override
  String get navCashFlow => 'Báo cáo dòng tiền';

  @override
  String get commonEdit => 'Chỉnh sửa';

  @override
  String get supTitle => 'Nhà cung cấp';

  @override
  String get supSearch => 'Tìm kiếm tên, công ty hoặc EIN';

  @override
  String get supEdit => 'Chỉnh sửa nhà cung cấp';

  @override
  String get supNew => 'Nhà cung cấp mới';

  @override
  String get supName => 'Tên';

  @override
  String get supCompanyName => 'Tên công ty';

  @override
  String get supType => 'Loại';

  @override
  String get supTypeBusiness => 'Kinh doanh';

  @override
  String get supTypeIndividual => 'Cá nhân';

  @override
  String get supEin => 'EIN';

  @override
  String get supSsn => 'SSN';

  @override
  String get supEmail => 'Email';

  @override
  String get supPhone => 'Điện thoại';

  @override
  String get supFax => 'Fax';

  @override
  String get supAddress => 'Địa chỉ';

  @override
  String get supCity => 'Thành phố';

  @override
  String get supState => 'Tiểu bang';

  @override
  String get supZip => 'ZIP';

  @override
  String get supRouting => 'Số định tuyến';

  @override
  String get supAccount => 'Số tài khoản';

  @override
  String get supCurrency => 'Tiền tệ';

  @override
  String get supPriceList => 'Bảng giá';

  @override
  String get supPriceListBuy => 'Mua hàng (MUA)';

  @override
  String get supPriceListSell => 'Bán (SELL)';

  @override
  String get supOpeningBalance => 'Số dư đầu kỳ';

  @override
  String get supContacts => 'Liên hệ';

  @override
  String get supContactName => 'Tên liên hệ';

  @override
  String get supAddContact => 'Thêm liên hệ';

  @override
  String get supEmpty => 'Chưa có nhà cung cấp.';

  @override
  String get empTitle => 'Nhân viên';

  @override
  String get empEdit => 'Chỉnh sửa nhân viên';

  @override
  String get empNew => 'Nhân viên mới';

  @override
  String get empFullName => 'Họ tên đầy đủ';

  @override
  String get empEmail => 'Email';

  @override
  String get empSsn => 'SSN';

  @override
  String get empSsnHint => 'Chỉ có 4 chữ số cuối được lưu trữ.';

  @override
  String get empRouting => 'Số định tuyến';

  @override
  String get empAccount => 'Số tài khoản';

  @override
  String get empCategory => 'Danh mục';

  @override
  String get empActive => 'Đang hoạt động';

  @override
  String get empInactive => 'không hoạt động';

  @override
  String get empEmpty => 'Chưa có nhân viên.';

  @override
  String get expTitle => 'Chi phí';

  @override
  String get expNew => 'Chi phí mới';

  @override
  String get expEdit => 'Chỉnh sửa chi phí';

  @override
  String get expFilter => 'Lọc theo trạng thái thanh toán';

  @override
  String get expFilterAll => 'Tất cả';

  @override
  String get expTitleField => 'Tiêu đề';

  @override
  String get expSupplier => 'Nhà cung cấp';

  @override
  String get expEmployee => 'Nhân viên (được trả từ tiền túi)';

  @override
  String get expCategory => 'Danh mục';

  @override
  String get expTags => 'Thẻ';

  @override
  String get expDate => 'Ngày chi phí';

  @override
  String get expDueDate => 'Ngày đến hạn';

  @override
  String get expTotalWithTax => 'Tổng cộng (đã bao gồm thuế)';

  @override
  String get expTaxRate => 'Thuế suất thuế doanh thu %';

  @override
  String expPreview(String subtotal, String tax) {
    return 'Tổng phụ $subtotal · Thuế $tax';
  }

  @override
  String get expPaymentStatus => 'Trạng thái thanh toán';

  @override
  String get expPayAccount => 'Thanh toán từ tài khoản';

  @override
  String get expPayMethod => 'Phương pháp';

  @override
  String get expPayDate => 'Ngày thanh toán';

  @override
  String get expPayAmount => 'Amount';

  @override
  String get expRecordPayment => 'Ghi nhận thanh toán';

  @override
  String get expNumber => 'Không.';

  @override
  String get expPayee => 'Nhà cung cấp / nhân viên';

  @override
  String get expStatus => 'Trạng thái';

  @override
  String get expTotal => 'Tổng cộng';

  @override
  String get expOpen => 'Số tiền mở';

  @override
  String get expSubtotal => 'Tổng phụ';

  @override
  String get expTax => 'Thuế bán hàng';

  @override
  String get expPayments => 'Thanh toán';

  @override
  String get expNoPayments => 'Chưa có khoản thanh toán nào.';

  @override
  String get expEmpty => 'Không có chi phí trong quan điểm này.';

  @override
  String get expStatusUnpaid => 'Để thanh toán';

  @override
  String get expStatusPaid => 'Đã trả tiền';

  @override
  String get expStatusEmployeePaid => 'Được nhân viên trả lương';

  @override
  String get chkTitle => 'Séc';

  @override
  String get chkDirection => 'Direction';

  @override
  String get chkDirReceived => 'Đã nhận';

  @override
  String get chkDirIssued => 'Đã phát hành';

  @override
  String get chkNumber => 'Kiểm tra không.';

  @override
  String get chkBank => 'Ngân hàng';

  @override
  String get chkFrom => 'Nhận được từ';

  @override
  String get chkTo => 'Cấp cho';

  @override
  String get chkAmount => 'Amount';

  @override
  String get chkDueDate => 'Ngày đến hạn';

  @override
  String get chkAccount => 'Tài khoản';

  @override
  String get chkAdd => 'Thêm séc';

  @override
  String get chkStatus => 'Trạng thái';

  @override
  String get chkActions => 'hành động';

  @override
  String get chkClear => 'Xóa';

  @override
  String get chkBounce => 'Bị trả lại';

  @override
  String get chkChooseAccount =>
      'Chọn tài khoản tiền mặt mà séc sẽ được chuyển vào.';

  @override
  String get chkEmpty => 'Không kiểm tra trong chế độ xem này.';

  @override
  String get chkStatusPending => 'Pending';

  @override
  String get chkStatusCleared => 'Đã xóa';

  @override
  String get chkStatusBounced => 'Bị trả lại';

  @override
  String get cashMovementsTitle => 'Chuyển tiền mặt thủ công';

  @override
  String get cashAccount => 'Tài khoản';

  @override
  String get cashDirection => 'Direction';

  @override
  String get cashDirIn => 'Trong';

  @override
  String get cashDirOut => 'Ra ngoài';

  @override
  String get cashAmount => 'Amount';

  @override
  String get cashDate => 'Ngày';

  @override
  String get cashDescription => 'Mô tả';

  @override
  String get cashAddMovement => 'Thêm chuyển động';

  @override
  String get cashNoMovements => 'Không có chuyển động nào cho tài khoản này.';

  @override
  String get rptExpenseTitle => 'Báo cáo chi phí';

  @override
  String get rptPaymentTitle => 'Báo cáo thanh toán';

  @override
  String get rptCashBankTitle => 'Báo cáo tiền mặt & ngân hàng';

  @override
  String get rptCashFlowTitle => 'Dự báo dòng tiền';

  @override
  String get rptCashFlowMode => 'Thời gian dự báo';

  @override
  String get rptCategory => 'Danh mục';

  @override
  String get rptCount => 'Đếm';

  @override
  String get rptPaid => 'Đã trả tiền';

  @override
  String get rptOpen => 'Open';

  @override
  String get rptTotal => 'Tổng cộng';

  @override
  String get rptTotalPaid => 'Tổng số tiền đã thanh toán';

  @override
  String get rptMethod => 'Phương pháp';

  @override
  String get rptInflow => 'Dòng vào';

  @override
  String get rptOutflow => 'Dòng chảy ra';

  @override
  String get rptNet => 'Mạng';

  @override
  String get rptEmpty => 'Không có dữ liệu cho giai đoạn này.';

  @override
  String get rptTodayBalance => 'Số dư hôm nay';

  @override
  String get rptOverdueReceipts => 'Các khoản thu quá hạn';

  @override
  String get rptOverduePayments => 'Thanh toán quá hạn';

  @override
  String get rptTwelveWeeks => '12 tuần';

  @override
  String get rptTwelveMonths => '12 tháng';

  @override
  String get rptPeriod => 'Thời gian';

  @override
  String get rptReceipts => 'Biên lai';

  @override
  String get rptPayments => 'Thanh toán';

  @override
  String get rptClosing => 'Số dư cuối kỳ';

  @override
  String get scTitle => 'Số lượng hàng tồn kho';

  @override
  String get scWarehouse => 'Kho hàng';

  @override
  String get scNote => 'Đếm nốt (tùy chọn)';

  @override
  String get scSave => 'Lưu số lượng';

  @override
  String get scSystem => 'Số lượng hệ thống';

  @override
  String get scCounted => 'Số lượng đã đếm';

  @override
  String get scDifference => 'Sự khác biệt';

  @override
  String get scEmpty => 'Không có sản phẩm nào được theo dõi.';

  @override
  String scSaved(String lines, String net) {
    return 'Số lượng đã lưu: $lines (các) dòng đã điều chỉnh, thay đổi ròng $net.';
  }

  @override
  String get pdOpen => 'Chi tiết';

  @override
  String get pdTabStock => 'Lịch sử chứng khoán';

  @override
  String get pdTabPrices => 'Lịch sử giá';

  @override
  String get pdTabSales => 'Bán hàng';

  @override
  String get pdTabPurchases => 'Mua hàng';

  @override
  String get pdWhen => 'Ngày';

  @override
  String get pdWarehouse => 'Kho hàng';

  @override
  String get pdType => 'Loại';

  @override
  String get pdQuantity => 'Số lượng';

  @override
  String get pdReference => 'Reference';

  @override
  String get pdBy => 'Bởi';

  @override
  String get pdInvoice => 'Hóa đơn';

  @override
  String get pdUnitPrice => 'Đơn giá';

  @override
  String get pdAmount => 'Amount';

  @override
  String get pdDeliveryNote => 'Phiếu giao hàng';

  @override
  String get pdCounterparty => 'Bữa tiệc đối tác';

  @override
  String get pdEmpty => 'Chưa có lịch sử.';

  @override
  String get quoteFormUsdPerUnit => 'USD trên 1 đơn vị';

  @override
  String get authEmailInvalid =>
      'Nhập địa chỉ email hợp lệ, ví dụ name@example.com.';

  @override
  String get authNameShort => 'Dùng ít nhất 2 ký tự.';

  @override
  String get authPhoneInvalid => 'Nhập số di động Mỹ hợp lệ gồm 10 chữ số.';

  @override
  String get authPasswordRules =>
      'Mật khẩu phải có ít nhất 8 ký tự, gồm chữ hoa, chữ thường và chữ số.';

  @override
  String get authRuleLength => 'Ít nhất 8 ký tự';

  @override
  String get authRuleUpper => 'Một chữ hoa';

  @override
  String get authRuleLower => 'Một chữ thường';

  @override
  String get authRuleDigit => 'Một chữ số';

  @override
  String get authVerifyTitle => 'Xác minh thông tin liên hệ';

  @override
  String get authVerifySub =>
      'Chúng tôi sẽ gửi mã 6 chữ số tới email và số di động của bạn. Nhập từng mã để tiếp tục.';

  @override
  String get authVerifyEmailLabel => 'Email';

  @override
  String get authVerifySmsLabel => 'Di động';

  @override
  String get authVerifySendEmail => 'Gửi mã qua email';

  @override
  String get authVerifySendSms => 'Gửi mã qua SMS';

  @override
  String get authVerifyResend => 'Gửi mã mới';

  @override
  String get authVerifyCode => 'Mã 6 chữ số';

  @override
  String get authVerifyConfirm => 'Xác minh';

  @override
  String get authVerifySent => 'Đã gửi mã. Mã hết hạn sau 10 phút.';

  @override
  String get authVerifyNotDelivered =>
      'Hiện chưa gửi được mã. Vui lòng thử lại sau vài phút.';

  @override
  String get authVerifyWrongCode =>
      'Mã không đúng hoặc đã hết hạn. Hãy yêu cầu mã mới.';

  @override
  String get authVerifyDone => 'Đã xác minh';

  @override
  String get authVerifyContinue => 'Tiếp tục';

  @override
  String get authVerifyNeedBoth => 'Xác minh cả email và di động để tiếp tục.';

  @override
  String get authEmailTaken => 'Email này đã có tài khoản. Hãy đăng nhập.';

  @override
  String get authMobileTaken => 'Số này đã có tài khoản. Hãy đăng nhập.';

  @override
  String get authCheckFailed =>
      'Hiện chưa kiểm tra được. Rời khỏi ô này rồi thử lại.';

  @override
  String get authRuleMatch => 'Mật khẩu khớp nhau';

  @override
  String get gsAgreeAccuracyText =>
      'Tôi xác nhận thông tin công ty đã nhập là chính xác và tôi được ủy quyền thay mặt tổ chức này.';

  @override
  String get gsAgreeCommLink => 'Đồng ý nhận thông tin điện tử';

  @override
  String get gsAgreeCommText =>
      'Tôi đồng ý nhận email, tin nhắn và thông báo trong ứng dụng từ Ayanlab về tài khoản và việc nộp thuế của tôi.';

  @override
  String get gsAgreeEsignLink => 'Đồng ý ký điện tử';

  @override
  String get gsAgreeEsignText =>
      'Tôi đồng ý nhận và ký các hồ sơ điện tử như đã mô tả trong Đồng ý E-Sign.';

  @override
  String get gsAgreementsSub =>
      'Đọc từng tài liệu và đánh dấu để tiếp tục. Nút sẽ mở khi cả năm đã được đánh dấu.';

  @override
  String get gsAgreementsTitle => 'Bước cuối cùng';

  @override
  String get gsAgreePrivacyLink => 'Thông báo quyền riêng tư';

  @override
  String get gsAgreePrivacyText =>
      'Tôi đã đọc Thông báo quyền riêng tư và đồng ý với việc xử lý và chia sẻ thông tin cá nhân của mình như đã mô tả.';

  @override
  String get gsAgreeTermsLink => 'Điều khoản dịch vụ';

  @override
  String get gsAgreeTermsText => 'Tôi đã đọc và chấp nhận Điều khoản dịch vụ.';

  @override
  String get gsBack => 'Quay lại';

  @override
  String get gsCheckApproval => 'Tổ chức đã được phê duyệt';

  @override
  String get gsCheckCompany => 'Đã lưu hồ sơ công ty';

  @override
  String get gsCheckDocuments => 'Đã tải lên các tài liệu bắt buộc';

  @override
  String get gsCheckEmail => 'Email đã xác minh';

  @override
  String get gsCheckMobile => 'Di động đã xác minh';

  @override
  String get gsCompanySub =>
      'Nhập thông tin pháp lý của doanh nghiệp như trong hồ sơ IRS và tiểu bang.';

  @override
  String get gsCompanyTitle => 'Thông tin công ty';

  @override
  String get gsContinue => 'Tiếp tục';

  @override
  String get gsDocOptional => 'Tùy chọn';

  @override
  String get gsDocRequired => 'Bắt buộc';

  @override
  String get gsDocsWebOnly =>
      'Hiện tại tài liệu chỉ có thể tải lên trên ứng dụng web.';

  @override
  String get gsDocumentsNeedCompany => 'Hãy lưu thông tin công ty trước.';

  @override
  String get gsDocumentsSub =>
      'Tải các tài liệu bắt buộc lên ứng dụng web, sau đó gửi tổ chức để xem xét.';

  @override
  String get gsDocumentsTitle => 'Tài liệu và phê duyệt';

  @override
  String get gsEinLocked => 'Không thể thay đổi EIN sau khi được phê duyệt.';

  @override
  String get gsEntityCCorporation => 'Công ty C';

  @override
  String get gsEntityLLC => 'Công ty trách nhiệm hữu hạn (LLC)';

  @override
  String get gsEntityNonprofit => 'Tổ chức phi lợi nhuận';

  @override
  String get gsEntityPartnership => 'Công ty hợp danh';

  @override
  String get gsEntitySCorporation => 'Công ty S';

  @override
  String get gsEntitySoleProprietorship => 'Doanh nghiệp một chủ';

  @override
  String get gsErrEin => 'Nhập EIN 9 chữ số, ví dụ 12-3456789.';

  @override
  String get gsErrEmail => 'Nhập địa chỉ email hợp lệ.';

  @override
  String gsErrLength(int min, int max) {
    return 'Nhập từ $min đến $max ký tự.';
  }

  @override
  String get gsErrPercent => 'Nhập số nguyên từ 1 đến 100.';

  @override
  String get gsErrPhone => 'Nhập số điện thoại Hoa Kỳ hợp lệ gồm 10 chữ số.';

  @override
  String get gsErrRequired => 'Trường này là bắt buộc.';

  @override
  String get gsErrUrl => 'Bắt đầu bằng http:// hoặc https://';

  @override
  String get gsErrZip => 'Nhập mã ZIP 5 chữ số hoặc ZIP+4.';

  @override
  String get gsFAddress1 => 'Địa chỉ đường phố';

  @override
  String get gsFAddress2 => 'Căn hộ / đơn vị (tùy chọn)';

  @override
  String get gsFBusinessEmail => 'Email doanh nghiệp (tùy chọn)';

  @override
  String get gsFCity => 'Thành phố';

  @override
  String get gsFDba => 'DBA / tên thương mại (tùy chọn)';

  @override
  String get gsFEin => 'EIN (Số nhận dạng nhà tuyển dụng)';

  @override
  String get gsFEntityType => 'Loại hình pháp lý';

  @override
  String get gsFIndustry => 'Ngành (tùy chọn)';

  @override
  String get gsFLegalName => 'Tên pháp lý của doanh nghiệp';

  @override
  String get gsFOwnerName => 'Họ và tên';

  @override
  String get gsFOwnerPercent => 'Tỷ lệ sở hữu';

  @override
  String get gsFOwnerTitle =>
      'Chức danh (ví dụ Owner, CEO hoặc Managing Member)';

  @override
  String get gsFPhone => 'Điện thoại doanh nghiệp (Hoa Kỳ)';

  @override
  String get gsFState => 'Tiểu bang';

  @override
  String get gsFStateFormed => 'Tiểu bang thành lập';

  @override
  String get gsFWebsite => 'Trang web (tùy chọn)';

  @override
  String get gsFZip => 'Mã ZIP';

  @override
  String get gsHomeOpening =>
      'Mọi thứ đã được phê duyệt. Không gian làm việc sẽ mở khi bạn mở lại ứng dụng.';

  @override
  String get gsHomeSub =>
      'Hoàn tất các bước này. Các trang khác sẽ mở khi tất cả đã xong.';

  @override
  String gsHomeTitle(String name) {
    return 'Chào mừng, $name';
  }

  @override
  String get gsHomeWaiting =>
      'Tổ chức của bạn đang chờ phê duyệt. Bạn sẽ được cấp quyền truy cập ngay khi được phê duyệt.';

  @override
  String get gsLockedHint =>
      'Sẽ mở sau khi email, di động và công ty được xác minh và phê duyệt';

  @override
  String get gsNavCompany => 'Công ty';

  @override
  String get gsNavDocuments => 'Tài liệu và phê duyệt';

  @override
  String get gsNavHome => 'Bắt đầu';

  @override
  String get gsNavProfile => 'Hồ sơ';

  @override
  String get gsNavVerifyEmail => 'Xác minh email';

  @override
  String get gsNavVerifyMobile => 'Xác minh di động';

  @override
  String get gsNo => 'Không';

  @override
  String get gsOpen => 'Mở';

  @override
  String get gsProfileName => 'Tên';

  @override
  String get gsProfileOrg => 'Tổ chức';

  @override
  String get gsProfileSub =>
      'Thông tin tài khoản và trạng thái xác minh của bạn.';

  @override
  String get gsProfileTitle => 'Hồ sơ';

  @override
  String gsReviewStatus(String status) {
    return 'Trạng thái xem xét: $status';
  }

  @override
  String get gsSaveContinue => 'Lưu và tiếp tục';

  @override
  String get gsSectionAddress => 'Địa chỉ doanh nghiệp';

  @override
  String get gsSectionContact => 'Liên hệ';

  @override
  String get gsSectionOwner => 'Chủ sở hữu hoặc người ký';

  @override
  String get gsStepAgreements => '3. Thỏa thuận';

  @override
  String get gsStepCompany => '2. Công ty';

  @override
  String get gsSubmitReview => 'Gửi để xem xét';

  @override
  String get gsVerifyEmailLabel => 'Email';

  @override
  String get gsVerifyEmailSub => 'Nhập mã 6 chữ số đã gửi đến email của bạn.';

  @override
  String get gsVerifyMobileLabel => 'Di động';

  @override
  String get gsVerifyMobileSub =>
      'Nhập mã 6 chữ số đã gửi đến số di động của bạn.';

  @override
  String get gsYes => 'Có';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get gsStepOrg => '1. Tổ chức';

  @override
  String get gsOrgTitle => 'Chọn tổ chức của bạn';

  @override
  String get gsOrgSub =>
      'Tham gia một công ty đã dùng Ayanlab, hoặc tạo tổ chức mới. Tham gia cần quản trị viên phê duyệt.';

  @override
  String get gsOrgJoinTitle => 'Tham gia tổ chức có sẵn';

  @override
  String get gsOrgSearchHint => 'Tên hoặc mã tổ chức';

  @override
  String get gsOrgSearch => 'Tìm kiếm';

  @override
  String get gsOrgNone =>
      'Không có tổ chức đã duyệt nào khớp với tìm kiếm của bạn.';

  @override
  String get gsOrgRequest => 'Yêu cầu tham gia';

  @override
  String get gsOrgCreateTitle => 'Tạo tổ chức mới';

  @override
  String get gsOrgCreateSub =>
      'Bạn sẽ là quản trị viên của tổ chức. Tiếp theo bạn nhập thông tin công ty.';

  @override
  String get gsOrgCreateButton => 'Tạo tổ chức';

  @override
  String gsJoinedPending(String name) {
    return 'Yêu cầu tham gia $name của bạn đã được gửi. Quyền truy cập sẽ mở khi quản trị viên phê duyệt.';
  }

  @override
  String get gsCompanyJoinedNote =>
      'Chỉ quản trị viên của tổ chức mới được sửa thông tin công ty.';

  @override
  String get gsCompanyEditSub =>
      'Cập nhật thông tin pháp lý của doanh nghiệp. Thay đổi được kiểm tra theo quy tắc của nền tảng.';

  @override
  String get gsSaveChanges => 'Lưu thay đổi';

  @override
  String get gsSignUp => 'Sign up';

  @override
  String get gsStepAccount => 'User registration';

  @override
  String get gsStepOrgV => 'Choose organisation';

  @override
  String get gsStepCompanyV => 'Company name';

  @override
  String get gsStepAgreementsV => 'Agreements';

  @override
  String get gsWizardSub =>
      'Four short steps. Your answers are kept if you leave.';

  @override
  String get gsAccountSub =>
      'Your name, contact details and a password. We send codes to confirm the email and phone.';

  @override
  String gsAccountDone(String email) {
    return 'Account created for $email.';
  }

  @override
  String get gsCompanyJoinSub =>
      'You are joining this organisation. Its administrator manages the company details.';

  @override
  String get gsBrandTagline => 'Bookkeeping & stock for US small business';
}
