// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'عيانلاب للمحاسبة';

  @override
  String get appTagline => 'ضريبة المبيعات للشركات الأمريكية الصغيرة';

  @override
  String get commonLanguage => 'Language';

  @override
  String get commonUnexpectedError => 'حدث خطأ ما. يرجى المحاولة مرة أخرى.';

  @override
  String get commonSave => 'يحفظ';

  @override
  String get commonCancel => 'يلغي';

  @override
  String get commonRemove => 'Remove';

  @override
  String get commonAdd => 'أضف';

  @override
  String get commonSelect => 'Select';

  @override
  String get commonYes => 'نعم';

  @override
  String get commonNo => 'لا';

  @override
  String get commonNone => '—';

  @override
  String get commonOnFile => 'في الملف';

  @override
  String get navDashboard => 'لوحة القيادة';

  @override
  String get navInvoices => 'الفواتير';

  @override
  String get navCustomers => 'العملاء';

  @override
  String get navProducts => 'المنتجات';

  @override
  String get navReports => 'ضريبة المبيعات';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get dashboardTitle => 'لوحة القيادة';

  @override
  String get dashboardOpenReceivable => 'المستحقات المفتوحة';

  @override
  String get dashboardOpenInvoices => 'فواتير غير مدفوعة';

  @override
  String get dashboardTaxCollected => 'تحصيل الضريبة (جميع الفواتير)';

  @override
  String get statusDraft => 'مسودة';

  @override
  String get statusSent => 'Sent';

  @override
  String get statusPartiallyPaid => 'مدفوعة جزئياً';

  @override
  String get statusPaid => 'مدفوعة';

  @override
  String get statusVoid => 'باطل';

  @override
  String get invoicesTitle => 'الفواتير';

  @override
  String get invoicesNew => 'فاتورة جديدة';

  @override
  String get invoicesColNumber => 'لا.';

  @override
  String get invoicesColDate => 'التاريخ';

  @override
  String get invoicesColState => 'الدولة';

  @override
  String get invoicesColStatus => 'الحالة';

  @override
  String get invoicesColTax => 'الضريبة';

  @override
  String get invoicesColTotal => 'الإجمالي';

  @override
  String get invoicesColBalance => 'التوازن';

  @override
  String get invoicesEmpty => 'لا توجد فواتير بعد.';

  @override
  String get invoicesSend => 'Send';

  @override
  String get invoicesRecordPayment => 'سجل الدفع';

  @override
  String get invoicesPaymentAmountPrompt => 'مبلغ الدفع';

  @override
  String get invoiceFormTitle => 'فاتورة جديدة';

  @override
  String get invoiceFormCustomer => 'العميل';

  @override
  String get invoiceFormIssueDate => 'تاريخ الفاتورة';

  @override
  String get invoiceFormColProduct => 'المنتج';

  @override
  String get invoiceFormColDescription => 'الوصف';

  @override
  String get invoiceFormColQty => 'الكمية';

  @override
  String get invoiceFormColUnitPrice => 'سعر الوحدة';

  @override
  String get invoiceFormColTaxable => 'خاضع للضريبة';

  @override
  String get invoiceFormAddLine => 'إضافة سطر';

  @override
  String get invoiceFormRemoveLine => 'Remove';

  @override
  String get invoiceFormSubtotal => 'المجموع الفرعي';

  @override
  String get invoiceFormStateTax => 'ضريبة الدولة';

  @override
  String get invoiceFormLocalTax => 'الضريبة المحلية';

  @override
  String get invoiceFormTotal => 'الإجمالي';

  @override
  String get invoiceFormTaxHint => 'اختر العميل لحساب الضريبة.';

  @override
  String get invoiceFormSaveDraft => 'حفظ كمسودة';

  @override
  String get invoiceFormDiscard => 'تجاهل';

  @override
  String get customersTitle => 'العملاء';

  @override
  String get customersAdd => 'إضافة عميل';

  @override
  String get customersFieldName => 'اسم';

  @override
  String get customersFieldEmail => 'بريد إلكتروني';

  @override
  String get customersFieldShipState => 'حالة الشحن';

  @override
  String get customersFieldShipCity => 'مدينة الشحن';

  @override
  String get customersFieldShipZip => 'الرمز البريدي';

  @override
  String get customersFieldExemption => 'شهادة الإعفاء';

  @override
  String get customersColName => 'اسم';

  @override
  String get customersColEmail => 'بريد إلكتروني';

  @override
  String get customersColShipState => 'حالة الشحن';

  @override
  String get customersColExempt => 'معفى';

  @override
  String get productsTitle => 'المنتجات';

  @override
  String get productsAdd => 'إضافة منتج';

  @override
  String get productsFieldName => 'اسم';

  @override
  String get productsFieldUnitPrice => 'سعر الوحدة';

  @override
  String get productsFieldTaxable => 'خاضع للضريبة';

  @override
  String get productsColName => 'اسم';

  @override
  String get productsColUnitPrice => 'سعر الوحدة';

  @override
  String get productsColTaxable => 'خاضع للضريبة';

  @override
  String get reportsTitle => 'تقرير ضريبة المبيعات';

  @override
  String get reportsFrom => 'From';

  @override
  String get reportsTo => 'To';

  @override
  String get reportsRun => 'احصل على التقرير';

  @override
  String get reportsColState => 'الدولة';

  @override
  String get reportsColInvoices => 'الفواتير';

  @override
  String get reportsColSales => 'Sales';

  @override
  String get reportsColStateTax => 'ضريبة الدولة';

  @override
  String get reportsColLocalTax => 'الضريبة المحلية';

  @override
  String get reportsColTotalTax => 'الضريبة الإجمالية';

  @override
  String get reportsEmpty => 'لا توجد بيانات لهذه الفترة.';

  @override
  String get settingsTitle => 'إعدادات الأعمال';

  @override
  String get settingsNote =>
      'اختر الولايات التي يجب عليك تحصيل ضريبة المبيعات فيها.';

  @override
  String get settingsFieldName => 'الاسم التجاري';

  @override
  String get settingsFieldState => 'حالة المنزل (حرفين)';

  @override
  String get settingsFieldNexus => 'حالات ضريبة المبيعات (مفصولة بفواصل)';

  @override
  String settingsSaved(String name, String nexus, String state) {
    return 'تم الحفظ: $name · $state · حالات ضريبة المبيعات: $nexus';
  }

  @override
  String get invoiceFormProductOptional => 'المنتج (اختياري)';

  @override
  String get invoiceFormSaving => 'جارٍ الحفظ…';

  @override
  String mobilePaymentRecorded(String amount, String number) {
    return '$number : $amount جمع';
  }

  @override
  String mobileLoadFailed(String error) {
    return 'تعذر التحميل: $error';
  }

  @override
  String mobileInvoiceSubtitle(String date, String state, String tax) {
    return '$date · $state · الضريبة $tax';
  }

  @override
  String get dashboardPanelReceivables => 'المستحقات';

  @override
  String get dashboardPanelTax => 'ضريبة المبيعات';

  @override
  String get dashboardGaugeCollected => 'تم جمعها';

  @override
  String get dashboardGaugeOverdue => 'Overdue';

  @override
  String get dashboardStatUnpaid => 'رصيد غير مدفوع';

  @override
  String get dashboardStatOverdue => 'الرصيد المتأخر';

  @override
  String get dashboardStatInvoices => 'الفواتير الصادرة';

  @override
  String get dashboardStatTax => 'ضريبة على الفواتير الصادرة';

  @override
  String get dashboardPanelCollections => 'المجموعات المتوقعة';

  @override
  String get dashboardPanelMonthly => 'فاتورة مقابل تحصيلها';

  @override
  String get dashboardPanelTaxStates => 'ضريبة المبيعات حسب الولاية';

  @override
  String get dashboardKpiOverdue => 'Overdue';

  @override
  String get dashboardKpiCollected => 'تم جمعها';

  @override
  String get dashboardKpiUnpaid => 'غير مدفوعة الأجر';

  @override
  String get dashboardChartWeekTitle =>
      'الـ 12 أسبوعًا القادمة، بحلول الموعد المحدد';

  @override
  String get dashboardChartOverdueBucket => 'Overdue';

  @override
  String get dashboardLegendInvoiced => 'فاتورة';

  @override
  String get dashboardLegendCollected => 'تم جمعها';

  @override
  String get dashboardLegendExpected => 'متوقع';

  @override
  String get dashboardNoData => 'لا توجد بيانات حتى الآن.';

  @override
  String get dashboardStateUnknown => 'لا توجد دولة';

  @override
  String get settingsAccountTitle => 'حساب';

  @override
  String get settingsAccountNote =>
      'ملف تعريف مساحة العمل لهذا الحساب. تسجيل الدخول غير متصل بعد.';

  @override
  String get settingsBusinessTitle => 'تفاصيل العمل';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsOpen => 'فتح الإشعارات';

  @override
  String get notificationsEmpty => 'عدم وجود فواتير متأخرة.';

  @override
  String notificationsOverdue(String amount, String number) {
    return '$number متأخر: $amount مستحق';
  }

  @override
  String get navStockGroup => 'المخزون';

  @override
  String get navWarehouses => 'المستودعات';

  @override
  String get navTransfers => 'التحويلات';

  @override
  String get navDeliveriesOut => 'التسليمات الصادرة';

  @override
  String get navDeliveriesIn => 'التسليمات الواردة';

  @override
  String get navPriceLists => 'قوائم الأسعار';

  @override
  String get navMovements => 'تاريخ المخزون';

  @override
  String get navStockReport => 'تقرير المخزون';

  @override
  String get stockProductsTitle => 'المنتجات والخدمات';

  @override
  String get stockWarehousesTitle => 'المستودعات';

  @override
  String get stockTransfersTitle => 'نقل المستودعات';

  @override
  String get stockDeliveriesOutTitle => 'ملاحظات التسليم الصادرة';

  @override
  String get stockDeliveriesInTitle => 'ملاحظات التسليم الواردة';

  @override
  String get stockPriceListsTitle => 'قوائم الأسعار';

  @override
  String get stockHistoryTitle => 'تاريخ المخزون';

  @override
  String get stockReportTitle => 'المخزون في متناول اليد';

  @override
  String get stockHistoryEmpty => 'لا توجد تحركات للأسهم حتى الآن.';

  @override
  String get stockFieldSku => 'SKU';

  @override
  String get stockFieldBarcode => 'الباركود';

  @override
  String get stockFieldCategory => 'Category';

  @override
  String get stockFieldUnit => 'وحدة القياس';

  @override
  String get stockFieldPurchasePrice => 'سعر الشراء';

  @override
  String get stockFieldTrack => 'تتبع المخزون';

  @override
  String get stockFieldOpeningStock => 'المخزون مفتوح';

  @override
  String get stockFieldOpeningWarehouse => 'فتح مستودع المخزون';

  @override
  String get stockFieldCritical => 'مستوى المخزون الحرج';

  @override
  String get stockFieldCriticalAlert => 'تنبيه عند انخفاض المخزون';

  @override
  String get stockChooseWarehouse => 'اختر المستودع';

  @override
  String get stockChooseCustomer => 'اختر العميل';

  @override
  String get stockChooseProduct => 'اختر المنتج';

  @override
  String get stockAddWarehouse => 'إضافة مستودع';

  @override
  String get stockFieldWarehouseName => 'اسم المستودع';

  @override
  String get stockFieldAddress => 'العنوان';

  @override
  String get stockFieldState => 'الدولة';

  @override
  String get stockFieldFromWarehouse => 'من المستودع';

  @override
  String get stockFieldToWarehouse => 'إلى المستودع';

  @override
  String get stockFieldDeliveredBy => 'تم التوصيل بواسطة';

  @override
  String get stockFieldReceivedBy => 'تم الاستلام بواسطة';

  @override
  String get stockFieldIssueDate => 'التاريخ';

  @override
  String get stockCreateTransfer => 'إنشاء نقل';

  @override
  String get stockFieldShipFrom => 'الشحن من المستودع';

  @override
  String get stockFieldReceiveInto => 'الاستلام في المستودع';

  @override
  String get stockFieldCustomer => 'العميل';

  @override
  String get stockFieldCounterpartyOut => 'اسم العميل';

  @override
  String get stockFieldCounterpartyIn => 'اسم المورد';

  @override
  String get stockFieldTitle => 'العنوان';

  @override
  String get stockFieldShipAddress => 'عنوان الشحن';

  @override
  String get stockFieldCity => 'المدينة';

  @override
  String get stockFieldZip => 'الرمز البريدي';

  @override
  String get stockFieldDeliveryMethod => 'طريقة الشحن';

  @override
  String get stockMethodCarrier => 'الناقل';

  @override
  String get stockMethodCourier => 'ساعي';

  @override
  String get stockFieldDriver => 'اسم السائق';

  @override
  String get stockFieldVehiclePlate => 'لوحة المركبة';

  @override
  String get stockCreateDeliveryOut => 'إنشاء مذكرة التسليم الصادرة';

  @override
  String get stockCreateDeliveryIn => 'إنشاء مذكرة تسليم واردة';

  @override
  String get stockFieldListName => 'اسم قائمة الأسعار';

  @override
  String get stockFieldScope => 'يطبق الخصم على';

  @override
  String get stockScopeAll => 'جميع المنتجات';

  @override
  String get stockScopeCategory => 'فئة';

  @override
  String get stockScopeSelected => 'منتجات مختارة';

  @override
  String get stockFieldBulkDiscount => 'الخصم %';

  @override
  String get stockColSelect => 'Select';

  @override
  String get stockColDiscount => 'الخصم %';

  @override
  String get stockColNewPrice => 'السعر الجديد';

  @override
  String get stockCreatePriceList => 'إنشاء قائمة الأسعار';

  @override
  String get stockColProduct => 'المنتج';

  @override
  String get stockColQuantity => 'الكمية';

  @override
  String get stockAddLine => 'إضافة سطر';

  @override
  String get stockColNumber => 'الرقم';

  @override
  String get stockColDate => 'التاريخ';

  @override
  String get stockColFrom => 'From';

  @override
  String get stockColTo => 'To';

  @override
  String get stockColMovement => 'الحركة';

  @override
  String get stockColWarehouse => 'مستودع';

  @override
  String get stockColCounterparty => 'العميل/المورد';

  @override
  String get stockColSku => 'SKU';

  @override
  String get stockColProductCode => 'المنتج';

  @override
  String get stockColOnHand => 'في متناول اليد';

  @override
  String get stockColCostValue => 'قيمة التكلفة';

  @override
  String get stockColSaleValue => 'قيمة البيع';

  @override
  String get stockColProfit => 'الربح المحتمل';

  @override
  String get stockTotalSaleValue => 'قيمة المبيعات المقدرة';

  @override
  String get stockTotalCostValue => 'قيمة التكلفة التقديرية';

  @override
  String get stockTotalProfit => 'الربح المحتمل';

  @override
  String get stockUnitEach => 'كل';

  @override
  String get stockUnitBox => 'صندوق';

  @override
  String get stockUnitPair => 'زوج';

  @override
  String get stockUnitPound => 'جنيه';

  @override
  String get stockUnitKilogram => 'كيلوجرام';

  @override
  String get stockUnitLiter => 'لتر';

  @override
  String get stockUnitHour => 'ساعة';

  @override
  String get stockTypeOpening => 'المخزون مفتوح';

  @override
  String get stockTypeDeliveryOut => 'التسليم الصادر';

  @override
  String get stockTypeDeliveryIn => 'التسليم الوارد';

  @override
  String get stockTypeTransferOut => 'التحويل للخارج';

  @override
  String get stockTypeTransferIn => 'الإنتقالات';

  @override
  String get navCash => 'النقد والبنوك';

  @override
  String get navTemplates => 'قوالب';

  @override
  String get cashTitle => 'النقد والبنوك';

  @override
  String get cashReportTitle => 'تقرير نقدي/بنكي';

  @override
  String get cashAccountsTitle => 'الحسابات';

  @override
  String get cashPeriodDay => 'يوم';

  @override
  String get cashPeriodWeek => 'أسبوع';

  @override
  String get cashPeriodMonth => 'شهر';

  @override
  String get cashPeriodYear => 'سنة';

  @override
  String get cashTotalInflow => 'إجمالي النقد الوارد';

  @override
  String get cashTotalBalance => 'الرصيد الإجمالي';

  @override
  String get cashColName => 'حساب';

  @override
  String get cashColType => 'Type';

  @override
  String get cashColInflow => 'الدفع النقدي';

  @override
  String get cashColBalance => 'التوازن';

  @override
  String get cashReportEmpty => 'لا يوجد حسابات بعد.';

  @override
  String get cashTypeCash => 'نقداً';

  @override
  String get cashTypeBank => 'بنك';

  @override
  String get cashFieldName => 'اسم الحساب';

  @override
  String get cashFieldType => 'Type';

  @override
  String get cashFieldCurrency => 'Currency';

  @override
  String get cashFieldOpeningBalance => 'الرصيد الافتتاحي';

  @override
  String get cashFieldOpeningDate => 'تاريخ الافتتاح';

  @override
  String get cashAdd => 'حفظ الحساب';

  @override
  String get cashColCurrency => 'Currency';

  @override
  String get cashColOpening => 'الرصيد الافتتاحي';

  @override
  String get cashColOpeningDate => 'تاريخ الافتتاح';

  @override
  String get cashColActive => 'نشيط';

  @override
  String get cashDeactivate => 'إلغاء التنشيط';

  @override
  String get cashActivate => 'تفعيل';

  @override
  String get cashEmpty => 'لا يوجد حسابات بعد.';

  @override
  String get templatesTitle => 'قوالب المستندات';

  @override
  String get templatesTypeInvoice => 'قوالب الفاتورة';

  @override
  String get templatesTypeQuote => 'قوالب الاقتباس';

  @override
  String get templatesFieldName => 'اسم القالب';

  @override
  String get templatesFieldTitle => 'عنوان الوثيقة';

  @override
  String get templatesFieldHeader => 'ملاحظة رأسية';

  @override
  String get templatesFieldFooter => 'ملاحظة تذييلية';

  @override
  String get templatesFieldTaxBreakdown => 'إظهار تفاصيل الضرائب';

  @override
  String get templatesFieldDefault => 'تعيين كافتراضي';

  @override
  String get templatesAdd => 'حفظ القالب';

  @override
  String get templatesColName => 'قالب';

  @override
  String get templatesColTitle => 'العنوان';

  @override
  String get templatesColFooter => 'ملاحظة تذييلية';

  @override
  String get templatesColTaxBreakdown => 'التفاصيل الضريبية';

  @override
  String get templatesColDefault => 'افتراضي';

  @override
  String get templatesDefaultBadge => 'افتراضي';

  @override
  String get templatesMakeDefault => 'اجعله افتراضيًا';

  @override
  String get templatesEmpty => 'لا توجد قوالب بعد.';

  @override
  String get navQuotes => 'اقتباسات';

  @override
  String get quotesTitle => 'اقتباسات';

  @override
  String get quotesNew => 'اقتباس جديد';

  @override
  String get quotesFormTitle => 'اقتباس جديد';

  @override
  String get quotesEmpty => 'لا توجد عروض أسعار بعد.';

  @override
  String get quotesColNumber => 'اقتباس';

  @override
  String get quotesColCustomer => 'العميل';

  @override
  String get quotesColDate => 'التاريخ';

  @override
  String get quotesColStatus => 'الحالة';

  @override
  String get quotesColTotal => 'الإجمالي';

  @override
  String get quotesColProduct => 'المنتج';

  @override
  String get quotesColDescription => 'الوصف';

  @override
  String get quotesColQty => 'الكمية';

  @override
  String get quotesColUnitPrice => 'سعر الوحدة';

  @override
  String get quotesColTaxable => 'خاضع للضريبة';

  @override
  String get quotesStatusDraft => 'مسودة';

  @override
  String get quotesStatusSent => 'Sent';

  @override
  String get quotesStatusAccepted => 'Accepted';

  @override
  String get quotesStatusRejected => 'Rejected';

  @override
  String get quotesStatusConverted => 'تم تحويلها إلى فاتورة';

  @override
  String get quotesSend => 'Send';

  @override
  String get quotesAccept => 'Accept';

  @override
  String get quotesReject => 'Reject';

  @override
  String get quotesConvert => 'تحويل إلى فاتورة';

  @override
  String get quotesConvertedNote => 'فاتورة';

  @override
  String get quotesFieldCustomer => 'العميل';

  @override
  String get quotesFieldTitle => 'عنوان الاقتباس';

  @override
  String get quotesFieldIssueDate => 'تاريخ الإصدار';

  @override
  String get quotesFieldValidUntil => 'صالح حتى';

  @override
  String get quotesFieldConditions => 'الشروط';

  @override
  String get quotesAddLine => 'إضافة سطر';

  @override
  String get quotesTotalEstimate => 'المجموع المقدر';

  @override
  String get quotesSave => 'حفظ الاقتباس';

  @override
  String get quotesConvertedMsg => 'تم تحويلها إلى فاتورة';

  @override
  String get navSalesReport => 'تقرير المبيعات';

  @override
  String get navCollectionsReport => 'تقرير المجموعات';

  @override
  String get navIncomeReport => 'الدخل والنفقات';

  @override
  String get salesReportTitle => 'تقرير المبيعات';

  @override
  String get salesReportWithTax => 'شامل الضرائب';

  @override
  String get salesReportWithoutTax => 'باستثناء الضرائب';

  @override
  String get salesReportColAmount => 'Amount';

  @override
  String get salesReportEmpty => 'لا توجد فواتير في هذه الفترة.';

  @override
  String get salesReportTotal => 'الإجمالي';

  @override
  String get collectionsTitle => 'تقرير المجموعات';

  @override
  String get collectionsUnplanned => 'غير مخطط لها';

  @override
  String get collectionsOverdue => 'Overdue';

  @override
  String get collectionsCollected => 'تم جمعها في الفترة';

  @override
  String get collectionsAvgOverdue => 'متوسط. تأخرت';

  @override
  String get collectionsDays => 'يومًا';

  @override
  String get collectionsColBucket => 'دلو';

  @override
  String get collectionsColCount => 'الفواتير';

  @override
  String get collectionsColAmount => 'الرصيد المفتوح';

  @override
  String get collectionsBucketUnplanned =>
      'غير مخطط له (لا يوجد تاريخ استحقاق)';

  @override
  String get collectionsBucketCurrent => 'الحالي';

  @override
  String get collectionsBucketDays130 => '1–30 يومًا متأخرًا';

  @override
  String get collectionsBucketDays3160 => '31–60 يومًا متأخرًا';

  @override
  String get collectionsBucketDays6190 => '61-90 يومًا متأخرة';

  @override
  String get collectionsBucketDays91120 => '91-120 يومًا متأخرة';

  @override
  String get collectionsBucketDays120Plus => '+120 يومًا متأخرًا';

  @override
  String get incomeReportTitle => 'تقرير الدخل والمصروفات';

  @override
  String get incomeReportIncome => 'الدخل (فاتورة)';

  @override
  String get incomeReportCollected => 'تم جمعها';

  @override
  String get incomeReportExpenses => 'النفقات';

  @override
  String get incomeReportNoExpenseModule =>
      'تتبع النفقات غير متوفر بعد، لذلك لا يتم تضمين النفقات.';

  @override
  String get navReportsHub => 'التقارير';

  @override
  String get navGroupSales => 'Sales';

  @override
  String get navGroupFinance => 'المالية';

  @override
  String get navGroupStock => 'المخزون';

  @override
  String get loginTitle => 'تسجيل الدخول';

  @override
  String get loginSubtitle => 'استخدم حساب منصة Ayanlab الخاص بك.';

  @override
  String get loginEmail => 'بريد إلكتروني';

  @override
  String get loginPassword => 'كلمة المرور';

  @override
  String get loginSubmit => 'تسجيل الدخول';

  @override
  String get loginSigningIn => 'تسجيل الدخول...';

  @override
  String get loginFailed => 'البريد الإلكتروني أو كلمة المرور غير صالحة.';

  @override
  String get loginLoadingPermissions => 'جارٍ تحميل وصولك...';

  @override
  String get navLogout => 'تسجيل الخروج';

  @override
  String get authCreateAccount => 'إنشاء حساب';

  @override
  String get authHaveAccount => 'هل لديك حساب؟ تسجيل الدخول';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authForgotUsername => 'هل نسيت اسم المستخدم؟';

  @override
  String get authSignupTitle => 'إنشاء حسابك';

  @override
  String get authSignupSub => 'يقوم المسؤول الخاص بك بتعيين وصولك بعد انضمامك.';

  @override
  String get authFirstName => 'الاسم الأول';

  @override
  String get authLastName => 'اسم العائلة';

  @override
  String get authPhone => 'الهاتف المحمول (الولايات المتحدة)';

  @override
  String get authConfirmPassword => 'تأكيد كلمة المرور';

  @override
  String get authPasswordShort => 'استخدم 8 أحرف على الأقل.';

  @override
  String get authPasswordMismatch => 'Passwords do not match.';

  @override
  String get authSignupDone =>
      'تم إنشاء الحساب. تحقق من بريدك الإلكتروني لتأكيده، ثم قم بتسجيل الدخول.';

  @override
  String get authForgotTitle => 'إعادة تعيين كلمة المرور الخاصة بك';

  @override
  String get authForgotSub =>
      'أدخل بريدك الإلكتروني أو هاتفك المحمول. في حالة وجود حساب، نرسل رابط إعادة التعيين.';

  @override
  String get authSendLink => 'أرسل رابط إعادة التعيين';

  @override
  String get authSentGeneric =>
      'في حالة وجود حساب، أرسلنا التعليمات إليه. افتح الرابط في بريدك الإلكتروني، أو الصق الرمز أدناه.';

  @override
  String get authEmailOrPhone => 'البريد الإلكتروني أو المحمول';

  @override
  String get authBackToLogin => 'الرجوع لتسجيل الدخول';

  @override
  String get authResetTitle => 'اختر كلمة مرور جديدة';

  @override
  String get authResetSub =>
      'الصق الرمز من بريدك الإلكتروني واختر كلمة مرور جديدة.';

  @override
  String get authResetToken => 'إعادة تعيين الرمز';

  @override
  String get authNewPassword => 'كلمة المرور الجديدة';

  @override
  String get authResetSubmit => 'تعيين كلمة مرور جديدة';

  @override
  String get authResetDone =>
      'تم تحديث كلمة المرور. قم بتسجيل الدخول باستخدام كلمة المرور الجديدة الخاصة بك.';

  @override
  String get authUsernameTitle => 'هل نسيت اسم المستخدم الخاص بك؟';

  @override
  String get authUsernameSub =>
      'أدخل بريدك الإلكتروني أو هاتفك المحمول. نرسل بريدك الإلكتروني لتسجيل الدخول إلى العنوان الموجود في الملف.';

  @override
  String get authUsernameSubmit => 'أرسل اسم المستخدم';

  @override
  String get authUsernameSent =>
      'في حالة وجود حساب، نقوم بإرسال اسم المستخدم إليه.';

  @override
  String get authPendingAccess =>
      'حسابك ليس لديه حق الوصول بعد. اطلب من مسؤول مؤسستك تعيين دور.';

  @override
  String get customersColCompany => 'Company';

  @override
  String get customersColTaxId => 'EIN / SSN';

  @override
  String get customersColCurrency => 'Currency';

  @override
  String get quotesConvertUsdOnly =>
      'يمكن تحويل أسعار الدولار الأمريكي فقط في الوقت الحالي';

  @override
  String get quoteFormNamePlaceholder => 'e.g. عرض أسعار الترخيص السنوي';

  @override
  String get quoteFormCustomer => 'العميل';

  @override
  String get quoteFormCustomerPlaceholder =>
      'اكتب 3 أحرف على الأقل للبحث عن العملاء';

  @override
  String get quoteFormCustomerHint =>
      'البحث بالاسم أو الشركة أو البريد الإلكتروني أو المعرف الضريبي.';

  @override
  String get quoteFormTypeMore => 'اكتب 3 أحرف على الأقل للبحث.';

  @override
  String get quoteFormNoMatch =>
      'لم يتم العثور على عميل مطابق. أضف واحدة جديدة من اللوحة.';

  @override
  String get quoteFormAddNewCustomer => 'إضافة عميل جديد';

  @override
  String get quoteFormChangeCustomer => 'تغيير';

  @override
  String get quoteFormTerms => 'الشروط';

  @override
  String get quoteFormTermSameDay => 'نفس اليوم';

  @override
  String quoteFormTermDays(String days) {
    return 'نت $days';
  }

  @override
  String get quoteFormCurrency => 'Currency';

  @override
  String get quoteFormChangeCurrency => 'تغيير العملة';

  @override
  String quoteFormExchangeRate(String code) {
    return 'سعر الصرف (دولار لكل 1 $code)';
  }

  @override
  String get quoteFormNeedRate => 'أدخل سعر صرف هذه العملة.';

  @override
  String get quoteFormConditionsPlaceholder =>
      'مدة الصلاحية وشروط السداد وملاحظات أخرى للعميل.';

  @override
  String get quoteFormColAmount => 'Amount';

  @override
  String get quoteFormSubtotal => 'المجموع الفرعي';

  @override
  String get quoteFormTaxNote => 'ضريبة المبيعات (تحسب عند الحفظ)';

  @override
  String get quoteFormUsdEquivalent => 'ما يعادلها بالدولار الأمريكي';

  @override
  String get customerDrawerTitle => 'إضافة معلومات العميل';

  @override
  String get customerDrawerType => 'Type';

  @override
  String get customerDrawerTypeBusiness => 'الأعمال';

  @override
  String get customerDrawerTypeIndividual => 'فردي';

  @override
  String get customerDrawerTypeBusinessNote =>
      'تشمل الشركات ذات المسؤولية المحدودة والشركات والشراكات وجميع الشركات الأخرى.';

  @override
  String get customerDrawerTypeIndividualNote => 'شخص يتصرف باسمه.';

  @override
  String get customerDrawerTaxIdEin => 'EIN';

  @override
  String get customerDrawerTaxIdSsn => 'رقم الضمان الاجتماعي';

  @override
  String get customerDrawerTaxIdInvalid => 'أدخل 9 أرقام.';

  @override
  String get customerDrawerCompanyName => 'Company name';

  @override
  String get customerDrawerShortName => 'اسم العرض';

  @override
  String get customerDrawerFullName => 'الاسم الكامل';

  @override
  String get customerDrawerPhone => 'الهاتف';

  @override
  String get customerDrawerEmail => 'بريد إلكتروني';

  @override
  String get customerDrawerAddress => 'العنوان';

  @override
  String get customerDrawerForeignAddress => 'العنوان خارج الولايات المتحدة';

  @override
  String get customerDrawerZip => 'الرمز البريدي';

  @override
  String get customerDrawerCity => 'المدينة';

  @override
  String get customerDrawerStateCounty => 'الولاية، المقاطعة';

  @override
  String get customerDrawerState => 'الدولة';

  @override
  String get customerDrawerCounty => 'مقاطعة';

  @override
  String get customerDrawerExemption => 'شهادة إعفاء من ضريبة المبيعات';

  @override
  String get customerDrawerCurrency => 'Currency';

  @override
  String get customerDrawerRateType => 'سعر الصرف';

  @override
  String get customerDrawerRateBuy => 'شراء';

  @override
  String get customerDrawerRateSell => 'بيع';

  @override
  String get customerDrawerOk => 'موافق';

  @override
  String get commonLoading => 'جارٍ التحميل…';

  @override
  String get navTransferApprovals => 'موافقات النقل';

  @override
  String get whTitle => 'المستودعات';

  @override
  String get whAdd => 'إضافة مستودع';

  @override
  String get whSearch => 'البحث بالاسم أو العنوان';

  @override
  String get whColName => 'مستودع';

  @override
  String get whColAddress => 'العنوان';

  @override
  String get whColProducts => 'المنتجات';

  @override
  String get whColUnits => 'وحدات في المخزون';

  @override
  String get whColValue => 'قيمة البيع (بدون الضريبة)';

  @override
  String get whEmpty => 'لا يوجد مستودعات بعد.';

  @override
  String get whNoMatch => 'لا يوجد مستودعات مطابقة لبحثك.';

  @override
  String get whDefaultBadge => 'افتراضي';

  @override
  String get whInactiveBadge => 'غير نشط';

  @override
  String get whNewTitle => 'مستودع جديد';

  @override
  String get whEditTitle => 'تعديل المستودع';

  @override
  String get whEdit => 'يحرر';

  @override
  String get whBack => 'العودة';

  @override
  String get whCancel => 'يلغي';

  @override
  String get whSave => 'يحفظ';

  @override
  String get whSectionInfo => 'مستودع';

  @override
  String get whFieldName => 'الاسم الرسمي';

  @override
  String get whFieldDisplayName => 'اسم العرض';

  @override
  String get whFieldDisplayHint =>
      'تظهر في القوائم. اتركه فارغا لاستخدام الاسم الرسمي.';

  @override
  String get whSectionAddress => 'العنوان';

  @override
  String get whSearchLabel => 'عنوان البحث (جوجل)';

  @override
  String get whSearchPlaceholder => 'ابدأ بكتابة عنوان الشارع...';

  @override
  String get whSearchHint =>
      'اكتب 3 أحرف على الأقل. اختر نتيجة لملء حقول العناوين.';

  @override
  String get whFieldAddress1 => 'سطر العنوان 1';

  @override
  String get whFieldAddress2 => 'سطر العنوان 2';

  @override
  String get whFieldAddress2Hint => 'غرفة، طابق، جناح، الخ.';

  @override
  String get whFieldCity => 'المدينة';

  @override
  String get whFieldState => 'الدولة';

  @override
  String get whFieldZip => 'الرمز البريدي';

  @override
  String get whSectionMore => 'تفاصيل المستودع';

  @override
  String get whFieldDescription => 'الوصف';

  @override
  String get whFieldDefault =>
      'المستودع الافتراضي (يستخدم عندما لا تحتوي المعاملة على مستودع)';

  @override
  String get whFieldActive => 'نشيط';

  @override
  String get whAddressHeading => 'العنوان';

  @override
  String get whNoAddress => 'لا يوجد عنوان في الملف.';

  @override
  String get whTabProducts => 'المنتجات';

  @override
  String get whTabHistory => 'تاريخ المخزون';

  @override
  String get whColProduct => 'اسم المنتج';

  @override
  String get whColOnHand => 'كمية المخزون';

  @override
  String get whColCost => 'الشراء (بدون الضريبة)';

  @override
  String get whColSale => 'البيع (بدون الضريبة)';

  @override
  String get whProductsEmpty => 'لا توجد منتجات في هذا المستودع.';

  @override
  String get whColDate => 'التاريخ';

  @override
  String get whColMovement => 'الحركة';

  @override
  String get whColQuantity => 'الكمية';

  @override
  String get whColReference => 'Reference';

  @override
  String get whHistoryEmpty => 'لا توجد تحركات للأسهم حتى الآن.';

  @override
  String get trNew => 'نقل جديد';

  @override
  String get trNewTitle => 'نقل مستودع جديد';

  @override
  String get trEditTitle => 'تعديل نقل المستودع';

  @override
  String get trBack => 'العودة';

  @override
  String get trEdit => 'يحرر';

  @override
  String get trPrint => 'طباعة';

  @override
  String get trSaveNew => 'حفظ النقل';

  @override
  String get trSaveEdit => 'حفظ التغييرات';

  @override
  String get trApprovalsTitle => 'موافقات النقل';

  @override
  String get trFilterLabel => 'تصفية التحويلات حسب الحالة';

  @override
  String get trFilterAll => 'الكل';

  @override
  String get trEmpty => 'لا توجد تحويلات تطابق هذا الفلتر.';

  @override
  String get trColTitle => 'العنوان';

  @override
  String get trColStatus => 'الحالة';

  @override
  String get trFieldTitle => 'اسم النقل';

  @override
  String get trFieldIssueDate => 'تم الإنشاء بتاريخ';

  @override
  String get trFieldShipAt => 'يتم الشحن في';

  @override
  String get trStatusInProgress => 'قيد التقدم';

  @override
  String get trStatusChangesRequested => 'التغييرات المطلوبة';

  @override
  String get trStatusApproved => 'تمت الموافقة عليه';

  @override
  String get trStatusCompleted => 'Completed';

  @override
  String get trStatusRejected => 'Rejected';

  @override
  String get trApprove => 'موافقة';

  @override
  String get trRequestChanges => 'طلب التغييرات';

  @override
  String get trReject => 'Reject';

  @override
  String get trComplete => 'وضع علامة على أنه تم الشحن (مكتمل)';

  @override
  String get trCompleteHint =>
      'تمت الموافقة عليه. عندما تغادر البضائع المستودع المصدر، ضع علامة على اكتمال النقل لتحديث المخزون.';

  @override
  String get trNoteLabel => 'ملاحظة (مطلوب للتغيير أو الرفض)';

  @override
  String get trNoteRequiredChanges => 'وصف ما يحتاج إلى تصحيح.';

  @override
  String get trNoteRequiredReject => 'ذكر سبب رفض التحويل.';

  @override
  String get trLastNote => 'الملاحظة الأخيرة';

  @override
  String get trResubmitHint => 'تعديل النقل وحفظه لإعادته للموافقة عليه.';

  @override
  String get trEventsHeading => 'التاريخ';

  @override
  String get trEventCreated => 'مخلوق';

  @override
  String get trEventUpdated => 'تم التعديل';

  @override
  String get trEventResubmitted => 'أعيد التقديم للموافقة';

  @override
  String get trEventApproved => 'تمت الموافقة عليه';

  @override
  String get trEventChangesRequested => 'التغييرات المطلوبة';

  @override
  String get trEventRejected => 'Rejected';

  @override
  String get trEventCompleted => 'اكتمل (تم نقل المخزون)';

  @override
  String get trSlipTitle => 'قسيمة نقل المستودع';

  @override
  String get trApprovedBy => 'تمت الموافقة عليه';

  @override
  String get navDeliveryApprovals => 'موافقات التسليم';

  @override
  String get whFieldCode => 'رمز المستودع';

  @override
  String get whFieldCodeHint =>
      'رمز فريد قصير، على سبيل المثال WH-001. اتركه فارغًا لإنشاء واحد.';

  @override
  String get whFieldType => 'نوع المستودع';

  @override
  String get whFieldContactName => 'شخص الاتصال';

  @override
  String get whFieldContactPhone => 'هاتف الاتصال';

  @override
  String get whFieldNegative =>
      'السماح للمخزون بأن يصبح سلبيًا (لا يتم حظر الشحنات)';

  @override
  String get whNegativeAllowed => 'المخزون السالب مسموح به';

  @override
  String get whTypeOwn => 'مستودع خاص';

  @override
  String get whTypeWarehouseOnly => 'مستودع فقط';

  @override
  String get whTypeThirdParty => 'طرف ثالث (3PL)';

  @override
  String get whTypeTransit => 'الترانزيت/الشحنة';

  @override
  String get dlApprovalsTitle => 'موافقات مذكرة التسليم';

  @override
  String get dlNewOut => 'مذكرة تسليم صادرة جديدة';

  @override
  String get dlNewIn => 'مذكرة تسليم واردة جديدة';

  @override
  String get dlColDirection => 'Direction';

  @override
  String get dlDirOut => 'المنتهية ولايته';

  @override
  String get dlDirIn => 'وارد';

  @override
  String get dlFormOut => 'مذكرة التسليم الصادرة';

  @override
  String get dlFormIn => 'مذكرة التسليم الواردة';

  @override
  String get dlSaveNew => 'حفظ مذكرة التسليم';

  @override
  String get dlSaveEdit => 'حفظ التغييرات';

  @override
  String get dlCompletedHint => 'اكتمل. تم تسجيل تحركات الأسهم.';

  @override
  String get dlCompleteHintOut =>
      'تمت الموافقة عليه. عندما تغادر البضائع المستودع، ضع علامة على الملاحظة مكتملة لتقليل المخزون.';

  @override
  String get dlCompleteHintIn =>
      'تمت الموافقة عليه. عند وصول البضائع، ضع علامة على الملاحظة المكتملة لإضافة المخزون.';

  @override
  String get dlCompleteOut => 'وضع علامة على أنه تم الشحن (مكتمل)';

  @override
  String get dlCompleteIn => 'وضع علامة كمستلم (مكتمل)';

  @override
  String get dlSlipTitle => 'مذكرة التسليم';

  @override
  String get dlSignSender => 'أرسلت بواسطة';

  @override
  String get dlSignReceiver => 'تم الاستلام بواسطة';

  @override
  String get navGroupExpenses => 'النفقات';

  @override
  String get navGroupCash => 'نقداً';

  @override
  String get navStockCount => 'عدد المخزون';

  @override
  String get navExpenses => 'النفقات';

  @override
  String get navSuppliers => 'الموردين';

  @override
  String get navEmployees => 'الموظفين';

  @override
  String get navExpenseReport => 'تقرير المصاريف';

  @override
  String get navPaymentReport => 'تقرير المدفوعات';

  @override
  String get navChecks => 'الشيكات';

  @override
  String get navCashBankReport => 'تقرير النقد والبنك';

  @override
  String get navCashFlow => 'تقرير التدفق النقدي';

  @override
  String get commonEdit => 'يحرر';

  @override
  String get supTitle => 'الموردين';

  @override
  String get supSearch => 'البحث عن الاسم أو الشركة أو رقم تعريف صاحب العمل';

  @override
  String get supEdit => 'تعديل المورد';

  @override
  String get supNew => 'مورد جديد';

  @override
  String get supName => 'اسم';

  @override
  String get supCompanyName => 'Company name';

  @override
  String get supType => 'Type';

  @override
  String get supTypeBusiness => 'الأعمال';

  @override
  String get supTypeIndividual => 'فردي';

  @override
  String get supEin => 'EIN';

  @override
  String get supSsn => 'رقم الضمان الاجتماعي';

  @override
  String get supEmail => 'بريد إلكتروني';

  @override
  String get supPhone => 'الهاتف';

  @override
  String get supFax => 'فاكس';

  @override
  String get supAddress => 'العنوان';

  @override
  String get supCity => 'المدينة';

  @override
  String get supState => 'الدولة';

  @override
  String get supZip => 'الرمز البريدي';

  @override
  String get supRouting => 'Routing number';

  @override
  String get supAccount => 'Account number';

  @override
  String get supCurrency => 'Currency';

  @override
  String get supPriceList => 'قائمة الأسعار';

  @override
  String get supPriceListBuy => 'شراء (شراء)';

  @override
  String get supPriceListSell => 'بيع (بيع)';

  @override
  String get supOpeningBalance => 'الرصيد الافتتاحي';

  @override
  String get supContacts => 'جهات الاتصال';

  @override
  String get supContactName => 'اسم جهة الاتصال';

  @override
  String get supAddContact => 'إضافة جهة اتصال';

  @override
  String get supEmpty => 'لا يوجد موردين بعد.';

  @override
  String get empTitle => 'الموظفين';

  @override
  String get empEdit => 'تحرير الموظف';

  @override
  String get empNew => 'موظف جديد';

  @override
  String get empFullName => 'الاسم الكامل';

  @override
  String get empEmail => 'بريد إلكتروني';

  @override
  String get empSsn => 'رقم الضمان الاجتماعي';

  @override
  String get empSsnHint => 'يتم تخزين آخر 4 أرقام فقط.';

  @override
  String get empRouting => 'Routing number';

  @override
  String get empAccount => 'Account number';

  @override
  String get empCategory => 'Category';

  @override
  String get empActive => 'نشيط';

  @override
  String get empInactive => 'غير نشط';

  @override
  String get empEmpty => 'لا يوجد موظفين بعد.';

  @override
  String get expTitle => 'النفقات';

  @override
  String get expNew => 'مصروف جديد';

  @override
  String get expEdit => 'تعديل النفقات';

  @override
  String get expFilter => 'التصفية حسب حالة الدفع';

  @override
  String get expFilterAll => 'الكل';

  @override
  String get expTitleField => 'العنوان';

  @override
  String get expSupplier => 'المورد';

  @override
  String get expEmployee => 'موظف (يدفع من الجيب)';

  @override
  String get expCategory => 'Category';

  @override
  String get expTags => 'العلامات';

  @override
  String get expDate => 'تاريخ النفقة';

  @override
  String get expDueDate => 'Due date';

  @override
  String get expTotalWithTax => 'الإجمالي (شامل الضريبة)';

  @override
  String get expTaxRate => 'نسبة ضريبة المبيعات %';

  @override
  String expPreview(String subtotal, String tax) {
    return 'المجموع الفرعي $subtotal · الضريبة $tax';
  }

  @override
  String get expPaymentStatus => 'حالة الدفع';

  @override
  String get expPayAccount => 'تدفع من الحساب';

  @override
  String get expPayMethod => 'الطريقة';

  @override
  String get expPayDate => 'تاريخ الدفع';

  @override
  String get expPayAmount => 'Amount';

  @override
  String get expRecordPayment => 'سجل الدفع';

  @override
  String get expNumber => 'لا.';

  @override
  String get expPayee => 'مورد/موظف';

  @override
  String get expStatus => 'الحالة';

  @override
  String get expTotal => 'الإجمالي';

  @override
  String get expOpen => 'المبلغ المفتوح';

  @override
  String get expSubtotal => 'المجموع الفرعي';

  @override
  String get expTax => 'ضريبة المبيعات';

  @override
  String get expPayments => 'Payments';

  @override
  String get expNoPayments => 'لا توجد مدفوعات بعد.';

  @override
  String get expEmpty => 'لا يوجد مصاريف في هذا المنظر.';

  @override
  String get expStatusUnpaid => 'للدفع';

  @override
  String get expStatusPaid => 'مدفوعة';

  @override
  String get expStatusEmployeePaid => 'يدفعها الموظف';

  @override
  String get chkTitle => 'الشيكات';

  @override
  String get chkDirection => 'Direction';

  @override
  String get chkDirReceived => 'تم الاستلام';

  @override
  String get chkDirIssued => 'صدر';

  @override
  String get chkNumber => 'تحقق من رقم.';

  @override
  String get chkBank => 'بنك';

  @override
  String get chkFrom => 'تم الاستلام من';

  @override
  String get chkTo => 'صدرت ل';

  @override
  String get chkAmount => 'Amount';

  @override
  String get chkDueDate => 'Due date';

  @override
  String get chkAccount => 'حساب';

  @override
  String get chkAdd => 'إضافة شيك';

  @override
  String get chkStatus => 'الحالة';

  @override
  String get chkActions => 'الإجراءات';

  @override
  String get chkClear => 'واضح';

  @override
  String get chkBounce => 'ارتد';

  @override
  String get chkChooseAccount => 'اختر الحساب النقدي الذي يتم تصفية الشيك فيه.';

  @override
  String get chkEmpty => 'لا توجد شيكات في هذا العرض.';

  @override
  String get chkStatusPending => 'Pending';

  @override
  String get chkStatusCleared => 'مسح';

  @override
  String get chkStatusBounced => 'ارتد';

  @override
  String get cashMovementsTitle => 'حركات النقد اليدوية';

  @override
  String get cashAccount => 'حساب';

  @override
  String get cashDirection => 'Direction';

  @override
  String get cashDirIn => 'في';

  @override
  String get cashDirOut => 'خارج';

  @override
  String get cashAmount => 'Amount';

  @override
  String get cashDate => 'التاريخ';

  @override
  String get cashDescription => 'الوصف';

  @override
  String get cashAddMovement => 'إضافة الحركة';

  @override
  String get cashNoMovements => 'لا توجد حركات لهذا الحساب.';

  @override
  String get rptExpenseTitle => 'تقرير المصاريف';

  @override
  String get rptPaymentTitle => 'تقرير المدفوعات';

  @override
  String get rptCashBankTitle => 'تقرير النقد والبنك';

  @override
  String get rptCashFlowTitle => 'توقعات التدفق النقدي';

  @override
  String get rptCashFlowMode => 'فترة التنبؤ';

  @override
  String get rptCategory => 'Category';

  @override
  String get rptCount => 'العد';

  @override
  String get rptPaid => 'مدفوعة';

  @override
  String get rptOpen => 'Open';

  @override
  String get rptTotal => 'الإجمالي';

  @override
  String get rptTotalPaid => 'الإجمالي المدفوع';

  @override
  String get rptMethod => 'الطريقة';

  @override
  String get rptInflow => 'تدفق';

  @override
  String get rptOutflow => 'التدفق';

  @override
  String get rptNet => 'نت';

  @override
  String get rptEmpty => 'لا توجد بيانات لهذه الفترة.';

  @override
  String get rptTodayBalance => 'الرصيد اليوم';

  @override
  String get rptOverdueReceipts => 'الإيصالات المتأخرة';

  @override
  String get rptOverduePayments => 'المدفوعات المتأخرة';

  @override
  String get rptTwelveWeeks => '12 أسبوع';

  @override
  String get rptTwelveMonths => '12 شهرًا';

  @override
  String get rptPeriod => 'الفترة';

  @override
  String get rptReceipts => 'الإيصالات';

  @override
  String get rptPayments => 'Payments';

  @override
  String get rptClosing => 'الرصيد الختامي';

  @override
  String get scTitle => 'عدد المخزون';

  @override
  String get scWarehouse => 'مستودع';

  @override
  String get scNote => 'عدد الملاحظات (اختياري)';

  @override
  String get scSave => 'عدد الحفظ';

  @override
  String get scSystem => 'كمية النظام';

  @override
  String get scCounted => 'الكمية المحسوبة';

  @override
  String get scDifference => 'الفرق';

  @override
  String get scEmpty => 'لا توجد منتجات متعقبة.';

  @override
  String scSaved(String lines, String net) {
    return 'العدد المحفوظ: $lines السطر (الخطوط) المعدلة، صافي التغيير $net.';
  }

  @override
  String get pdOpen => 'تفاصيل';

  @override
  String get pdTabStock => 'تاريخ المخزون';

  @override
  String get pdTabPrices => 'تاريخ الأسعار';

  @override
  String get pdTabSales => 'Sales';

  @override
  String get pdTabPurchases => 'المشتريات';

  @override
  String get pdWhen => 'التاريخ';

  @override
  String get pdWarehouse => 'مستودع';

  @override
  String get pdType => 'Type';

  @override
  String get pdQuantity => 'الكمية';

  @override
  String get pdReference => 'Reference';

  @override
  String get pdBy => 'بواسطة';

  @override
  String get pdInvoice => 'فاتورة';

  @override
  String get pdUnitPrice => 'سعر الوحدة';

  @override
  String get pdAmount => 'Amount';

  @override
  String get pdDeliveryNote => 'مذكرة التسليم';

  @override
  String get pdCounterparty => 'الطرف المقابل';

  @override
  String get pdEmpty => 'لا يوجد تاريخ بعد.';

  @override
  String get quoteFormUsdPerUnit => 'دولار أمريكي لكل وحدة واحدة';

  @override
  String get authEmailInvalid =>
      'أدخل عنوان بريد إلكترونياً صالحاً، مثل name@example.com.';

  @override
  String get authNameShort => 'استخدم حرفين على الأقل.';

  @override
  String get authPhoneInvalid => 'أدخل رقم جوال أمريكياً صالحاً من 10 أرقام.';

  @override
  String get authPasswordRules =>
      'يجب أن تحتوي كلمة المرور على 8 أحرف على الأقل، وحرف كبير، وحرف صغير، ورقم.';

  @override
  String get authRuleLength => '8 أحرف على الأقل';

  @override
  String get authRuleUpper => 'حرف كبير واحد';

  @override
  String get authRuleLower => 'حرف صغير واحد';

  @override
  String get authRuleDigit => 'رقم واحد';

  @override
  String get authVerifyTitle => 'تحقق من بيانات الاتصال';

  @override
  String get authVerifySub =>
      'نرسل رمزاً من 6 أرقام إلى بريدك الإلكتروني وجوالك. أدخل كل رمز للمتابعة.';

  @override
  String get authVerifyEmailLabel => 'البريد الإلكتروني';

  @override
  String get authVerifySmsLabel => 'الجوال';

  @override
  String get authVerifySendEmail => 'إرسال الرمز عبر البريد';

  @override
  String get authVerifySendSms => 'إرسال الرمز عبر الرسائل';

  @override
  String get authVerifyResend => 'إرسال رمز جديد';

  @override
  String get authVerifyCode => 'رمز من 6 أرقام';

  @override
  String get authVerifyConfirm => 'تحقق';

  @override
  String get authVerifySent => 'تم إرسال الرمز. تنتهي صلاحيته خلال 10 دقائق.';

  @override
  String get authVerifyNotDelivered =>
      'تعذر إرسال الرمز الآن. حاول مرة أخرى بعد دقائق.';

  @override
  String get authVerifyWrongCode =>
      'الرمز غير صحيح أو انتهت صلاحيته. اطلب رمزاً جديداً.';

  @override
  String get authVerifyDone => 'تم التحقق';

  @override
  String get authVerifyContinue => 'متابعة';

  @override
  String get authVerifyNeedBoth => 'تحقق من بريدك الإلكتروني وجوالك للمتابعة.';

  @override
  String get authEmailTaken =>
      'يوجد حساب بهذا البريد الإلكتروني بالفعل. سجّل الدخول بدلاً من ذلك.';

  @override
  String get authMobileTaken =>
      'يوجد حساب بهذا الرقم بالفعل. سجّل الدخول بدلاً من ذلك.';

  @override
  String get authCheckFailed => 'تعذر التحقق الآن. غادر الحقل وحاول مرة أخرى.';

  @override
  String get authRuleMatch => 'كلمتا المرور متطابقتان';

  @override
  String get gsAgreeAccuracyText =>
      'أشهد بأن معلومات الشركة التي أدخلتها دقيقة وأنني مخوّل بالتصرف نيابة عن هذه المؤسسة.';

  @override
  String get gsAgreeCommLink => 'موافقة الاتصالات الإلكترونية';

  @override
  String get gsAgreeCommText =>
      'أوافق على تلقي إشعارات البريد الإلكتروني والرسائل النصية والإشعارات داخل التطبيق من Ayanlab بشأن حسابي وملفاتي الضريبية.';

  @override
  String get gsAgreeEsignLink => 'موافقة التوقيع الإلكتروني';

  @override
  String get gsAgreeEsignText =>
      'أوافق على تلقي السجلات وتوقيعها إلكترونيًا كما هو موضح في موافقة E-Sign.';

  @override
  String get gsAgreementsSub =>
      'اقرأ كل مستند وضع علامة عليه للمتابعة. يفتح الزر عند تحديد الخمسة جميعًا.';

  @override
  String get gsAgreementsTitle => 'خطوة أخيرة';

  @override
  String get gsAgreePrivacyLink => 'إشعار الخصوصية';

  @override
  String get gsAgreePrivacyText =>
      'قرأت إشعار الخصوصية وأوافق على معالجة معلوماتي الشخصية ومشاركتها كما هو موضح فيه.';

  @override
  String get gsAgreeTermsLink => 'شروط الخدمة';

  @override
  String get gsAgreeTermsText => 'قرأت شروط الخدمة وأوافق عليها.';

  @override
  String get gsBack => 'رجوع';

  @override
  String get gsCheckApproval => 'تمت الموافقة على المؤسسة';

  @override
  String get gsCheckCompany => 'تم حفظ بيانات الشركة';

  @override
  String get gsCheckDocuments => 'تم رفع المستندات المطلوبة';

  @override
  String get gsCheckEmail => 'تم تأكيد البريد الإلكتروني';

  @override
  String get gsCheckMobile => 'تم تأكيد الجوال';

  @override
  String get gsCompanySub =>
      'أدخل بيانات نشاطك التجاري القانونية كما تظهر في ملفات مصلحة الضرائب الأمريكية والولاية.';

  @override
  String get gsCompanyTitle => 'معلومات الشركة';

  @override
  String get gsContinue => 'متابعة';

  @override
  String get gsDocOptional => 'اختياري';

  @override
  String get gsDocRequired => 'مطلوب';

  @override
  String get gsDocsWebOnly => 'ترفع المستندات على تطبيق الويب حاليًا.';

  @override
  String get gsDocumentsNeedCompany => 'احفظ معلومات شركتك أولاً.';

  @override
  String get gsDocumentsSub =>
      'ارفع المستندات المطلوبة على تطبيق الويب، ثم أرسل المؤسسة للمراجعة.';

  @override
  String get gsDocumentsTitle => 'المستندات والموافقة';

  @override
  String get gsEinLocked => 'لا يمكن تغيير رقم EIN بعد الموافقة.';

  @override
  String get gsEntityCCorporation => 'شركة C';

  @override
  String get gsEntityLLC => 'شركة ذات مسؤولية محدودة (LLC)';

  @override
  String get gsEntityNonprofit => 'منظمة غير ربحية';

  @override
  String get gsEntityPartnership => 'شركة تضامن';

  @override
  String get gsEntitySCorporation => 'شركة S';

  @override
  String get gsEntitySoleProprietorship => 'منشأة فردية';

  @override
  String get gsErrEin => 'أدخل رقم EIN المكون من 9 أرقام، مثل 12-3456789.';

  @override
  String get gsErrEmail => 'أدخل عنوان بريد إلكتروني صالحًا.';

  @override
  String gsErrLength(int min, int max) {
    return 'أدخل من $min إلى $max حرفًا.';
  }

  @override
  String get gsErrPercent => 'أدخل عددًا صحيحًا من 1 إلى 100.';

  @override
  String get gsErrPhone => 'أدخل رقم هاتف أمريكي صالحًا من 10 أرقام.';

  @override
  String get gsErrRequired => 'هذا الحقل مطلوب.';

  @override
  String get gsErrUrl => 'ابدأ بـ http:// أو https://';

  @override
  String get gsErrZip => 'أدخل رمزًا بريديًا من 5 أرقام أو ZIP+4.';

  @override
  String get gsFAddress1 => 'عنوان الشارع';

  @override
  String get gsFAddress2 => 'الشقة / الوحدة (اختياري)';

  @override
  String get gsFBusinessEmail => 'بريد النشاط (اختياري)';

  @override
  String get gsFCity => 'المدينة';

  @override
  String get gsFDba => 'الاسم التجاري (اختياري)';

  @override
  String get gsFEin => 'رقم EIN (رقم هوية صاحب العمل)';

  @override
  String get gsFEntityType => 'نوع الكيان';

  @override
  String get gsFIndustry => 'القطاع (اختياري)';

  @override
  String get gsFLegalName => 'الاسم القانوني للنشاط';

  @override
  String get gsFOwnerName => 'الاسم الكامل';

  @override
  String get gsFOwnerPercent => 'نسبة الملكية';

  @override
  String get gsFOwnerTitle =>
      'المسمى الوظيفي (مثل المالك أو الرئيس التنفيذي أو العضو المدير)';

  @override
  String get gsFPhone => 'هاتف النشاط (الولايات المتحدة)';

  @override
  String get gsFState => 'الولاية';

  @override
  String get gsFStateFormed => 'ولاية التأسيس';

  @override
  String get gsFWebsite => 'الموقع الإلكتروني (اختياري)';

  @override
  String get gsFZip => 'الرمز البريدي';

  @override
  String get gsHomeOpening =>
      'تمت الموافقة على كل شيء. تفتح مساحة العمل عند تشغيل التطبيق مرة أخرى.';

  @override
  String get gsHomeSub =>
      'أكمل هذه الخطوات. تفتح الصفحات الأخرى عند إتمامها جميعًا.';

  @override
  String gsHomeTitle(String name) {
    return 'مرحبًا، $name';
  }

  @override
  String get gsHomeWaiting =>
      'مؤسستك بانتظار الموافقة. ستحصل على الوصول فور الموافقة عليها.';

  @override
  String get gsLockedHint =>
      'يفتح بعد تأكيد بريدك الإلكتروني وجوالك وشركتك والموافقة عليها';

  @override
  String get gsNavCompany => 'الشركة';

  @override
  String get gsNavDocuments => 'المستندات والموافقة';

  @override
  String get gsNavHome => 'الانتقال إلى البداية';

  @override
  String get gsNavProfile => 'الملف الشخصي';

  @override
  String get gsNavVerifyEmail => 'تأكيد البريد الإلكتروني';

  @override
  String get gsNavVerifyMobile => 'تأكيد الجوال';

  @override
  String get gsNo => 'لا';

  @override
  String get gsOpen => 'فتح';

  @override
  String get gsProfileName => 'الاسم';

  @override
  String get gsProfileOrg => 'المؤسسة';

  @override
  String get gsProfileSub => 'بيانات حسابك وحالة التحقق.';

  @override
  String get gsProfileTitle => 'الملف الشخصي';

  @override
  String gsReviewStatus(String status) {
    return 'حالة المراجعة: $status';
  }

  @override
  String get gsSaveContinue => 'احفظ وتابع';

  @override
  String get gsSectionAddress => 'عنوان النشاط';

  @override
  String get gsSectionContact => 'التواصل';

  @override
  String get gsSectionOwner => 'المالك أو المفوض بالتوقيع';

  @override
  String get gsStepAgreements => '3. الاتفاقيات';

  @override
  String get gsStepCompany => '2. الشركة';

  @override
  String get gsSubmitReview => 'إرسال للمراجعة';

  @override
  String get gsVerifyEmailLabel => 'البريد الإلكتروني';

  @override
  String get gsVerifyEmailSub =>
      'أدخل الرمز المكون من 6 أرقام الذي أرسلناه إلى بريدك الإلكتروني.';

  @override
  String get gsVerifyMobileLabel => 'الجوال';

  @override
  String get gsVerifyMobileSub =>
      'أدخل الرمز المكون من 6 أرقام الذي أرسلناه إلى هاتفك المحمول.';

  @override
  String get gsYes => 'نعم';

  @override
  String get authEmailLabel => 'البريد الإلكتروني';

  @override
  String get gsStepOrg => '1. المؤسسة';

  @override
  String get gsOrgTitle => 'اختر مؤسستك';

  @override
  String get gsOrgSub =>
      'انضم إلى شركة تستخدم Ayanlab بالفعل، أو أنشئ مؤسسة جديدة. يحتاج الانضمام إلى موافقة المسؤول.';

  @override
  String get gsOrgJoinTitle => 'الانضمام إلى مؤسسة موجودة';

  @override
  String get gsOrgSearchHint => 'اسم المؤسسة أو رمزها';

  @override
  String get gsOrgSearch => 'بحث';

  @override
  String get gsOrgNone => 'لا توجد مؤسسة معتمدة تطابق بحثك.';

  @override
  String get gsOrgRequest => 'طلب الانضمام';

  @override
  String get gsOrgCreateTitle => 'إنشاء مؤسسة جديدة';

  @override
  String get gsOrgCreateSub =>
      'تصبح مسؤول المؤسسة. بعد ذلك تدخل تفاصيل الشركة.';

  @override
  String get gsOrgCreateButton => 'إنشاء مؤسسة';

  @override
  String gsJoinedPending(String name) {
    return 'تم إرسال طلبك للانضمام إلى $name. يفتح الوصول بعد أن يوافق المسؤول عليه.';
  }

  @override
  String get gsCompanyJoinedNote =>
      'مسؤول مؤسستك فقط يستطيع تعديل تفاصيل شركتها.';

  @override
  String get gsCompanyEditSub =>
      'حدّث تفاصيل نشاطك التجاري القانونية. تُتحقق التغييرات وفق قواعد المنصة.';

  @override
  String get gsSaveChanges => 'حفظ التغييرات';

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
