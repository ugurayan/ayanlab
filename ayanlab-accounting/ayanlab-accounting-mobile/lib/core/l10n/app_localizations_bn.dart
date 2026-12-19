// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appName => 'আয়নল্যাব অ্যাকাউন্টিং';

  @override
  String get appTagline => 'ছোট মার্কিন ব্যবসার জন্য বিক্রয় কর';

  @override
  String get commonLanguage => 'Language';

  @override
  String get commonUnexpectedError => 'কিছু ভুল হয়েছে। আবার চেষ্টা করুন.';

  @override
  String get commonSave => 'সংরক্ষণ করুন';

  @override
  String get commonCancel => 'বাতিল করুন';

  @override
  String get commonRemove => 'Remove';

  @override
  String get commonAdd => 'যোগ করুন';

  @override
  String get commonSelect => 'Select';

  @override
  String get commonYes => 'হ্যাঁ';

  @override
  String get commonNo => 'না';

  @override
  String get commonNone => '—';

  @override
  String get commonOnFile => 'ফাইলে';

  @override
  String get navDashboard => 'ড্যাশবোর্ড';

  @override
  String get navInvoices => 'চালান';

  @override
  String get navCustomers => 'গ্রাহক';

  @override
  String get navProducts => 'পণ্য';

  @override
  String get navReports => 'বিক্রয় কর';

  @override
  String get navSettings => 'সেটিংস';

  @override
  String get dashboardTitle => 'ড্যাশবোর্ড';

  @override
  String get dashboardOpenReceivable => 'খোলা প্রাপ্য';

  @override
  String get dashboardOpenInvoices => 'অপেইড ইনভয়েস';

  @override
  String get dashboardTaxCollected => 'ট্যাক্স সংগৃহীত (সমস্ত চালান)';

  @override
  String get statusDraft => 'খসড়া';

  @override
  String get statusSent => 'Sent';

  @override
  String get statusPartiallyPaid => 'আংশিক অর্থ প্রদান';

  @override
  String get statusPaid => 'প্রদেয়';

  @override
  String get statusVoid => 'শূন্য';

  @override
  String get invoicesTitle => 'চালান';

  @override
  String get invoicesNew => 'নতুন চালান';

  @override
  String get invoicesColNumber => 'না।';

  @override
  String get invoicesColDate => 'তারিখ';

  @override
  String get invoicesColState => 'রাজ্য';

  @override
  String get invoicesColStatus => 'স্ট্যাটাস';

  @override
  String get invoicesColTax => 'ট্যাক্স';

  @override
  String get invoicesColTotal => 'মোট';

  @override
  String get invoicesColBalance => 'ব্যালেন্স';

  @override
  String get invoicesEmpty => 'এখনও কোন চালান নেই।';

  @override
  String get invoicesSend => 'Send';

  @override
  String get invoicesRecordPayment => 'পেমেন্ট রেকর্ড করুন';

  @override
  String get invoicesPaymentAmountPrompt => 'প্রদানের পরিমাণ';

  @override
  String get invoiceFormTitle => 'নতুন চালান';

  @override
  String get invoiceFormCustomer => 'গ্রাহক';

  @override
  String get invoiceFormIssueDate => 'চালানের তারিখ';

  @override
  String get invoiceFormColProduct => 'পণ্য';

  @override
  String get invoiceFormColDescription => 'বর্ণনা';

  @override
  String get invoiceFormColQty => 'পরিমাণ';

  @override
  String get invoiceFormColUnitPrice => 'ইউনিট মূল্য';

  @override
  String get invoiceFormColTaxable => 'করযোগ্য';

  @override
  String get invoiceFormAddLine => 'লাইন যোগ করুন';

  @override
  String get invoiceFormRemoveLine => 'Remove';

  @override
  String get invoiceFormSubtotal => 'সাবটোটাল';

  @override
  String get invoiceFormStateTax => 'রাষ্ট্রীয় কর';

  @override
  String get invoiceFormLocalTax => 'স্থানীয় কর';

  @override
  String get invoiceFormTotal => 'মোট';

  @override
  String get invoiceFormTaxHint =>
      'ট্যাক্স গণনা করার জন্য একজন গ্রাহক নির্বাচন করুন।';

  @override
  String get invoiceFormSaveDraft => 'ড্রাফ্ট হিসাবে সংরক্ষণ করুন';

  @override
  String get invoiceFormDiscard => 'বাতিল করুন';

  @override
  String get customersTitle => 'গ্রাহক';

  @override
  String get customersAdd => 'গ্রাহক যোগ করুন';

  @override
  String get customersFieldName => 'নাম';

  @override
  String get customersFieldEmail => 'ইমেইল';

  @override
  String get customersFieldShipState => 'শিপিং অবস্থা';

  @override
  String get customersFieldShipCity => 'শিপিং শহর';

  @override
  String get customersFieldShipZip => 'জিপ কোড';

  @override
  String get customersFieldExemption => 'অব্যাহতি শংসাপত্র';

  @override
  String get customersColName => 'নাম';

  @override
  String get customersColEmail => 'ইমেইল';

  @override
  String get customersColShipState => 'শিপিং অবস্থা';

  @override
  String get customersColExempt => 'মুক্ত';

  @override
  String get productsTitle => 'পণ্য';

  @override
  String get productsAdd => 'পণ্য যোগ করুন';

  @override
  String get productsFieldName => 'নাম';

  @override
  String get productsFieldUnitPrice => 'ইউনিট মূল্য';

  @override
  String get productsFieldTaxable => 'করযোগ্য';

  @override
  String get productsColName => 'নাম';

  @override
  String get productsColUnitPrice => 'ইউনিট মূল্য';

  @override
  String get productsColTaxable => 'করযোগ্য';

  @override
  String get reportsTitle => 'সেলস ট্যাক্স রিপোর্ট';

  @override
  String get reportsFrom => 'From';

  @override
  String get reportsTo => 'To';

  @override
  String get reportsRun => 'প্রতিবেদন পান';

  @override
  String get reportsColState => 'রাজ্য';

  @override
  String get reportsColInvoices => 'চালান';

  @override
  String get reportsColSales => 'Sales';

  @override
  String get reportsColStateTax => 'রাষ্ট্রীয় কর';

  @override
  String get reportsColLocalTax => 'স্থানীয় কর';

  @override
  String get reportsColTotalTax => 'মোট ট্যাক্স';

  @override
  String get reportsEmpty => 'এই সময়ের জন্য কোন ডেটা নেই।';

  @override
  String get settingsTitle => 'ব্যবসা সেটিংস';

  @override
  String get settingsNote =>
      'যে রাজ্যে আপনাকে বিক্রয় কর সংগ্রহ করতে হবে সেগুলি বেছে নিন।';

  @override
  String get settingsFieldName => 'ব্যবসার নাম';

  @override
  String get settingsFieldState => 'হোম স্টেট (2 অক্ষর)';

  @override
  String get settingsFieldNexus => 'সেলস ট্যাক্স স্টেট (কমা আলাদা)';

  @override
  String settingsSaved(String name, String nexus, String state) {
    return 'সংরক্ষিত: $name · $state · বিক্রয় করের অবস্থা: $nexus';
  }

  @override
  String get invoiceFormProductOptional => 'পণ্য (ঐচ্ছিক)';

  @override
  String get invoiceFormSaving => 'সংরক্ষণ করা হচ্ছে...';

  @override
  String mobilePaymentRecorded(String amount, String number) {
    return '$number: $amount সংগৃহীত';
  }

  @override
  String mobileLoadFailed(String error) {
    return 'লোড করা যায়নি: $error';
  }

  @override
  String mobileInvoiceSubtitle(String date, String state, String tax) {
    return '$date · $state · ট্যাক্স $tax';
  }

  @override
  String get dashboardPanelReceivables => 'প্রাপ্য';

  @override
  String get dashboardPanelTax => 'বিক্রয় কর';

  @override
  String get dashboardGaugeCollected => 'সংগৃহীত';

  @override
  String get dashboardGaugeOverdue => 'Overdue';

  @override
  String get dashboardStatUnpaid => 'অপেইড ব্যালেন্স';

  @override
  String get dashboardStatOverdue => 'অত্যধিক ব্যালেন্স';

  @override
  String get dashboardStatInvoices => 'ইনভয়েস জারি করা হয়েছে';

  @override
  String get dashboardStatTax => 'ইস্যু করা চালানের উপর ট্যাক্স';

  @override
  String get dashboardPanelCollections => 'প্রত্যাশিত সংগ্রহ';

  @override
  String get dashboardPanelMonthly => 'ইনভয়েস করা বনাম সংগৃহীত';

  @override
  String get dashboardPanelTaxStates => 'রাজ্য অনুসারে বিক্রয় কর';

  @override
  String get dashboardKpiOverdue => 'Overdue';

  @override
  String get dashboardKpiCollected => 'সংগৃহীত';

  @override
  String get dashboardKpiUnpaid => 'অপেইড';

  @override
  String get dashboardChartWeekTitle =>
      'পরবর্তী 12 সপ্তাহ, নির্ধারিত তারিখ অনুসারে';

  @override
  String get dashboardChartOverdueBucket => 'Overdue';

  @override
  String get dashboardLegendInvoiced => 'ইনভয়েস করা হয়েছে';

  @override
  String get dashboardLegendCollected => 'সংগৃহীত';

  @override
  String get dashboardLegendExpected => 'প্রত্যাশিত';

  @override
  String get dashboardNoData => 'এখনও কোন ডেটা নেই।';

  @override
  String get dashboardStateUnknown => 'কোন রাজ্য নেই';

  @override
  String get settingsAccountTitle => 'হিসাব';

  @override
  String get settingsAccountNote =>
      'ওয়ার্কস্পেস প্রোফাইল। সাইন-ইন এখনও সংযুক্ত নয়৷';

  @override
  String get settingsBusinessTitle => 'ব্যবসার বিশদ বিবরণ';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsOpen => 'খোলা বিজ্ঞপ্তি';

  @override
  String get notificationsEmpty => 'কোন ওভারডিউ ইনভয়েস নেই।';

  @override
  String notificationsOverdue(String amount, String number) {
    return '$number ওভারডিউ: $amount বকেয়া';
  }

  @override
  String get navStockGroup => 'স্টক';

  @override
  String get navWarehouses => 'গুদাম';

  @override
  String get navTransfers => 'ট্রান্সফার';

  @override
  String get navDeliveriesOut => 'আউটগোয়িং ডেলিভারি';

  @override
  String get navDeliveriesIn => 'আগত ডেলিভারি';

  @override
  String get navPriceLists => 'মূল্য তালিকা';

  @override
  String get navMovements => 'স্টক ইতিহাস';

  @override
  String get navStockReport => 'স্টক রিপোর্ট';

  @override
  String get stockProductsTitle => 'পণ্য ও সেবা';

  @override
  String get stockWarehousesTitle => 'গুদাম';

  @override
  String get stockTransfersTitle => 'গুদাম স্থানান্তর';

  @override
  String get stockDeliveriesOutTitle => 'আউটগোয়িং ডেলিভারি নোট';

  @override
  String get stockDeliveriesInTitle => 'আগত ডেলিভারি নোট';

  @override
  String get stockPriceListsTitle => 'মূল্য তালিকা';

  @override
  String get stockHistoryTitle => 'স্টক ইতিহাস';

  @override
  String get stockReportTitle => 'হাতে স্টক';

  @override
  String get stockHistoryEmpty => 'এখনও কোন স্টক মুভমেন্ট নেই।';

  @override
  String get stockFieldSku => 'SKU';

  @override
  String get stockFieldBarcode => 'বারকোড';

  @override
  String get stockFieldCategory => 'Category';

  @override
  String get stockFieldUnit => 'পরিমাপের একক';

  @override
  String get stockFieldPurchasePrice => 'ক্রয় মূল্য';

  @override
  String get stockFieldTrack => 'ট্র্যাক স্টক';

  @override
  String get stockFieldOpeningStock => 'খোলার স্টক';

  @override
  String get stockFieldOpeningWarehouse => 'স্টক গুদাম খোলা';

  @override
  String get stockFieldCritical => 'সমালোচনামূলক স্টক স্তর';

  @override
  String get stockFieldCriticalAlert => 'স্টক কম থাকলে সতর্ক করুন';

  @override
  String get stockChooseWarehouse => 'গুদাম বেছে নিন';

  @override
  String get stockChooseCustomer => 'গ্রাহক চয়ন করুন';

  @override
  String get stockChooseProduct => 'পণ্য নির্বাচন করুন';

  @override
  String get stockAddWarehouse => 'গুদাম যোগ করুন';

  @override
  String get stockFieldWarehouseName => 'গুদামের নাম\nগুদাম থেকে ⟦5⟧';

  @override
  String get stockFieldAddress => 'ঠিকানা';

  @override
  String get stockFieldState => 'রাজ্য';

  @override
  String get stockFieldFromWarehouse => 'গুদাম থেকে';

  @override
  String get stockFieldToWarehouse => 'গুদামে';

  @override
  String get stockFieldDeliveredBy => 'দ্বারা বিতরণ করা হয়েছে';

  @override
  String get stockFieldReceivedBy => 'দ্বারা গৃহীত';

  @override
  String get stockFieldIssueDate => 'তারিখ';

  @override
  String get stockCreateTransfer =>
      'স্থানান্তর তৈরি করুন\nগুদাম থেকে ⟦10⟧ জাহাজ';

  @override
  String get stockFieldShipFrom => 'গুদাম থেকে জাহাজ';

  @override
  String get stockFieldReceiveInto => 'গুদামে রিসিভ করুন';

  @override
  String get stockFieldCustomer => 'গ্রাহক';

  @override
  String get stockFieldCounterpartyOut => 'গ্রাহকের নাম';

  @override
  String get stockFieldCounterpartyIn => 'সরবরাহকারীর নাম';

  @override
  String get stockFieldTitle => 'শিরোনাম';

  @override
  String get stockFieldShipAddress => 'শিপিং ঠিকানা';

  @override
  String get stockFieldCity => 'শহর';

  @override
  String get stockFieldZip => 'জিপ কোড';

  @override
  String get stockFieldDeliveryMethod => 'শিপিং পদ্ধতি';

  @override
  String get stockMethodCarrier => 'ক্যারিয়ার';

  @override
  String get stockMethodCourier => 'কুরিয়ার';

  @override
  String get stockFieldDriver => 'ড্রাইভারের নাম';

  @override
  String get stockFieldVehiclePlate => 'যানবাহনের প্লেট';

  @override
  String get stockCreateDeliveryOut => 'আউটগোয়িং ডেলিভারি নোট তৈরি করুন';

  @override
  String get stockCreateDeliveryIn => 'আগত ডেলিভারি নোট তৈরি করুন';

  @override
  String get stockFieldListName => 'মূল্য তালিকার নাম';

  @override
  String get stockFieldScope => 'ছাড় প্রযোজ্য';

  @override
  String get stockScopeAll => 'সমস্ত পণ্য';

  @override
  String get stockScopeCategory => 'A বিভাগ';

  @override
  String get stockScopeSelected => 'নির্বাচিত পণ্য';

  @override
  String get stockFieldBulkDiscount => 'ছাড় %';

  @override
  String get stockColSelect => 'Select';

  @override
  String get stockColDiscount => 'ছাড় %';

  @override
  String get stockColNewPrice => 'নতুন দাম';

  @override
  String get stockCreatePriceList => 'মূল্য তালিকা তৈরি করুন';

  @override
  String get stockColProduct => 'পণ্য';

  @override
  String get stockColQuantity => 'পরিমাণ';

  @override
  String get stockAddLine => 'লাইন যোগ করুন';

  @override
  String get stockColNumber => 'সংখ্যা';

  @override
  String get stockColDate => 'তারিখ';

  @override
  String get stockColFrom => 'From';

  @override
  String get stockColTo => 'To';

  @override
  String get stockColMovement => 'চলাচল';

  @override
  String get stockColWarehouse => 'গুদাম';

  @override
  String get stockColCounterparty => 'গ্রাহক / সরবরাহকারী';

  @override
  String get stockColSku => 'SKU';

  @override
  String get stockColProductCode => 'পণ্য';

  @override
  String get stockColOnHand => 'হাতে';

  @override
  String get stockColCostValue => 'মূল্য';

  @override
  String get stockColSaleValue => 'বিক্রয় মূল্য';

  @override
  String get stockColProfit => 'সম্ভাব্য লাভ';

  @override
  String get stockTotalSaleValue => 'আনুমানিক বিক্রয় মূল্য';

  @override
  String get stockTotalCostValue => 'আনুমানিক খরচ মান';

  @override
  String get stockTotalProfit => 'সম্ভাব্য লাভ';

  @override
  String get stockUnitEach => 'প্রতিটি';

  @override
  String get stockUnitBox => 'বক্স';

  @override
  String get stockUnitPair => 'জোড়া';

  @override
  String get stockUnitPound => 'পাউন্ড';

  @override
  String get stockUnitKilogram => 'কিলোগ্রাম';

  @override
  String get stockUnitLiter => 'লিটার';

  @override
  String get stockUnitHour => 'ঘন্টা';

  @override
  String get stockTypeOpening => 'খোলার স্টক';

  @override
  String get stockTypeDeliveryOut => 'আউটগোয়িং ডেলিভারি';

  @override
  String get stockTypeDeliveryIn => 'আগত ডেলিভারি';

  @override
  String get stockTypeTransferOut => 'ট্রান্সফার আউট';

  @override
  String get stockTypeTransferIn => 'ট্রান্সফার ইন';

  @override
  String get navCash => 'নগদ ও ব্যাঙ্ক';

  @override
  String get navTemplates => 'টেমপ্লেট';

  @override
  String get cashTitle => 'নগদ ও ব্যাঙ্ক';

  @override
  String get cashReportTitle => 'নগদ/ব্যাঙ্ক রিপোর্ট';

  @override
  String get cashAccountsTitle => 'অ্যাকাউন্ট';

  @override
  String get cashPeriodDay => 'দিন';

  @override
  String get cashPeriodWeek => 'সপ্তাহ';

  @override
  String get cashPeriodMonth => 'মাস';

  @override
  String get cashPeriodYear => 'বছর';

  @override
  String get cashTotalInflow => 'মোট ক্যাশ ইন';

  @override
  String get cashTotalBalance => 'মোট ব্যালেন্স';

  @override
  String get cashColName => 'হিসাব';

  @override
  String get cashColType => 'প্রকার';

  @override
  String get cashColInflow => 'ক্যাশ ইন';

  @override
  String get cashColBalance => 'ব্যালেন্স';

  @override
  String get cashReportEmpty => 'এখনও কোনো অ্যাকাউন্ট নেই৷';

  @override
  String get cashTypeCash => 'নগদ';

  @override
  String get cashTypeBank => 'ব্যাংক';

  @override
  String get cashFieldName => 'অ্যাকাউন্টের নাম';

  @override
  String get cashFieldType => 'প্রকার';

  @override
  String get cashFieldCurrency => 'Currency';

  @override
  String get cashFieldOpeningBalance => 'ওপেনিং ব্যালেন্স';

  @override
  String get cashFieldOpeningDate => 'খোলার তারিখ';

  @override
  String get cashAdd => 'অ্যাকাউন্ট সংরক্ষণ করুন';

  @override
  String get cashColCurrency => 'Currency';

  @override
  String get cashColOpening => 'ওপেনিং ব্যালেন্স';

  @override
  String get cashColOpeningDate => 'খোলার তারিখ';

  @override
  String get cashColActive => 'সক্রিয়';

  @override
  String get cashDeactivate => 'নিষ্ক্রিয় করুন';

  @override
  String get cashActivate => 'সক্রিয় করুন';

  @override
  String get cashEmpty => 'এখনও কোনো অ্যাকাউন্ট নেই৷';

  @override
  String get templatesTitle => 'নথি টেমপ্লেট';

  @override
  String get templatesTypeInvoice => 'চালান টেমপ্লেট';

  @override
  String get templatesTypeQuote => 'উদ্ধৃতি টেমপ্লেট';

  @override
  String get templatesFieldName => 'টেমপ্লেট নাম';

  @override
  String get templatesFieldTitle => 'নথির শিরোনাম';

  @override
  String get templatesFieldHeader => 'হেডার নোট';

  @override
  String get templatesFieldFooter => 'ফুটার নোট';

  @override
  String get templatesFieldTaxBreakdown => 'ট্যাক্স ব্রেকডাউন দেখান';

  @override
  String get templatesFieldDefault => 'ডিফল্ট হিসেবে সেট করুন';

  @override
  String get templatesAdd => 'টেমপ্লেট সংরক্ষণ করুন';

  @override
  String get templatesColName => 'টেমপ্লেট';

  @override
  String get templatesColTitle => 'শিরোনাম';

  @override
  String get templatesColFooter => 'ফুটার নোট';

  @override
  String get templatesColTaxBreakdown => 'ট্যাক্স ব্রেকডাউন';

  @override
  String get templatesColDefault => 'ডিফল্ট';

  @override
  String get templatesDefaultBadge => 'ডিফল্ট';

  @override
  String get templatesMakeDefault => 'ডিফল্ট করুন';

  @override
  String get templatesEmpty => 'এখনও কোন টেমপ্লেট নেই।';

  @override
  String get navQuotes => 'উদ্ধৃতি';

  @override
  String get quotesTitle => 'উদ্ধৃতি';

  @override
  String get quotesNew => 'নতুন উদ্ধৃতি';

  @override
  String get quotesFormTitle => 'নতুন উদ্ধৃতি';

  @override
  String get quotesEmpty => 'এখনও কোন উদ্ধৃতি নেই।';

  @override
  String get quotesColNumber => 'উদ্ধৃতি';

  @override
  String get quotesColCustomer => 'গ্রাহক';

  @override
  String get quotesColDate => 'তারিখ';

  @override
  String get quotesColStatus => 'স্ট্যাটাস';

  @override
  String get quotesColTotal => 'মোট';

  @override
  String get quotesColProduct => 'পণ্য';

  @override
  String get quotesColDescription => 'বর্ণনা';

  @override
  String get quotesColQty => 'পরিমাণ';

  @override
  String get quotesColUnitPrice => 'ইউনিট মূল্য';

  @override
  String get quotesColTaxable => 'করযোগ্য';

  @override
  String get quotesStatusDraft => 'খসড়া';

  @override
  String get quotesStatusSent => 'Sent';

  @override
  String get quotesStatusAccepted => 'স্বীকৃত';

  @override
  String get quotesStatusRejected => 'প্রত্যাখ্যাত';

  @override
  String get quotesStatusConverted => 'চালানে রূপান্তরিত';

  @override
  String get quotesSend => 'Send';

  @override
  String get quotesAccept => 'গ্রহণ করুন';

  @override
  String get quotesReject => 'প্রত্যাখ্যান করুন';

  @override
  String get quotesConvert => 'চালানে রূপান্তর করুন';

  @override
  String get quotesConvertedNote => 'ইনভয়েস করা হয়েছে';

  @override
  String get quotesFieldCustomer => 'গ্রাহক';

  @override
  String get quotesFieldTitle => 'উদ্ধৃতি শিরোনাম';

  @override
  String get quotesFieldIssueDate => 'ইস্যু তারিখ';

  @override
  String get quotesFieldValidUntil => 'পর্যন্ত বৈধ';

  @override
  String get quotesFieldConditions => 'শর্ত';

  @override
  String get quotesAddLine => 'লাইন যোগ করুন';

  @override
  String get quotesTotalEstimate => 'আনুমানিক মোট';

  @override
  String get quotesSave => 'উদ্ধৃতি সংরক্ষণ করুন';

  @override
  String get quotesConvertedMsg => 'চালানে রূপান্তরিত';

  @override
  String get navSalesReport => 'বিক্রয় প্রতিবেদন';

  @override
  String get navCollectionsReport => 'সংগ্রহ প্রতিবেদন';

  @override
  String get navIncomeReport => 'আয় ও ব্যয়';

  @override
  String get salesReportTitle => 'বিক্রয় প্রতিবেদন';

  @override
  String get salesReportWithTax => 'কর অন্তর্ভুক্ত';

  @override
  String get salesReportWithoutTax => 'কর বাদ';

  @override
  String get salesReportColAmount => 'Amount';

  @override
  String get salesReportEmpty => 'এই সময়ের মধ্যে কোন চালান নেই।';

  @override
  String get salesReportTotal => 'মোট';

  @override
  String get collectionsTitle => 'সংগ্রহ প্রতিবেদন';

  @override
  String get collectionsUnplanned => 'অপরিকল্পিত';

  @override
  String get collectionsOverdue => 'Overdue';

  @override
  String get collectionsCollected => 'পিরিয়ডে সংগৃহীত';

  @override
  String get collectionsAvgOverdue => 'গড় ওভারডিউ';

  @override
  String get collectionsDays => 'দিন';

  @override
  String get collectionsColBucket => 'বালতি';

  @override
  String get collectionsColCount => 'চালান';

  @override
  String get collectionsColAmount => 'ওপেন ব্যালেন্স';

  @override
  String get collectionsBucketUnplanned =>
      'অপরিকল্পিত (কোনো নির্দিষ্ট তারিখ নেই)';

  @override
  String get collectionsBucketCurrent => 'বর্তমান';

  @override
  String get collectionsBucketDays130 => '1–30 দিন ওভারডিউ';

  @override
  String get collectionsBucketDays3160 => '31-60 দিন ওভারডিউ';

  @override
  String get collectionsBucketDays6190 => '61–90 দিন ওভারডিউ';

  @override
  String get collectionsBucketDays91120 => '91–120 দিন ওভারডিউ';

  @override
  String get collectionsBucketDays120Plus => '120+ দিন ওভারডিউ';

  @override
  String get incomeReportTitle => 'আয় ও ব্যয় রিপোর্ট';

  @override
  String get incomeReportIncome => 'আয় (চালান করা)';

  @override
  String get incomeReportCollected => 'সংগৃহীত';

  @override
  String get incomeReportExpenses => 'খরচ';

  @override
  String get incomeReportNoExpenseModule =>
      'ব্যয় ট্র্যাকিং এখনও উপলব্ধ নয়, তাই খরচ অন্তর্ভুক্ত করা হয় না।';

  @override
  String get navReportsHub => 'প্রতিবেদন';

  @override
  String get navGroupSales => 'Sales';

  @override
  String get navGroupFinance => 'অর্থ';

  @override
  String get navGroupStock => 'স্টক';

  @override
  String get loginTitle => 'সাইন ইন করুন';

  @override
  String get loginSubtitle =>
      'আপনার আয়ানল্যাব প্ল্যাটফর্ম অ্যাকাউন্ট ব্যবহার করুন।';

  @override
  String get loginEmail => 'ইমেইল';

  @override
  String get loginPassword => 'পাসওয়ার্ড';

  @override
  String get loginSubmit => 'সাইন ইন করুন';

  @override
  String get loginSigningIn => 'সাইন ইন করা হচ্ছে...';

  @override
  String get loginFailed => 'অবৈধ ইমেল বা পাসওয়ার্ড।';

  @override
  String get loginLoadingPermissions => 'আপনার অ্যাক্সেস লোড হচ্ছে...';

  @override
  String get navLogout => 'সাইন আউট করুন';

  @override
  String get authCreateAccount => 'অ্যাকাউন্ট তৈরি করুন';

  @override
  String get authHaveAccount => 'ইতিমধ্যে একটি অ্যাকাউন্ট আছে? সাইন ইন করুন';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authForgotUsername => 'ব্যবহারকারীর নাম ভুলে গেছেন?';

  @override
  String get authSignupTitle => 'আপনার অ্যাকাউন্ট তৈরি করুন';

  @override
  String get authSignupSub =>
      'আপনি যোগদানের পর আপনার অ্যাডমিনিস্ট্রেটর আপনার অ্যাক্সেস বরাদ্দ করে।';

  @override
  String get authFirstName => 'প্রথম নাম';

  @override
  String get authLastName => 'পদবি';

  @override
  String get authPhone => 'মোবাইল ফোন (মার্কিন যুক্তরাষ্ট্র)';

  @override
  String get authConfirmPassword => 'পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get authPasswordShort => 'কমপক্ষে 8টি অক্ষর ব্যবহার করুন।';

  @override
  String get authPasswordMismatch => 'Passwords do not match.';

  @override
  String get authSignupDone =>
      'অ্যাকাউন্ট তৈরি করা হয়েছে। এটি নিশ্চিত করতে আপনার ইমেল চেক করুন, তারপর সাইন ইন করুন।';

  @override
  String get authForgotTitle => 'আপনার পাসওয়ার্ড রিসেট করুন';

  @override
  String get authForgotSub =>
      'আপনার ইমেইল বা মোবাইল লিখুন। যদি একটি অ্যাকাউন্ট বিদ্যমান থাকে, আমরা একটি রিসেট লিঙ্ক পাঠাই।';

  @override
  String get authSendLink => 'রিসেট লিঙ্ক পাঠান';

  @override
  String get authSentGeneric =>
      'যদি কোনো অ্যাকাউন্ট থাকে, আমরা সেটিতে নির্দেশনা পাঠিয়েছি। আপনার ইমেলে লিঙ্কটি খুলুন, বা নীচের কোডটি পেস্ট করুন।';

  @override
  String get authEmailOrPhone => 'ইমেইল বা মোবাইল';

  @override
  String get authBackToLogin => 'সাইন ইন করতে ফিরে যান';

  @override
  String get authResetTitle => 'একটি নতুন পাসওয়ার্ড চয়ন করুন৷';

  @override
  String get authResetSub =>
      'আপনার ইমেল থেকে কোড পেস্ট করুন এবং একটি নতুন পাসওয়ার্ড চয়ন করুন৷';

  @override
  String get authResetToken => 'কোড রিসেট করুন';

  @override
  String get authNewPassword => 'নতুন পাসওয়ার্ড';

  @override
  String get authResetSubmit => 'নতুন পাসওয়ার্ড সেট করুন';

  @override
  String get authResetDone =>
      'পাসওয়ার্ড আপডেট করা হয়েছে। আপনার নতুন পাসওয়ার্ড দিয়ে সাইন ইন করুন.';

  @override
  String get authUsernameTitle => 'আপনার ব্যবহারকারীর নাম ভুলে গেছেন?';

  @override
  String get authUsernameSub =>
      'আপনার ইমেল বা মোবাইল লিখুন। আমরা ফাইলের ঠিকানায় আপনার সাইন-ইন ইমেল পাঠাই।';

  @override
  String get authUsernameSubmit => 'ব্যবহারকারীর নাম পাঠান';

  @override
  String get authUsernameSent =>
      'যদি একটি অ্যাকাউন্ট বিদ্যমান থাকে, আমরা এতে ব্যবহারকারীর নাম পাঠিয়েছি।';

  @override
  String get authPendingAccess =>
      'আপনার অ্যাকাউন্টে এখনো কোনো অ্যাক্সেস নেই। আপনার প্রতিষ্ঠানের প্রশাসককে একটি ভূমিকা বরাদ্দ করতে বলুন।';
}
