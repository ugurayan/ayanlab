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
}
