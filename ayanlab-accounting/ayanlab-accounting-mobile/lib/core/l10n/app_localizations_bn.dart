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

  @override
  String get customersColCompany => 'Company';

  @override
  String get customersColTaxId => 'EIN / SSN';

  @override
  String get customersColCurrency => 'Currency';

  @override
  String get quotesConvertUsdOnly =>
      'আপাতত শুধুমাত্র USD উদ্ধৃতি রূপান্তর করা যেতে পারে';

  @override
  String get quoteFormNamePlaceholder => 'e.g. বার্ষিক লাইসেন্স উদ্ধৃতি';

  @override
  String get quoteFormCustomer => 'গ্রাহক';

  @override
  String get quoteFormCustomerPlaceholder =>
      'গ্রাহকদের অনুসন্ধান করতে কমপক্ষে 3টি অক্ষর টাইপ করুন';

  @override
  String get quoteFormCustomerHint =>
      'নাম, কোম্পানি, ইমেল বা ট্যাক্স আইডি দ্বারা অনুসন্ধান করুন৷';

  @override
  String get quoteFormTypeMore => 'অনুসন্ধান করতে কমপক্ষে 3টি অক্ষর টাইপ করুন৷';

  @override
  String get quoteFormNoMatch =>
      'কোন মিলিত গ্রাহক পাওয়া যায়নি। প্যানেল থেকে একটি নতুন যোগ করুন।';

  @override
  String get quoteFormAddNewCustomer => 'নতুন গ্রাহক যোগ করুন';

  @override
  String get quoteFormChangeCustomer => 'পরিবর্তন';

  @override
  String get quoteFormTerms => 'শর্তাবলী';

  @override
  String get quoteFormTermSameDay => 'একই দিন';

  @override
  String quoteFormTermDays(String days) {
    return 'নেট $days';
  }

  @override
  String get quoteFormCurrency => 'Currency';

  @override
  String get quoteFormChangeCurrency => 'মুদ্রা পরিবর্তন করুন';

  @override
  String quoteFormExchangeRate(String code) {
    return 'এক্সচেঞ্জ রেট (USD প্রতি 1 $code)';
  }

  @override
  String get quoteFormNeedRate => 'এই মুদ্রার বিনিময় হার লিখুন।';

  @override
  String get quoteFormConditionsPlaceholder =>
      'মেয়াদকাল, পেমেন্ট শর্তাবলী এবং গ্রাহকের জন্য অন্যান্য নোট।';

  @override
  String get quoteFormColAmount => 'Amount';

  @override
  String get quoteFormSubtotal => 'সাবটোটাল';

  @override
  String get quoteFormTaxNote => 'বিক্রয় কর (সংরক্ষণের জন্য গণনা করা হয়)';

  @override
  String get quoteFormUsdEquivalent => 'USD সমতুল্য';

  @override
  String get customerDrawerTitle => 'গ্রাহকের তথ্য যোগ করুন';

  @override
  String get customerDrawerType => 'প্রকার';

  @override
  String get customerDrawerTypeBusiness => 'ব্যবসা';

  @override
  String get customerDrawerTypeIndividual => 'ব্যক্তি';

  @override
  String get customerDrawerTypeBusinessNote =>
      'এলএলসি, কর্পোরেশন, অংশীদারিত্ব এবং অন্যান্য সমস্ত কোম্পানি অন্তর্ভুক্ত।';

  @override
  String get customerDrawerTypeIndividualNote =>
      'একজন ব্যক্তি তাদের নিজের নামে অভিনয় করছেন।';

  @override
  String get customerDrawerTaxIdEin => 'EIN';

  @override
  String get customerDrawerTaxIdSsn => 'এসএসএন';

  @override
  String get customerDrawerTaxIdInvalid => '9টি সংখ্যা লিখুন।';

  @override
  String get customerDrawerCompanyName => 'Company name';

  @override
  String get customerDrawerShortName => 'ডিসপ্লে নাম';

  @override
  String get customerDrawerFullName => 'পুরো নাম';

  @override
  String get customerDrawerPhone => 'ফোন';

  @override
  String get customerDrawerEmail => 'ইমেইল';

  @override
  String get customerDrawerAddress => 'ঠিকানা';

  @override
  String get customerDrawerForeignAddress =>
      'ঠিকানা মার্কিন যুক্তরাষ্ট্রের বাইরে';

  @override
  String get customerDrawerZip => 'জিপ কোড';

  @override
  String get customerDrawerCity => 'শহর';

  @override
  String get customerDrawerStateCounty => 'রাজ্য, কাউন্টি';

  @override
  String get customerDrawerState => 'রাজ্য';

  @override
  String get customerDrawerCounty => 'কাউন্টি';

  @override
  String get customerDrawerExemption => 'বিক্রয় কর অব্যাহতি শংসাপত্র';

  @override
  String get customerDrawerCurrency => 'Currency';

  @override
  String get customerDrawerRateType => 'বিনিময় হার';

  @override
  String get customerDrawerRateBuy => 'কিনুন';

  @override
  String get customerDrawerRateSell => 'বিক্রি করুন';

  @override
  String get customerDrawerOk => 'ঠিক আছে';

  @override
  String get commonLoading => 'লোড হচ্ছে...';

  @override
  String get navTransferApprovals => 'ট্রান্সফার অনুমোদন';

  @override
  String get whTitle => 'গুদাম';

  @override
  String get whAdd => 'গুদাম যোগ করুন';

  @override
  String get whSearch => 'নাম বা ঠিকানা দ্বারা অনুসন্ধান করুন৷';

  @override
  String get whColName => 'গুদাম';

  @override
  String get whColAddress => 'ঠিকানা';

  @override
  String get whColProducts => 'পণ্য';

  @override
  String get whColUnits => 'ইউনিট স্টকে আছে';

  @override
  String get whColValue => 'বিক্রয় মূল্য (ট্যাক্স বাদে)';

  @override
  String get whEmpty => 'এখনও কোন গুদাম নেই।';

  @override
  String get whNoMatch => 'কোন গুদাম আপনার অনুসন্ধানের সাথে মেলে না।';

  @override
  String get whDefaultBadge => 'ডিফল্ট';

  @override
  String get whInactiveBadge => 'নিষ্ক্রিয়';

  @override
  String get whNewTitle => 'নতুন গুদাম';

  @override
  String get whEditTitle => 'গুদাম সম্পাদনা করুন';

  @override
  String get whEdit => 'সম্পাদনা করুন';

  @override
  String get whBack => 'ফিরে';

  @override
  String get whCancel => 'বাতিল করুন';

  @override
  String get whSave => 'সংরক্ষণ করুন';

  @override
  String get whSectionInfo => 'গুদাম';

  @override
  String get whFieldName => 'অফিসিয়াল নাম';

  @override
  String get whFieldDisplayName => 'ডিসপ্লে নাম';

  @override
  String get whFieldDisplayHint =>
      'তালিকায় দেখানো হয়েছে। অফিসিয়াল নাম ব্যবহার করতে খালি ছেড়ে দিন।';

  @override
  String get whSectionAddress => 'ঠিকানা';

  @override
  String get whSearchLabel => 'অনুসন্ধান ঠিকানা (গুগল)';

  @override
  String get whSearchPlaceholder => 'রাস্তার ঠিকানা টাইপ করা শুরু করুন...';

  @override
  String get whSearchHint =>
      'কমপক্ষে 3টি অক্ষর টাইপ করুন। ঠিকানা ক্ষেত্র পূরণ করতে একটি ফলাফল চয়ন করুন.';

  @override
  String get whFieldAddress1 => 'ঠিকানা লাইন 1';

  @override
  String get whFieldAddress2 => 'ঠিকানা লাইন 2';

  @override
  String get whFieldAddress2Hint => 'রুম, মেঝে, স্যুট, ইত্যাদি';

  @override
  String get whFieldCity => 'শহর';

  @override
  String get whFieldState => 'রাজ্য';

  @override
  String get whFieldZip => 'জিপ কোড';

  @override
  String get whSectionMore => 'গুদামের বিবরণ';

  @override
  String get whFieldDescription => 'বর্ণনা';

  @override
  String get whFieldDefault =>
      'ডিফল্ট গুদাম (যখন লেনদেনের কোনো গুদাম না থাকে তখন ব্যবহার করা হয়)';

  @override
  String get whFieldActive => 'সক্রিয়';

  @override
  String get whAddressHeading => 'ঠিকানা';

  @override
  String get whNoAddress => 'ফাইলে কোনো ঠিকানা নেই।';

  @override
  String get whTabProducts => 'পণ্য';

  @override
  String get whTabHistory => 'স্টক ইতিহাস';

  @override
  String get whColProduct => 'পণ্যের নাম';

  @override
  String get whColOnHand => 'স্টকের পরিমাণ';

  @override
  String get whColCost => 'ক্রয় (ট্যাক্স বাদে)';

  @override
  String get whColSale => 'বিক্রয় (ট্যাক্স বাদে)';

  @override
  String get whProductsEmpty => 'এই গুদামে কোন পণ্য নেই।';

  @override
  String get whColDate => 'তারিখ';

  @override
  String get whColMovement => 'চলাচল';

  @override
  String get whColQuantity => 'পরিমাণ';

  @override
  String get whColReference => 'Reference';

  @override
  String get whHistoryEmpty => 'এখনও কোন স্টক মুভমেন্ট নেই।';

  @override
  String get trNew => 'নতুন স্থানান্তর';

  @override
  String get trNewTitle => 'নতুন গুদাম স্থানান্তর';

  @override
  String get trEditTitle => 'গুদাম স্থানান্তর সম্পাদনা করুন';

  @override
  String get trBack => 'ফিরে';

  @override
  String get trEdit => 'সম্পাদনা করুন';

  @override
  String get trPrint => 'প্রিন্ট';

  @override
  String get trSaveNew => 'স্থানান্তর সংরক্ষণ করুন';

  @override
  String get trSaveEdit => 'পরিবর্তনগুলি সংরক্ষণ করুন৷';

  @override
  String get trApprovalsTitle => 'ট্রান্সফার অনুমোদন';

  @override
  String get trFilterLabel => 'স্থিতি অনুসারে স্থানান্তর ফিল্টার করুন';

  @override
  String get trFilterAll => 'সমস্ত';

  @override
  String get trEmpty => 'এই ফিল্টারের সাথে কোনো স্থানান্তর মেলে না।';

  @override
  String get trColTitle => 'শিরোনাম';

  @override
  String get trColStatus => 'স্ট্যাটাস';

  @override
  String get trFieldTitle => 'ট্রান্সফার নাম';

  @override
  String get trFieldIssueDate => 'তৈরি হয়েছে৷';

  @override
  String get trFieldShipAt => 'এ পাঠানো হয়েছে';

  @override
  String get trStatusInProgress => 'চলছে';

  @override
  String get trStatusChangesRequested => 'পরিবর্তনের অনুরোধ করা হয়েছে';

  @override
  String get trStatusApproved => 'অনুমোদিত';

  @override
  String get trStatusCompleted => 'Completed';

  @override
  String get trStatusRejected => 'প্রত্যাখ্যাত';

  @override
  String get trApprove => 'অনুমোদন';

  @override
  String get trRequestChanges => 'পরিবর্তনের অনুরোধ করুন';

  @override
  String get trReject => 'প্রত্যাখ্যান করুন';

  @override
  String get trComplete => 'শিপড হিসেবে চিহ্নিত করুন (সম্পূর্ণ)';

  @override
  String get trCompleteHint =>
      'অনুমোদিত। পণ্যগুলি উৎস গুদাম ছেড়ে চলে গেলে, স্টক আপডেট করতে স্থানান্তর সম্পূর্ণ হয়েছে তা চিহ্নিত করুন।';

  @override
  String get trNoteLabel => 'নোট (পরিবর্তন বা প্রত্যাখ্যানের জন্য প্রয়োজনীয়)';

  @override
  String get trNoteRequiredChanges => 'কি সংশোধন করা প্রয়োজন তা বর্ণনা করুন।';

  @override
  String get trNoteRequiredReject =>
      'স্থানান্তর প্রত্যাখ্যান করার একটি কারণ দিন।';

  @override
  String get trLastNote => 'শেষ নোট';

  @override
  String get trResubmitHint =>
      'অনুমোদনের জন্য ফেরত পাঠাতে স্থানান্তর সম্পাদনা করুন এবং সংরক্ষণ করুন।';

  @override
  String get trEventsHeading => 'ইতিহাস';

  @override
  String get trEventCreated => 'তৈরি হয়েছে';

  @override
  String get trEventUpdated => 'সম্পাদিত';

  @override
  String get trEventResubmitted => 'অনুমোদনের জন্য পুনরায় জমা দেওয়া হয়েছে৷';

  @override
  String get trEventApproved => 'অনুমোদিত';

  @override
  String get trEventChangesRequested => 'পরিবর্তনের অনুরোধ করা হয়েছে';

  @override
  String get trEventRejected => 'প্রত্যাখ্যাত';

  @override
  String get trEventCompleted => 'সম্পূর্ণ (স্টক সরানো হয়েছে)';

  @override
  String get trSlipTitle => 'গুদাম স্থানান্তর স্লিপ';

  @override
  String get trApprovedBy => 'অনুমোদিত';

  @override
  String get navDeliveryApprovals => 'ডেলিভারি অনুমোদন';

  @override
  String get whFieldCode => 'গুদাম কোড';

  @override
  String get whFieldCodeHint =>
      'সংক্ষিপ্ত অনন্য কোড, যেমন WH-001। একটি তৈরি করতে খালি ছেড়ে দিন।';

  @override
  String get whFieldType => 'গুদামের ধরন';

  @override
  String get whFieldContactName => 'যোগাযোগের ব্যক্তি';

  @override
  String get whFieldContactPhone => 'যোগাযোগের ফোন';

  @override
  String get whFieldNegative =>
      'স্টককে নেতিবাচক যেতে দিন (শিপমেন্ট ব্লক করা হয় না)';

  @override
  String get whNegativeAllowed => 'ঋণাত্মক স্টক অনুমোদিত';

  @override
  String get whTypeOwn => 'নিজস্ব গুদাম';

  @override
  String get whTypeWarehouseOnly => 'শুধুমাত্র গুদাম';

  @override
  String get whTypeThirdParty => 'থার্ড-পার্টি (3PL)';

  @override
  String get whTypeTransit => 'ট্রানজিট / চালান';

  @override
  String get dlApprovalsTitle => 'ডেলিভারি নোট অনুমোদন';

  @override
  String get dlNewOut => 'নতুন আউটগোয়িং ডেলিভারি নোট';

  @override
  String get dlNewIn => 'নতুন ইনকামিং ডেলিভারি নোট';

  @override
  String get dlColDirection => 'Direction';

  @override
  String get dlDirOut => 'আউটগোয়িং';

  @override
  String get dlDirIn => 'আগত';

  @override
  String get dlFormOut => 'আউটগোয়িং ডেলিভারি নোট';

  @override
  String get dlFormIn => 'আগত ডেলিভারি নোট';

  @override
  String get dlSaveNew => 'ডেলিভারি নোট সংরক্ষণ করুন';

  @override
  String get dlSaveEdit => 'পরিবর্তনগুলি সংরক্ষণ করুন৷';

  @override
  String get dlCompletedHint => 'সম্পূর্ণ। স্টক আন্দোলন রেকর্ড করা হয়েছে.';

  @override
  String get dlCompleteHintOut =>
      'অনুমোদিত। পণ্য গুদাম ছেড়ে চলে গেলে, স্টক কমাতে সম্পূর্ণ নোটটিকে চিহ্নিত করুন।';

  @override
  String get dlCompleteHintIn =>
      'অনুমোদিত। পণ্য পৌঁছে গেলে, স্টক যোগ করতে সম্পূর্ণ নোটটিকে চিহ্নিত করুন।';

  @override
  String get dlCompleteOut => 'শিপড হিসেবে চিহ্নিত করুন (সম্পূর্ণ)';

  @override
  String get dlCompleteIn => 'প্রাপ্ত হিসাবে চিহ্নিত করুন (সম্পূর্ণ)';

  @override
  String get dlSlipTitle => 'ডেলিভারি নোট';

  @override
  String get dlSignSender => 'প্রেরিত';

  @override
  String get dlSignReceiver => 'দ্বারা গৃহীত';

  @override
  String get navGroupExpenses => 'খরচ';

  @override
  String get navGroupCash => 'নগদ';

  @override
  String get navStockCount => 'স্টক গণনা';

  @override
  String get navExpenses => 'খরচ';

  @override
  String get navSuppliers => 'সরবরাহকারী';

  @override
  String get navEmployees => 'কর্মচারী';

  @override
  String get navExpenseReport => 'ব্যয়ের প্রতিবেদন';

  @override
  String get navPaymentReport => 'পেমেন্ট রিপোর্ট';

  @override
  String get navChecks => 'চেক';

  @override
  String get navCashBankReport => 'নগদ ও ব্যাঙ্ক রিপোর্ট';

  @override
  String get navCashFlow => 'নগদ প্রবাহ রিপোর্ট';

  @override
  String get commonEdit => 'সম্পাদনা করুন';

  @override
  String get supTitle => 'সরবরাহকারী';

  @override
  String get supSearch => 'নাম, কোম্পানি বা EIN অনুসন্ধান করুন';

  @override
  String get supEdit => 'সম্পাদনা সরবরাহকারী';

  @override
  String get supNew => 'নতুন সরবরাহকারী';

  @override
  String get supName => 'নাম';

  @override
  String get supCompanyName => 'Company name';

  @override
  String get supType => 'প্রকার';

  @override
  String get supTypeBusiness => 'ব্যবসা';

  @override
  String get supTypeIndividual => 'ব্যক্তি';

  @override
  String get supEin => 'EIN';

  @override
  String get supSsn => 'এসএসএন';

  @override
  String get supEmail => 'ইমেইল';

  @override
  String get supPhone => 'ফোন';

  @override
  String get supFax => 'ফ্যাক্স';

  @override
  String get supAddress => 'ঠিকানা';

  @override
  String get supCity => 'শহর';

  @override
  String get supState => 'রাজ্য';

  @override
  String get supZip => 'জিপ';

  @override
  String get supRouting => 'Routing number';

  @override
  String get supAccount => 'Account number';

  @override
  String get supCurrency => 'Currency';

  @override
  String get supPriceList => 'মূল্য তালিকা';

  @override
  String get supPriceListBuy => 'ক্রয় (কিনুন)';

  @override
  String get supPriceListSell => 'বিক্রয় (বিক্রয়)';

  @override
  String get supOpeningBalance => 'ওপেনিং ব্যালেন্স';

  @override
  String get supContacts => 'যোগাযোগ';

  @override
  String get supContactName => 'যোগাযোগের নাম';

  @override
  String get supAddContact => 'পরিচিতি যোগ করুন';

  @override
  String get supEmpty => 'এখনও কোন সরবরাহকারী নেই।';

  @override
  String get empTitle => 'কর্মচারী';

  @override
  String get empEdit => 'কর্মচারী সম্পাদনা করুন';

  @override
  String get empNew => 'নতুন কর্মচারী';

  @override
  String get empFullName => 'পুরো নাম';

  @override
  String get empEmail => 'ইমেইল';

  @override
  String get empSsn => 'এসএসএন';

  @override
  String get empSsnHint => 'শুধুমাত্র শেষ 4টি সংখ্যা সংরক্ষণ করা হয়।';

  @override
  String get empRouting => 'Routing number';

  @override
  String get empAccount => 'Account number';

  @override
  String get empCategory => 'Category';

  @override
  String get empActive => 'সক্রিয়';

  @override
  String get empInactive => 'নিষ্ক্রিয়';

  @override
  String get empEmpty => 'এখনও কোন কর্মচারী নেই।';

  @override
  String get expTitle => 'খরচ';

  @override
  String get expNew => 'নতুন খরচ';

  @override
  String get expEdit => 'সম্পাদনা ব্যয়';

  @override
  String get expFilter => 'অর্থপ্রদানের স্থিতি অনুসারে ফিল্টার করুন';

  @override
  String get expFilterAll => 'সমস্ত';

  @override
  String get expTitleField => 'শিরোনাম';

  @override
  String get expSupplier => 'সরবরাহকারী';

  @override
  String get expEmployee => 'কর্মচারী (পকেট থেকে অর্থপ্রদান)';

  @override
  String get expCategory => 'Category';

  @override
  String get expTags => 'ট্যাগ';

  @override
  String get expDate => 'ব্যয়ের তারিখ';

  @override
  String get expDueDate => 'Due date';

  @override
  String get expTotalWithTax => 'মোট (ট্যাক্স সহ)';

  @override
  String get expTaxRate => 'বিক্রয় করের হার %';

  @override
  String expPreview(String subtotal, String tax) {
    return 'সাবটোটাল $subtotal · ট্যাক্স $tax';
  }

  @override
  String get expPaymentStatus => 'পেমেন্ট স্ট্যাটাস';

  @override
  String get expPayAccount => 'অ্যাকাউন্ট থেকে অর্থপ্রদান';

  @override
  String get expPayMethod => 'পদ্ধতি';

  @override
  String get expPayDate => 'প্রদানের তারিখ';

  @override
  String get expPayAmount => 'Amount';

  @override
  String get expRecordPayment => 'পেমেন্ট রেকর্ড করুন';

  @override
  String get expNumber => 'না।';

  @override
  String get expPayee => 'সরবরাহকারী / কর্মচারী';

  @override
  String get expStatus => 'স্ট্যাটাস';

  @override
  String get expTotal => 'মোট';

  @override
  String get expOpen => 'খোলা পরিমাণ';

  @override
  String get expSubtotal => 'সাবটোটাল';

  @override
  String get expTax => 'বিক্রয় কর';

  @override
  String get expPayments => 'Payments';

  @override
  String get expNoPayments => 'এখনও কোন পেমেন্ট নেই।';

  @override
  String get expEmpty => 'এই ভিউতে কোন খরচ নেই।';

  @override
  String get expStatusUnpaid => 'পরিশোধ করতে';

  @override
  String get expStatusPaid => 'প্রদেয়';

  @override
  String get expStatusEmployeePaid => 'কর্মচারী দ্বারা অর্থ প্রদান করা হয়';

  @override
  String get chkTitle => 'চেক';

  @override
  String get chkDirection => 'Direction';

  @override
  String get chkDirReceived => 'প্রাপ্ত';

  @override
  String get chkDirIssued => 'জারি করা হয়েছে';

  @override
  String get chkNumber => 'চেক নম্বর।';

  @override
  String get chkBank => 'ব্যাংক';

  @override
  String get chkFrom => 'থেকে প্রাপ্ত';

  @override
  String get chkTo => 'ইস্যু করা হয়েছে';

  @override
  String get chkAmount => 'Amount';

  @override
  String get chkDueDate => 'Due date';

  @override
  String get chkAccount => 'হিসাব';

  @override
  String get chkAdd => 'চেক যোগ করুন';

  @override
  String get chkStatus => 'স্ট্যাটাস';

  @override
  String get chkActions => 'কর্ম';

  @override
  String get chkClear => 'সাফ';

  @override
  String get chkBounce => 'বাউন্স';

  @override
  String get chkChooseAccount =>
      'যে নগদ অ্যাকাউন্টটি চেকটি ক্লিয়ার করে তা বেছে নিন।';

  @override
  String get chkEmpty => 'এই ভিউতে কোন চেক নেই।';

  @override
  String get chkStatusPending => 'Pending';

  @override
  String get chkStatusCleared => 'সাফ করা হয়েছে';

  @override
  String get chkStatusBounced => 'বাউন্স';

  @override
  String get cashMovementsTitle => 'ম্যানুয়াল নগদ মুভমেন্ট';

  @override
  String get cashAccount => 'হিসাব';

  @override
  String get cashDirection => 'Direction';

  @override
  String get cashDirIn => 'ইন';

  @override
  String get cashDirOut => 'আউট';

  @override
  String get cashAmount => 'Amount';

  @override
  String get cashDate => 'তারিখ';

  @override
  String get cashDescription => 'বর্ণনা';

  @override
  String get cashAddMovement => 'আন্দোলন যোগ করুন';

  @override
  String get cashNoMovements => 'এই অ্যাকাউন্টের জন্য কোন নড়াচড়া নেই।';

  @override
  String get rptExpenseTitle => 'ব্যয়ের প্রতিবেদন';

  @override
  String get rptPaymentTitle => 'পেমেন্ট রিপোর্ট';

  @override
  String get rptCashBankTitle => 'নগদ ও ব্যাঙ্ক রিপোর্ট';

  @override
  String get rptCashFlowTitle => 'নগদ প্রবাহের পূর্বাভাস';

  @override
  String get rptCashFlowMode => 'পূর্বাভাসের সময়কাল';

  @override
  String get rptCategory => 'Category';

  @override
  String get rptCount => 'গণনা';

  @override
  String get rptPaid => 'প্রদেয়';

  @override
  String get rptOpen => 'Open';

  @override
  String get rptTotal => 'মোট';

  @override
  String get rptTotalPaid => 'মোট পেমেন্ট';

  @override
  String get rptMethod => 'পদ্ধতি';

  @override
  String get rptInflow => 'প্রবাহ';

  @override
  String get rptOutflow => 'বহিঃপ্রবাহ';

  @override
  String get rptNet => 'নেট\nউদ্ধৃতি মুদ্রার 1 ইউনিট প্রতি ⟦4⟧USD';

  @override
  String get rptEmpty => 'এই সময়ের জন্য কোন ডেটা নেই।';

  @override
  String get rptTodayBalance => 'আজ ব্যালেন্স করুন';

  @override
  String get rptOverdueReceipts => 'অত্যধিক রসিদ';

  @override
  String get rptOverduePayments => 'অত্যধিক অর্থপ্রদান';

  @override
  String get rptTwelveWeeks => '12 সপ্তাহ';

  @override
  String get rptTwelveMonths => '12 মাস';

  @override
  String get rptPeriod => 'পিরিয়ড';

  @override
  String get rptReceipts => 'রসিদ';

  @override
  String get rptPayments => 'Payments';

  @override
  String get rptClosing => 'ক্লোজিং ব্যালেন্স';

  @override
  String get scTitle => 'স্টক গণনা';

  @override
  String get scWarehouse => 'গুদাম';

  @override
  String get scNote => 'গণনা নোট (ঐচ্ছিক)';

  @override
  String get scSave => 'গণনা সংরক্ষণ করুন';

  @override
  String get scSystem => 'সিস্টেমের পরিমাণ';

  @override
  String get scCounted => 'গণিত পরিমাণ';

  @override
  String get scDifference => 'পার্থক্য';

  @override
  String get scEmpty => 'কোন ট্র্যাক করা পণ্য নেই।';

  @override
  String scSaved(String lines, String net) {
    return 'গণনা সংরক্ষিত: $lines সামঞ্জস্য করা লাইন(গুলি), নেট পরিবর্তন $net৷';
  }

  @override
  String get pdOpen => 'বিস্তারিত';

  @override
  String get pdTabStock => 'স্টক ইতিহাস';

  @override
  String get pdTabPrices => 'মূল্যের ইতিহাস';

  @override
  String get pdTabSales => 'Sales';

  @override
  String get pdTabPurchases => 'কেনাকাটা';

  @override
  String get pdWhen => 'তারিখ';

  @override
  String get pdWarehouse => 'গুদাম';

  @override
  String get pdType => 'প্রকার';

  @override
  String get pdQuantity => 'পরিমাণ';

  @override
  String get pdReference => 'Reference';

  @override
  String get pdBy => 'দ্বারা';

  @override
  String get pdInvoice => 'চালান';

  @override
  String get pdUnitPrice => 'ইউনিট মূল্য';

  @override
  String get pdAmount => 'Amount';

  @override
  String get pdDeliveryNote => 'ডেলিভারি নোট';

  @override
  String get pdCounterparty => 'কাউন্টারপার্টি';

  @override
  String get pdEmpty => 'এখনও কোন ইতিহাস নেই।';

  @override
  String get quoteFormUsdPerUnit => 'USD';

  @override
  String get authEmailInvalid =>
      'একটি সঠিক ইমেল ঠিকানা লিখুন, যেমন name@example.com।';

  @override
  String get authNameShort => 'কমপক্ষে ২টি অক্ষর ব্যবহার করুন।';

  @override
  String get authPhoneInvalid =>
      'একটি সঠিক ১০-সংখ্যার মার্কিন মোবাইল নম্বর লিখুন।';

  @override
  String get authPasswordRules =>
      'পাসওয়ার্ড কমপক্ষে ৮ অক্ষরের হতে হবে, একটি বড় হাতের অক্ষর, একটি ছোট হাতের অক্ষর এবং একটি সংখ্যা থাকতে হবে।';

  @override
  String get authRuleLength => 'কমপক্ষে ৮ অক্ষর';

  @override
  String get authRuleUpper => 'একটি বড় হাতের অক্ষর';

  @override
  String get authRuleLower => 'একটি ছোট হাতের অক্ষর';

  @override
  String get authRuleDigit => 'একটি সংখ্যা';

  @override
  String get authVerifyTitle => 'আপনার যোগাযোগের তথ্য যাচাই করুন';

  @override
  String get authVerifySub =>
      'আমরা আপনার ইমেল ও মোবাইলে ৬-সংখ্যার কোড পাঠাব। এগিয়ে যেতে প্রতিটি কোড লিখুন।';

  @override
  String get authVerifyEmailLabel => 'ইমেল';

  @override
  String get authVerifySmsLabel => 'মোবাইল';

  @override
  String get authVerifySendEmail => 'ইমেল কোড পাঠান';

  @override
  String get authVerifySendSms => 'SMS কোড পাঠান';

  @override
  String get authVerifyResend => 'নতুন কোড পাঠান';

  @override
  String get authVerifyCode => '৬-সংখ্যার কোড';

  @override
  String get authVerifyConfirm => 'যাচাই করুন';

  @override
  String get authVerifySent =>
      'কোড পাঠানো হয়েছে। ১০ মিনিটের মধ্যে মেয়াদ শেষ হবে।';

  @override
  String get authVerifyNotDelivered =>
      'এখন কোড পাঠানো যায়নি। কয়েক মিনিট পরে আবার চেষ্টা করুন।';

  @override
  String get authVerifyWrongCode => 'কোডটি ভুল বা মেয়াদ শেষ। নতুন কোড চান।';

  @override
  String get authVerifyDone => 'যাচাই হয়েছে';

  @override
  String get authVerifyContinue => 'চালিয়ে যান';

  @override
  String get authVerifyNeedBoth =>
      'এগিয়ে যেতে ইমেল ও মোবাইল দুটোই যাচাই করুন।';

  @override
  String get authEmailTaken =>
      'এই ইমেল দিয়ে আগেই একটি অ্যাকাউন্ট আছে। বরং সাইন ইন করুন।';

  @override
  String get authMobileTaken =>
      'এই নম্বর দিয়ে আগেই একটি অ্যাকাউন্ট আছে। বরং সাইন ইন করুন।';

  @override
  String get authCheckFailed =>
      'এখন যাচাই করা যায়নি। ঘর থেকে বের হয়ে আবার চেষ্টা করুন।';

  @override
  String get authRuleMatch => 'পাসওয়ার্ড মিলেছে';

  @override
  String get gsAgreeAccuracyText =>
      'আমি নিশ্চিত করছি যে আমার দেওয়া কোম্পানির তথ্য সঠিক এবং আমি এই প্রতিষ্ঠানের পক্ষে কাজ করার অনুমোদিত।';

  @override
  String get gsAgreeCommLink => 'ইলেকট্রনিক যোগাযোগ সম্মতি';

  @override
  String get gsAgreeCommText =>
      'আমার অ্যাকাউন্ট ও কর ফাইলিং সম্পর্কে Ayanlab থেকে ইমেল, টেক্সট বার্তা ও অ্যাপের বিজ্ঞপ্তি পেতে আমি সম্মত।';

  @override
  String get gsAgreeEsignLink => 'ই-স্বাক্ষর সম্মতি';

  @override
  String get gsAgreeEsignText =>
      'E-Sign সম্মতিতে বর্ণিত অনুযায়ী আমি রেকর্ড ইলেকট্রনিকভাবে গ্রহণ ও স্বাক্ষর করতে সম্মত।';

  @override
  String get gsAgreementsSub =>
      'প্রতিটি নথি পড়ে চিহ্নিত করুন। পাঁচটিই চিহ্নিত হলে বোতাম খুলবে।';

  @override
  String get gsAgreementsTitle => 'শেষ একটি ধাপ';

  @override
  String get gsAgreePrivacyLink => 'গোপনীয়তা বিজ্ঞপ্তি';

  @override
  String get gsAgreePrivacyText =>
      'আমি গোপনীয়তা বিজ্ঞপ্তি পড়েছি এবং এতে বর্ণিত অনুযায়ী আমার ব্যক্তিগত তথ্য প্রক্রিয়াকরণ ও ভাগাভাগিতে সম্মত।';

  @override
  String get gsAgreeTermsLink => 'পরিষেবার শর্তাবলি';

  @override
  String get gsAgreeTermsText => 'আমি পরিষেবার শর্তাবলি পড়েছি এবং গ্রহণ করছি।';

  @override
  String get gsBack => 'পিছনে';

  @override
  String get gsCheckApproval => 'প্রতিষ্ঠান অনুমোদিত';

  @override
  String get gsCheckCompany => 'কোম্পানির প্রোফাইল সংরক্ষিত';

  @override
  String get gsCheckDocuments => 'প্রয়োজনীয় নথি আপলোড হয়েছে';

  @override
  String get gsCheckEmail => 'ইমেল যাচাই হয়েছে';

  @override
  String get gsCheckMobile => 'মোবাইল যাচাই হয়েছে';

  @override
  String get gsCompanySub =>
      'IRS ও রাজ্যের নথিতে যেভাবে আছে, ঠিক সেভাবে আপনার ব্যবসার আইনি বিবরণ লিখুন।';

  @override
  String get gsCompanyTitle => 'কোম্পানির তথ্য';

  @override
  String get gsContinue => 'চালিয়ে যান';

  @override
  String get gsDocOptional => 'ঐচ্ছিক';

  @override
  String get gsDocRequired => 'প্রয়োজনীয়';

  @override
  String get gsDocsWebOnly => 'নথি এখন শুধু ওয়েব অ্যাপে আপলোড করা যায়।';

  @override
  String get gsDocumentsNeedCompany => 'আগে আপনার কোম্পানির তথ্য সংরক্ষণ করুন।';

  @override
  String get gsDocumentsSub =>
      'ওয়েব অ্যাপে প্রয়োজনীয় নথি আপলোড করুন, তারপর প্রতিষ্ঠানটি পর্যালোচনার জন্য জমা দিন।';

  @override
  String get gsDocumentsTitle => 'নথি ও অনুমোদন';

  @override
  String get gsEinLocked => 'অনুমোদনের পর EIN পরিবর্তন করা যাবে না।';

  @override
  String get gsEntityCCorporation => 'C কর্পোরেশন';

  @override
  String get gsEntityLLC => 'সীমিত দায়বদ্ধ কোম্পানি (LLC)';

  @override
  String get gsEntityNonprofit => 'অলাভজনক সংস্থা';

  @override
  String get gsEntityPartnership => 'অংশীদারি কারবার';

  @override
  String get gsEntitySCorporation => 'S কর্পোরেশন';

  @override
  String get gsEntitySoleProprietorship => 'একক মালিকানা';

  @override
  String get gsErrEin => '৯ সংখ্যার EIN লিখুন, যেমন 12-3456789।';

  @override
  String get gsErrEmail => 'সঠিক ইমেল ঠিকানা লিখুন।';

  @override
  String gsErrLength(int min, int max) {
    return '$min থেকে $max অক্ষর লিখুন।';
  }

  @override
  String get gsErrPercent => '১ থেকে ১০০ পর্যন্ত একটি পূর্ণসংখ্যা লিখুন।';

  @override
  String get gsErrPhone => 'সঠিক ১০ সংখ্যার মার্কিন ফোন নম্বর লিখুন।';

  @override
  String get gsErrRequired => 'এই ঘরটি আবশ্যক।';

  @override
  String get gsErrUrl => 'http:// বা https:// দিয়ে শুরু করুন।';

  @override
  String get gsErrZip => '৫ সংখ্যার জিপ কোড বা ZIP+4 লিখুন।';

  @override
  String get gsFAddress1 => 'রাস্তার ঠিকানা';

  @override
  String get gsFAddress2 => 'সুইট / ইউনিট (ঐচ্ছিক)';

  @override
  String get gsFBusinessEmail => 'ব্যবসার ইমেল (ঐচ্ছিক)';

  @override
  String get gsFCity => 'শহর';

  @override
  String get gsFDba => 'DBA / ট্রেড নাম (ঐচ্ছিক)';

  @override
  String get gsFEin => 'EIN (নিয়োগকর্তা শনাক্তকরণ নম্বর)';

  @override
  String get gsFEntityType => 'সত্তার ধরন';

  @override
  String get gsFIndustry => 'শিল্প (ঐচ্ছিক)';

  @override
  String get gsFLegalName => 'আইনি ব্যবসার নাম';

  @override
  String get gsFOwnerName => 'পূর্ণ নাম';

  @override
  String get gsFOwnerPercent => 'মালিকানার শতাংশ';

  @override
  String get gsFOwnerTitle => 'পদবি (যেমন Owner, CEO বা Managing Member)';

  @override
  String get gsFPhone => 'ব্যবসার ফোন (US)';

  @override
  String get gsFState => 'রাজ্য';

  @override
  String get gsFStateFormed => 'গঠনের রাজ্য';

  @override
  String get gsFWebsite => 'ওয়েবসাইট (ঐচ্ছিক)';

  @override
  String get gsFZip => 'জিপ কোড';

  @override
  String get gsHomeOpening =>
      'সবকিছু অনুমোদিত। পরের বার অ্যাপ খুললে ওয়ার্কস্পেস খুলবে।';

  @override
  String get gsHomeSub =>
      'এই ধাপগুলো শেষ করুন। সবগুলো শেষ হলে অন্য পাতাগুলো খুলবে।';

  @override
  String gsHomeTitle(String name) {
    return 'স্বাগতম, $name';
  }

  @override
  String get gsHomeWaiting =>
      'আপনার প্রতিষ্ঠান অনুমোদনের অপেক্ষায় আছে। অনুমোদন হলেই প্রবেশাধিকার পাবেন।';

  @override
  String get gsLockedHint =>
      'আপনার ইমেল, মোবাইল ও কোম্পানি যাচাই ও অনুমোদন হলে এটি খুলবে';

  @override
  String get gsNavCompany => 'কোম্পানি';

  @override
  String get gsNavDocuments => 'নথি ও অনুমোদন';

  @override
  String get gsNavHome => 'শুরু করুন';

  @override
  String get gsNavProfile => 'প্রোফাইল';

  @override
  String get gsNavVerifyEmail => 'ইমেল যাচাই';

  @override
  String get gsNavVerifyMobile => 'মোবাইল যাচাই';

  @override
  String get gsNo => 'না';

  @override
  String get gsOpen => 'খুলুন';

  @override
  String get gsProfileName => 'নাম';

  @override
  String get gsProfileOrg => 'প্রতিষ্ঠান';

  @override
  String get gsProfileSub => 'আপনার অ্যাকাউন্টের বিবরণ ও যাচাইয়ের অবস্থা।';

  @override
  String get gsProfileTitle => 'প্রোফাইল';

  @override
  String gsReviewStatus(String status) {
    return 'পর্যালোচনার অবস্থা: $status';
  }

  @override
  String get gsSaveContinue => 'সংরক্ষণ ও চালিয়ে যান';

  @override
  String get gsSectionAddress => 'ব্যবসার ঠিকানা';

  @override
  String get gsSectionContact => 'যোগাযোগ';

  @override
  String get gsSectionOwner => 'মালিক বা স্বাক্ষরকারী';

  @override
  String get gsStepAgreements => '৩. চুক্তি';

  @override
  String get gsStepCompany => '২. কোম্পানি';

  @override
  String get gsSubmitReview => 'পর্যালোচনার জন্য জমা দিন';

  @override
  String get gsVerifyEmailLabel => 'ইমেল';

  @override
  String get gsVerifyEmailSub =>
      'আমরা আপনার ইমেল ঠিকানায় পাঠানো ৬ সংখ্যার কোডটি লিখুন।';

  @override
  String get gsVerifyMobileLabel => 'মোবাইল';

  @override
  String get gsVerifyMobileSub =>
      'আমরা আপনার মোবাইলে পাঠানো ৬ সংখ্যার কোডটি লিখুন।';

  @override
  String get gsYes => 'হ্যাঁ';

  @override
  String get authEmailLabel => 'ইমেল';

  @override
  String get gsStepOrg => '১. প্রতিষ্ঠান';

  @override
  String get gsOrgTitle => 'আপনার প্রতিষ্ঠান বেছে নিন';

  @override
  String get gsOrgSub =>
      'Ayanlab ব্যবহার করা একটি কোম্পানিতে যোগ দিন, অথবা নতুন প্রতিষ্ঠান তৈরি করুন। যোগ দিতে অ্যাডমিনের অনুমোদন লাগবে।';

  @override
  String get gsOrgJoinTitle => 'বিদ্যমান প্রতিষ্ঠানে যোগ দিন';

  @override
  String get gsOrgSearchHint => 'প্রতিষ্ঠানের নাম বা কোড';

  @override
  String get gsOrgSearch => 'খুঁজুন';

  @override
  String get gsOrgNone =>
      'আপনার অনুসন্ধানের সঙ্গে মেলে এমন অনুমোদিত প্রতিষ্ঠান নেই।';

  @override
  String get gsOrgRequest => 'যোগদানের অনুরোধ করুন';

  @override
  String get gsOrgCreateTitle => 'নতুন প্রতিষ্ঠান তৈরি করুন';

  @override
  String get gsOrgCreateSub =>
      'আপনি প্রতিষ্ঠানের অ্যাডমিন হবেন। এরপর কোম্পানির বিবরণ দেবেন।';

  @override
  String get gsOrgCreateButton => 'প্রতিষ্ঠান তৈরি করুন';

  @override
  String gsJoinedPending(String name) {
    return '$name-এ যোগদানের অনুরোধ পাঠানো হয়েছে। অ্যাডমিন অনুমোদন দিলে প্রবেশাধিকার খুলবে।';
  }

  @override
  String get gsCompanyJoinedNote =>
      'শুধু আপনার প্রতিষ্ঠানের অ্যাডমিনই কোম্পানির বিবরণ সম্পাদনা করতে পারেন।';

  @override
  String get gsCompanyEditSub =>
      'আপনার আইনি ব্যবসায়িক বিবরণ হালনাগাদ করুন। পরিবর্তনগুলো প্ল্যাটফর্মের নিয়ম অনুযায়ী যাচাই হয়।';

  @override
  String get gsSaveChanges => 'পরিবর্তন সংরক্ষণ করুন';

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
