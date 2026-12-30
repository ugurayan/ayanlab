// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'अयनलैब अकाउंटिंग';

  @override
  String get appTagline => 'छोटे अमेरिकी व्यवसायों के लिए बिक्री कर';

  @override
  String get commonLanguage => 'Language';

  @override
  String get commonUnexpectedError => 'कुछ गलत हो गया. कृपया पुन: प्रयास करें।';

  @override
  String get commonSave => 'बचाना';

  @override
  String get commonCancel => 'रद्द करना';

  @override
  String get commonRemove => 'Remove';

  @override
  String get commonAdd => 'जोड़ें';

  @override
  String get commonSelect => 'Select';

  @override
  String get commonYes => 'हां';

  @override
  String get commonNo => 'नहीं';

  @override
  String get commonNone => '—';

  @override
  String get commonOnFile => 'फ़ाइल पर';

  @override
  String get navDashboard => 'डैशबोर्ड';

  @override
  String get navInvoices => 'चालान';

  @override
  String get navCustomers => 'ग्राहक';

  @override
  String get navProducts => 'उत्पाद';

  @override
  String get navReports => 'बिक्री कर';

  @override
  String get navSettings => 'सेटिंग्स';

  @override
  String get dashboardTitle => 'डैशबोर्ड';

  @override
  String get dashboardOpenReceivable => 'प्राप्य खोलें';

  @override
  String get dashboardOpenInvoices => 'भुगतान न किए गए चालान';

  @override
  String get dashboardTaxCollected => 'कर एकत्रित (सभी चालान)';

  @override
  String get statusDraft => 'ड्राफ्ट';

  @override
  String get statusSent => 'Sent';

  @override
  String get statusPartiallyPaid => 'आंशिक रूप से भुगतान किया गया';

  @override
  String get statusPaid => 'भुगतान किया गया';

  @override
  String get statusVoid => 'शून्य';

  @override
  String get invoicesTitle => 'चालान';

  @override
  String get invoicesNew => 'नया चालान';

  @override
  String get invoicesColNumber => 'नहीं.';

  @override
  String get invoicesColDate => 'दिनांक';

  @override
  String get invoicesColState => 'राज्य';

  @override
  String get invoicesColStatus => 'स्थिति';

  @override
  String get invoicesColTax => 'टैक्स';

  @override
  String get invoicesColTotal => 'कुल';

  @override
  String get invoicesColBalance => 'संतुलन';

  @override
  String get invoicesEmpty => 'अभी तक कोई चालान नहीं।';

  @override
  String get invoicesSend => 'Send';

  @override
  String get invoicesRecordPayment => 'रिकॉर्ड भुगतान';

  @override
  String get invoicesPaymentAmountPrompt => 'भुगतान राशि';

  @override
  String get invoiceFormTitle => 'नया चालान';

  @override
  String get invoiceFormCustomer => 'ग्राहक';

  @override
  String get invoiceFormIssueDate => 'चालान की तारीख';

  @override
  String get invoiceFormColProduct => 'उत्पाद';

  @override
  String get invoiceFormColDescription => 'विवरण';

  @override
  String get invoiceFormColQty => 'मात्रा';

  @override
  String get invoiceFormColUnitPrice => 'यूनिट मूल्य';

  @override
  String get invoiceFormColTaxable => 'करयोग्य';

  @override
  String get invoiceFormAddLine => 'लाइन जोड़ें';

  @override
  String get invoiceFormRemoveLine => 'Remove';

  @override
  String get invoiceFormSubtotal => 'सबटोटल';

  @override
  String get invoiceFormStateTax => 'राज्य कर';

  @override
  String get invoiceFormLocalTax => 'स्थानीय कर';

  @override
  String get invoiceFormTotal => 'कुल';

  @override
  String get invoiceFormTaxHint =>
      'टैक्स की गणना के लिए एक ग्राहक का चयन करें।';

  @override
  String get invoiceFormSaveDraft => 'ड्राफ्ट के रूप में सहेजें';

  @override
  String get invoiceFormDiscard => 'त्याग दें';

  @override
  String get customersTitle => 'ग्राहक';

  @override
  String get customersAdd => 'ग्राहक जोड़ें';

  @override
  String get customersFieldName => 'नाम';

  @override
  String get customersFieldEmail => 'ईमेल';

  @override
  String get customersFieldShipState => 'शिपिंग स्थिति';

  @override
  String get customersFieldShipCity => 'शिपिंग शहर';

  @override
  String get customersFieldShipZip => 'ज़िप कोड';

  @override
  String get customersFieldExemption => 'छूट प्रमाण पत्र';

  @override
  String get customersColName => 'नाम';

  @override
  String get customersColEmail => 'ईमेल';

  @override
  String get customersColShipState => 'शिपिंग स्थिति';

  @override
  String get customersColExempt => 'छूट';

  @override
  String get productsTitle => 'उत्पाद';

  @override
  String get productsAdd => 'उत्पाद जोड़ें';

  @override
  String get productsFieldName => 'नाम';

  @override
  String get productsFieldUnitPrice => 'यूनिट मूल्य';

  @override
  String get productsFieldTaxable => 'करयोग्य';

  @override
  String get productsColName => 'नाम';

  @override
  String get productsColUnitPrice => 'यूनिट मूल्य';

  @override
  String get productsColTaxable => 'करयोग्य';

  @override
  String get reportsTitle => 'बिक्री कर रिपोर्ट';

  @override
  String get reportsFrom => 'From';

  @override
  String get reportsTo => 'To';

  @override
  String get reportsRun => 'रिपोर्ट प्राप्त करें';

  @override
  String get reportsColState => 'राज्य';

  @override
  String get reportsColInvoices => 'चालान';

  @override
  String get reportsColSales => 'Sales';

  @override
  String get reportsColStateTax => 'राज्य कर';

  @override
  String get reportsColLocalTax => 'स्थानीय कर';

  @override
  String get reportsColTotalTax => 'कुल कर';

  @override
  String get reportsEmpty => 'इस अवधि के लिए कोई डेटा नहीं।';

  @override
  String get settingsTitle => 'बिजनेस सेटिंग्स';

  @override
  String get settingsNote =>
      'उन राज्यों को चुनें जहां आपको बिक्री कर जमा करना है।';

  @override
  String get settingsFieldName => 'व्यवसाय का नाम';

  @override
  String get settingsFieldState => 'गृह राज्य (2 अक्षर)';

  @override
  String get settingsFieldNexus => 'बिक्री कर स्थिति (अल्पविराम से अलग)';

  @override
  String settingsSaved(String name, String nexus, String state) {
    return 'सहेजा गया: $name · $state · बिक्री कर स्थिति: $nexus';
  }

  @override
  String get invoiceFormProductOptional => 'उत्पाद (वैकल्पिक)';

  @override
  String get invoiceFormSaving => 'बचाया जा रहा है…';

  @override
  String mobilePaymentRecorded(String amount, String number) {
    return '$number: $amount एकत्रित';
  }

  @override
  String mobileLoadFailed(String error) {
    return 'लोड नहीं हो सका: $error';
  }

  @override
  String mobileInvoiceSubtitle(String date, String state, String tax) {
    return '$date · $state · टैक्स $tax';
  }

  @override
  String get dashboardPanelReceivables => 'प्राप्य';

  @override
  String get dashboardPanelTax => 'बिक्री कर';

  @override
  String get dashboardGaugeCollected => 'संकलित';

  @override
  String get dashboardGaugeOverdue => 'Overdue';

  @override
  String get dashboardStatUnpaid => 'अवैतनिक शेष';

  @override
  String get dashboardStatOverdue => 'अतिदेय शेष';

  @override
  String get dashboardStatInvoices => 'चालान जारी';

  @override
  String get dashboardStatTax => 'जारी चालान पर टैक्स';

  @override
  String get dashboardPanelCollections => 'अपेक्षित संग्रह';

  @override
  String get dashboardPanelMonthly => 'चालान किया गया बनाम एकत्र किया गया';

  @override
  String get dashboardPanelTaxStates => 'राज्य द्वारा बिक्री कर';

  @override
  String get dashboardKpiOverdue => 'Overdue';

  @override
  String get dashboardKpiCollected => 'संकलित';

  @override
  String get dashboardKpiUnpaid => 'अवैतनिक';

  @override
  String get dashboardChartWeekTitle => 'अगले 12 सप्ताह, नियत तारीख तक';

  @override
  String get dashboardChartOverdueBucket => 'Overdue';

  @override
  String get dashboardLegendInvoiced => 'चालान किया गया';

  @override
  String get dashboardLegendCollected => 'संकलित';

  @override
  String get dashboardLegendExpected => 'अपेक्षित';

  @override
  String get dashboardNoData => 'अभी तक कोई डेटा नहीं.';

  @override
  String get dashboardStateUnknown => 'कोई राज्य नहीं';

  @override
  String get settingsAccountTitle => 'खाता';

  @override
  String get settingsAccountNote =>
      'इस खाते के लिए कार्यस्थान प्रोफ़ाइल। साइन-इन अभी तक कनेक्ट नहीं हुआ है.';

  @override
  String get settingsBusinessTitle => 'व्यावसायिक विवरण';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsOpen => 'नोटिफिकेशन खोलें';

  @override
  String get notificationsEmpty => 'कोई अतिदेय चालान नहीं।';

  @override
  String notificationsOverdue(String amount, String number) {
    return '$number अतिदेय है: $amount देय';
  }

  @override
  String get navStockGroup => 'स्टॉक';

  @override
  String get navWarehouses => 'गोदाम';

  @override
  String get navTransfers => 'ट्रांसफर';

  @override
  String get navDeliveriesOut => 'आउटगोइंग डिलीवरी';

  @override
  String get navDeliveriesIn => 'आने वाली डिलीवरी';

  @override
  String get navPriceLists => 'मूल्य सूची';

  @override
  String get navMovements => 'स्टॉक इतिहास';

  @override
  String get navStockReport => 'स्टॉक रिपोर्ट';

  @override
  String get stockProductsTitle => 'उत्पाद एवं सेवाएँ';

  @override
  String get stockWarehousesTitle => 'गोदाम';

  @override
  String get stockTransfersTitle => 'वेयरहाउस स्थानांतरण';

  @override
  String get stockDeliveriesOutTitle => 'आउटगोइंग डिलीवरी नोट्स';

  @override
  String get stockDeliveriesInTitle => 'आने वाले डिलीवरी नोट';

  @override
  String get stockPriceListsTitle => 'मूल्य सूची';

  @override
  String get stockHistoryTitle => 'स्टॉक इतिहास';

  @override
  String get stockReportTitle => 'हाथ पर स्टॉक';

  @override
  String get stockHistoryEmpty => 'अभी स्टॉक में कोई हलचल नहीं।';

  @override
  String get stockFieldSku => 'एसकेयू';

  @override
  String get stockFieldBarcode => 'बारकोड';

  @override
  String get stockFieldCategory => 'Category';

  @override
  String get stockFieldUnit => 'माप की इकाई';

  @override
  String get stockFieldPurchasePrice => 'खरीद मूल्य';

  @override
  String get stockFieldTrack => 'स्टॉक ट्रैक करें';

  @override
  String get stockFieldOpeningStock => 'ओपनिंग स्टॉक';

  @override
  String get stockFieldOpeningWarehouse => 'स्टॉक गोदाम खोलना';

  @override
  String get stockFieldCritical => 'महत्वपूर्ण स्टॉक स्तर';

  @override
  String get stockFieldCriticalAlert => 'स्टॉक कम होने पर अलर्ट करें';

  @override
  String get stockChooseWarehouse => 'गोदाम चुनें';

  @override
  String get stockChooseCustomer => 'ग्राहक चुनें';

  @override
  String get stockChooseProduct => 'उत्पाद चुनें';

  @override
  String get stockAddWarehouse => 'गोदाम जोड़ें';

  @override
  String get stockFieldWarehouseName => 'वेयरहाउस का नाम';

  @override
  String get stockFieldAddress => 'पता';

  @override
  String get stockFieldState => 'राज्य';

  @override
  String get stockFieldFromWarehouse => 'गोदाम से';

  @override
  String get stockFieldToWarehouse => 'गोदाम तक';

  @override
  String get stockFieldDeliveredBy => 'द्वारा वितरित';

  @override
  String get stockFieldReceivedBy => 'द्वारा प्राप्त किया गया';

  @override
  String get stockFieldIssueDate => 'दिनांक';

  @override
  String get stockCreateTransfer => 'ट्रांसफर बनाएं';

  @override
  String get stockFieldShipFrom => 'गोदाम से जहाज';

  @override
  String get stockFieldReceiveInto => 'गोदाम में प्राप्त करें';

  @override
  String get stockFieldCustomer => 'ग्राहक';

  @override
  String get stockFieldCounterpartyOut => 'ग्राहक का नाम';

  @override
  String get stockFieldCounterpartyIn => 'आपूर्तिकर्ता का नाम';

  @override
  String get stockFieldTitle => 'शीर्षक';

  @override
  String get stockFieldShipAddress => 'शिपिंग पता';

  @override
  String get stockFieldCity => 'शहर';

  @override
  String get stockFieldZip => 'ज़िप कोड';

  @override
  String get stockFieldDeliveryMethod => 'शिपिंग विधि';

  @override
  String get stockMethodCarrier => 'वाहक';

  @override
  String get stockMethodCourier => 'कूरियर';

  @override
  String get stockFieldDriver => 'ड्राइवर का नाम';

  @override
  String get stockFieldVehiclePlate => 'वाहन प्लेट';

  @override
  String get stockCreateDeliveryOut => 'आउटगोइंग डिलीवरी नोट बनाएं';

  @override
  String get stockCreateDeliveryIn => 'इनकमिंग डिलीवरी नोट बनाएं';

  @override
  String get stockFieldListName => 'मूल्य सूची का नाम';

  @override
  String get stockFieldScope => 'छूट लागू होती है';

  @override
  String get stockScopeAll => 'सभी उत्पाद';

  @override
  String get stockScopeCategory => 'ए श्रेणी';

  @override
  String get stockScopeSelected => 'चयनित उत्पाद';

  @override
  String get stockFieldBulkDiscount => 'छूट %';

  @override
  String get stockColSelect => 'Select';

  @override
  String get stockColDiscount => 'छूट %';

  @override
  String get stockColNewPrice => 'नई कीमत';

  @override
  String get stockCreatePriceList => 'मूल्य सूची बनाएं';

  @override
  String get stockColProduct => 'उत्पाद';

  @override
  String get stockColQuantity => 'मात्रा';

  @override
  String get stockAddLine => 'लाइन जोड़ें';

  @override
  String get stockColNumber => 'संख्या';

  @override
  String get stockColDate => 'दिनांक';

  @override
  String get stockColFrom => 'From';

  @override
  String get stockColTo => 'To';

  @override
  String get stockColMovement => 'आंदोलन';

  @override
  String get stockColWarehouse => 'गोदाम';

  @override
  String get stockColCounterparty => 'ग्राहक/आपूर्तिकर्ता';

  @override
  String get stockColSku => 'एसकेयू';

  @override
  String get stockColProductCode => 'उत्पाद';

  @override
  String get stockColOnHand => 'हाथ पर';

  @override
  String get stockColCostValue => 'लागत मूल्य';

  @override
  String get stockColSaleValue => 'बिक्री मूल्य';

  @override
  String get stockColProfit => 'संभावित लाभ';

  @override
  String get stockTotalSaleValue => 'अनुमानित बिक्री मूल्य';

  @override
  String get stockTotalCostValue => 'अनुमानित लागत मूल्य';

  @override
  String get stockTotalProfit => 'संभावित लाभ';

  @override
  String get stockUnitEach => 'प्रत्येक';

  @override
  String get stockUnitBox => 'बॉक्स';

  @override
  String get stockUnitPair => 'जोड़ी';

  @override
  String get stockUnitPound => 'पाउंड';

  @override
  String get stockUnitKilogram => 'किलोग्राम';

  @override
  String get stockUnitLiter => 'लीटर';

  @override
  String get stockUnitHour => 'घंटा';

  @override
  String get stockTypeOpening => 'ओपनिंग स्टॉक';

  @override
  String get stockTypeDeliveryOut => 'आउटगोइंग डिलीवरी';

  @override
  String get stockTypeDeliveryIn => 'आने वाली डिलीवरी';

  @override
  String get stockTypeTransferOut => 'ट्रांसफर करें';

  @override
  String get stockTypeTransferIn => 'ट्रांसफर करें';

  @override
  String get navCash => 'नकद और बैंक';

  @override
  String get navTemplates => 'टेम्पलेट्स';

  @override
  String get cashTitle => 'नकद और बैंक';

  @override
  String get cashReportTitle => 'कैश/बैंक रिपोर्ट';

  @override
  String get cashAccountsTitle => 'खाता';

  @override
  String get cashPeriodDay => 'दिन';

  @override
  String get cashPeriodWeek => 'सप्ताह';

  @override
  String get cashPeriodMonth => 'महीना';

  @override
  String get cashPeriodYear => 'वर्ष';

  @override
  String get cashTotalInflow => 'कुल नकद';

  @override
  String get cashTotalBalance => 'कुल संतुलन';

  @override
  String get cashColName => 'खाता';

  @override
  String get cashColType => 'Type';

  @override
  String get cashColInflow => 'कैश इन';

  @override
  String get cashColBalance => 'संतुलन';

  @override
  String get cashReportEmpty => 'अभी तक कोई खाता नहीं।';

  @override
  String get cashTypeCash => 'नकद';

  @override
  String get cashTypeBank => 'बैंक';

  @override
  String get cashFieldName => 'खाता नाम';

  @override
  String get cashFieldType => 'Type';

  @override
  String get cashFieldCurrency => 'Currency';

  @override
  String get cashFieldOpeningBalance => 'ओपनिंग बैलेंस';

  @override
  String get cashFieldOpeningDate => 'उद्घाटन तिथि';

  @override
  String get cashAdd => 'खाता सहेजें';

  @override
  String get cashColCurrency => 'Currency';

  @override
  String get cashColOpening => 'ओपनिंग बैलेंस';

  @override
  String get cashColOpeningDate => 'उद्घाटन तिथि';

  @override
  String get cashColActive => 'सक्रिय';

  @override
  String get cashDeactivate => 'निष्क्रिय करें';

  @override
  String get cashActivate => 'सक्रिय करें';

  @override
  String get cashEmpty => 'अभी तक कोई खाता नहीं।';

  @override
  String get templatesTitle => 'दस्तावेज़ टेम्पलेट';

  @override
  String get templatesTypeInvoice => 'इनवॉइस टेम्प्लेट';

  @override
  String get templatesTypeQuote => 'उद्धरण टेम्पलेट';

  @override
  String get templatesFieldName => 'टेम्पलेट का नाम';

  @override
  String get templatesFieldTitle => 'दस्तावेज़ शीर्षक';

  @override
  String get templatesFieldHeader => 'हेडर नोट';

  @override
  String get templatesFieldFooter => 'फुटर नोट';

  @override
  String get templatesFieldTaxBreakdown => 'टैक्स विवरण दिखाएं';

  @override
  String get templatesFieldDefault => 'डिफ़ॉल्ट के रूप में सेट करें';

  @override
  String get templatesAdd => 'टेम्पलेट सहेजें';

  @override
  String get templatesColName => 'टेम्पलेट';

  @override
  String get templatesColTitle => 'शीर्षक';

  @override
  String get templatesColFooter => 'फुटर नोट';

  @override
  String get templatesColTaxBreakdown => 'टैक्स ब्रेकडाउन';

  @override
  String get templatesColDefault => 'डिफ़ॉल्ट';

  @override
  String get templatesDefaultBadge => 'डिफ़ॉल्ट';

  @override
  String get templatesMakeDefault => 'डिफ़ॉल्ट बनाएं';

  @override
  String get templatesEmpty => 'अभी तक कोई टेम्पलेट नहीं।';

  @override
  String get navQuotes => 'उद्धरण';

  @override
  String get quotesTitle => 'उद्धरण';

  @override
  String get quotesNew => 'नया उद्धरण';

  @override
  String get quotesFormTitle => 'नया उद्धरण';

  @override
  String get quotesEmpty => 'अभी तक कोई उद्धरण नहीं।';

  @override
  String get quotesColNumber => 'उद्धरण';

  @override
  String get quotesColCustomer => 'ग्राहक';

  @override
  String get quotesColDate => 'दिनांक';

  @override
  String get quotesColStatus => 'स्थिति';

  @override
  String get quotesColTotal => 'कुल';

  @override
  String get quotesColProduct => 'उत्पाद';

  @override
  String get quotesColDescription => 'विवरण';

  @override
  String get quotesColQty => 'मात्रा';

  @override
  String get quotesColUnitPrice => 'यूनिट मूल्य';

  @override
  String get quotesColTaxable => 'करयोग्य';

  @override
  String get quotesStatusDraft => 'ड्राफ्ट';

  @override
  String get quotesStatusSent => 'Sent';

  @override
  String get quotesStatusAccepted => 'Accepted';

  @override
  String get quotesStatusRejected => 'Rejected';

  @override
  String get quotesStatusConverted => 'चालान में परिवर्तित';

  @override
  String get quotesSend => 'Send';

  @override
  String get quotesAccept => 'Accept';

  @override
  String get quotesReject => 'Reject';

  @override
  String get quotesConvert => 'इनवॉइस में कनवर्ट करें';

  @override
  String get quotesConvertedNote => 'चालान किया गया';

  @override
  String get quotesFieldCustomer => 'ग्राहक';

  @override
  String get quotesFieldTitle => 'उद्धरण शीर्षक';

  @override
  String get quotesFieldIssueDate => 'जारी तिथि';

  @override
  String get quotesFieldValidUntil => 'तक वैध';

  @override
  String get quotesFieldConditions => 'शर्तें';

  @override
  String get quotesAddLine => 'लाइन जोड़ें';

  @override
  String get quotesTotalEstimate => 'अनुमानित कुल';

  @override
  String get quotesSave => 'उद्धरण सहेजें';

  @override
  String get quotesConvertedMsg => 'चालान में परिवर्तित';

  @override
  String get navSalesReport => 'बिक्री रिपोर्ट';

  @override
  String get navCollectionsReport => 'संग्रह रिपोर्ट';

  @override
  String get navIncomeReport => 'आय एवं व्यय';

  @override
  String get salesReportTitle => 'बिक्री रिपोर्ट';

  @override
  String get salesReportWithTax => 'कर शामिल';

  @override
  String get salesReportWithoutTax => 'करों को बाहर रखा गया';

  @override
  String get salesReportColAmount => 'Amount';

  @override
  String get salesReportEmpty => 'इस अवधि में कोई चालान नहीं।';

  @override
  String get salesReportTotal => 'कुल';

  @override
  String get collectionsTitle => 'संग्रह रिपोर्ट';

  @override
  String get collectionsUnplanned => 'अनियोजित';

  @override
  String get collectionsOverdue => 'Overdue';

  @override
  String get collectionsCollected => 'अवधि में संकलित';

  @override
  String get collectionsAvgOverdue => 'औसत. अतिदेय';

  @override
  String get collectionsDays => 'दिन';

  @override
  String get collectionsColBucket => 'बाल्टी';

  @override
  String get collectionsColCount => 'चालान';

  @override
  String get collectionsColAmount => 'ओपन बैलेंस';

  @override
  String get collectionsBucketUnplanned => 'अनियोजित (कोई नियत तिथि नहीं)';

  @override
  String get collectionsBucketCurrent => 'वर्तमान';

  @override
  String get collectionsBucketDays130 => '1-30 दिन अतिदेय';

  @override
  String get collectionsBucketDays3160 => '31–60 दिन अतिदेय';

  @override
  String get collectionsBucketDays6190 => '61–90 दिन अतिदेय';

  @override
  String get collectionsBucketDays91120 => '91–120 दिन अतिदेय';

  @override
  String get collectionsBucketDays120Plus => '120+ दिन अतिदेय';

  @override
  String get incomeReportTitle => 'आय एवं व्यय रिपोर्ट';

  @override
  String get incomeReportIncome => 'आय (चालान किया गया)';

  @override
  String get incomeReportCollected => 'संकलित';

  @override
  String get incomeReportExpenses => 'खर्च';

  @override
  String get incomeReportNoExpenseModule =>
      'व्यय ट्रैकिंग अभी उपलब्ध नहीं है, इसलिए व्यय शामिल नहीं हैं।';

  @override
  String get navReportsHub => 'रिपोर्ट';

  @override
  String get navGroupSales => 'Sales';

  @override
  String get navGroupFinance => 'वित्त';

  @override
  String get navGroupStock => 'स्टॉक';

  @override
  String get loginTitle => 'दाखिल करना';

  @override
  String get loginSubtitle => 'अपने अयानलैब प्लेटफ़ॉर्म खाते का उपयोग करें।';

  @override
  String get loginEmail => 'ईमेल';

  @override
  String get loginPassword => 'पासवर्ड';

  @override
  String get loginSubmit => 'दाखिल करना';

  @override
  String get loginSigningIn => 'इन कर रहे हैं…';

  @override
  String get loginFailed => 'अमान्य ईमेल या पासवर्ड।';

  @override
  String get loginLoadingPermissions => 'आपकी पहुंच लोड हो रही है…';

  @override
  String get navLogout => 'साइन आउट';

  @override
  String get authCreateAccount => 'खाता बनाएं';

  @override
  String get authHaveAccount =>
      'क्या आपके पास पहले से ही एक खाता है? साइन इन करें';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authForgotUsername => 'उपयोगकर्ता नाम भूल गए?';

  @override
  String get authSignupTitle => 'अपना अकाउंट बनाएं';

  @override
  String get authSignupSub =>
      'आपके शामिल होने के बाद आपका व्यवस्थापक आपकी पहुंच प्रदान करता है।';

  @override
  String get authFirstName => 'पहला नाम';

  @override
  String get authLastName => 'उपनाम';

  @override
  String get authPhone => 'मोबाइल फोन (यूएस)';

  @override
  String get authConfirmPassword => 'पासवर्ड की पुष्टि करें';

  @override
  String get authPasswordShort => 'कम से कम 8 अक्षरों का प्रयोग करें।';

  @override
  String get authPasswordMismatch => 'Passwords do not match.';

  @override
  String get authSignupDone =>
      'खाता बनाया गया. इसकी पुष्टि करने के लिए अपना ईमेल जांचें, फिर साइन इन करें।';

  @override
  String get authForgotTitle => 'अपना पासवर्ड रीसेट करें';

  @override
  String get authForgotSub =>
      'अपना ईमेल या मोबाइल दर्ज करें। यदि कोई खाता मौजूद है, तो हम एक रीसेट लिंक भेजते हैं।';

  @override
  String get authSendLink => 'रीसेट लिंक भेजें';

  @override
  String get authSentGeneric =>
      'यदि कोई खाता मौजूद है, तो हमने उसे निर्देश भेजे हैं। अपने ईमेल में लिंक खोलें, या नीचे कोड पेस्ट करें।';

  @override
  String get authEmailOrPhone => 'ईमेल या मोबाइल';

  @override
  String get authBackToLogin => 'साइन इन करने के लिए वापस जाएँ';

  @override
  String get authResetTitle => 'नया पासवर्ड चुनें';

  @override
  String get authResetSub =>
      'अपने ईमेल से कोड पेस्ट करें और एक नया पासवर्ड चुनें।';

  @override
  String get authResetToken => 'कोड रीसेट करें';

  @override
  String get authNewPassword => 'नया पासवर्ड';

  @override
  String get authResetSubmit => 'नया पासवर्ड सेट करें';

  @override
  String get authResetDone =>
      'पासवर्ड अपडेट किया गया। अपने नए पासवर्ड से साइन इन करें.';

  @override
  String get authUsernameTitle => 'अपना उपयोगकर्ता नाम भूल गए?';

  @override
  String get authUsernameSub =>
      'अपना ईमेल या मोबाइल दर्ज करें। हम आपका साइन-इन ईमेल फ़ाइल में दिए गए पते पर भेजते हैं।';

  @override
  String get authUsernameSubmit => 'उपयोगकर्ता नाम भेजें';

  @override
  String get authUsernameSent =>
      'यदि कोई खाता मौजूद है, तो हमने उसे उपयोगकर्ता नाम भेजा है।';

  @override
  String get authPendingAccess =>
      'आपके खाते तक अभी तक कोई पहुंच नहीं है। अपने संगठन प्रशासक से एक भूमिका निर्दिष्ट करने के लिए कहें।';

  @override
  String get customersColCompany => 'Company';

  @override
  String get customersColTaxId => 'EIN / SSN';

  @override
  String get customersColCurrency => 'Currency';

  @override
  String get quotesConvertUsdOnly =>
      'अभी केवल USD उद्धरण परिवर्तित किए जा सकते हैं';

  @override
  String get quoteFormNamePlaceholder => 'उदा. वार्षिक लाइसेंस उद्धरण';

  @override
  String get quoteFormCustomer => 'ग्राहक';

  @override
  String get quoteFormCustomerPlaceholder =>
      'ग्राहकों को खोजने के लिए कम से कम 3 अक्षर टाइप करें';

  @override
  String get quoteFormCustomerHint =>
      'नाम, कंपनी, ईमेल या टैक्स आईडी से खोजें।';

  @override
  String get quoteFormTypeMore => 'खोजने के लिए कम से कम 3 अक्षर टाइप करें।';

  @override
  String get quoteFormNoMatch =>
      'कोई मेल खाता ग्राहक नहीं मिला. पैनल से एक नया जोड़ें.';

  @override
  String get quoteFormAddNewCustomer => 'नया ग्राहक जोड़ें';

  @override
  String get quoteFormChangeCustomer => 'बदलें';

  @override
  String get quoteFormTerms => 'शर्तें';

  @override
  String get quoteFormTermSameDay => 'उसी दिन';

  @override
  String quoteFormTermDays(String days) {
    return 'नेट $days';
  }

  @override
  String get quoteFormCurrency => 'Currency';

  @override
  String get quoteFormChangeCurrency => 'मुद्रा बदलें';

  @override
  String quoteFormExchangeRate(String code) {
    return 'विनिमय दर (USD प्रति 1 $code)';
  }

  @override
  String get quoteFormNeedRate => 'इस मुद्रा के लिए विनिमय दर दर्ज करें।';

  @override
  String get quoteFormConditionsPlaceholder =>
      'ग्राहक के लिए वैधता अवधि, भुगतान शर्तें और अन्य नोट।';

  @override
  String get quoteFormColAmount => 'Amount';

  @override
  String get quoteFormSubtotal => 'सबटोटल';

  @override
  String get quoteFormTaxNote => 'बिक्री कर (बचाव पर गणना)';

  @override
  String get quoteFormUsdEquivalent => 'USD समतुल्य';

  @override
  String get customerDrawerTitle => 'ग्राहक जानकारी जोड़ें';

  @override
  String get customerDrawerType => 'Type';

  @override
  String get customerDrawerTypeBusiness => 'व्यवसाय';

  @override
  String get customerDrawerTypeIndividual => 'व्यक्तिगत';

  @override
  String get customerDrawerTypeBusinessNote =>
      'इसमें एलएलसी, निगम, साझेदारी और अन्य सभी कंपनियां शामिल हैं।';

  @override
  String get customerDrawerTypeIndividualNote =>
      'एक व्यक्ति अपने नाम से कार्य कर रहा है।';

  @override
  String get customerDrawerTaxIdEin => 'EIN';

  @override
  String get customerDrawerTaxIdSsn => 'एसएसएन';

  @override
  String get customerDrawerTaxIdInvalid => '9 अंक दर्ज करें।';

  @override
  String get customerDrawerCompanyName => 'Company name';

  @override
  String get customerDrawerShortName => 'प्रदर्शन नाम';

  @override
  String get customerDrawerFullName => 'पूरा नाम';

  @override
  String get customerDrawerPhone => 'फ़ोन';

  @override
  String get customerDrawerEmail => 'ईमेल';

  @override
  String get customerDrawerAddress => 'पता';

  @override
  String get customerDrawerForeignAddress =>
      'पता संयुक्त राज्य अमेरिका के बाहर का है';

  @override
  String get customerDrawerZip => 'ज़िप कोड';

  @override
  String get customerDrawerCity => 'शहर';

  @override
  String get customerDrawerStateCounty => 'राज्य, काउंटी';

  @override
  String get customerDrawerState => 'राज्य';

  @override
  String get customerDrawerCounty => 'काउंटी';

  @override
  String get customerDrawerExemption => 'बिक्री कर छूट प्रमाणपत्र';

  @override
  String get customerDrawerCurrency => 'Currency';

  @override
  String get customerDrawerRateType => 'विनिमय दर';

  @override
  String get customerDrawerRateBuy => 'खरीदें';

  @override
  String get customerDrawerRateSell => 'बेचें';

  @override
  String get customerDrawerOk => 'ठीक है';

  @override
  String get commonLoading => 'लोड हो रहा है...';

  @override
  String get navTransferApprovals => 'अनुमोदन स्थानांतरण';

  @override
  String get whTitle => 'गोदाम';

  @override
  String get whAdd => 'गोदाम जोड़ें';

  @override
  String get whSearch => 'नाम या पते से खोजें';

  @override
  String get whColName => 'गोदाम';

  @override
  String get whColAddress => 'पता';

  @override
  String get whColProducts => 'उत्पाद';

  @override
  String get whColUnits => 'स्टॉक में इकाइयाँ';

  @override
  String get whColValue => 'बिक्री मूल्य (कर को छोड़कर)';

  @override
  String get whEmpty => 'अभी तक कोई गोदाम नहीं है।';

  @override
  String get whNoMatch => 'कोई भी गोदाम आपकी खोज से मेल नहीं खाता।';

  @override
  String get whDefaultBadge => 'डिफ़ॉल्ट';

  @override
  String get whInactiveBadge => 'निष्क्रिय';

  @override
  String get whNewTitle => 'नया गोदाम';

  @override
  String get whEditTitle => 'गोदाम संपादित करें';

  @override
  String get whEdit => 'संपादन करना';

  @override
  String get whBack => 'वापस';

  @override
  String get whCancel => 'रद्द करना';

  @override
  String get whSave => 'बचाना';

  @override
  String get whSectionInfo => 'गोदाम';

  @override
  String get whFieldName => 'आधिकारिक नाम';

  @override
  String get whFieldDisplayName => 'प्रदर्शन नाम';

  @override
  String get whFieldDisplayHint =>
      'सूचियों में दिखाया गया है। आधिकारिक नाम का उपयोग करने के लिए इसे खाली छोड़ दें।';

  @override
  String get whSectionAddress => 'पता';

  @override
  String get whSearchLabel => 'खोज पता (Google)';

  @override
  String get whSearchPlaceholder =>
      'किसी सड़क का पता टाइप करना प्रारंभ करें...';

  @override
  String get whSearchHint =>
      'कम से कम 3 अक्षर टाइप करें। पता फ़ील्ड भरने के लिए कोई परिणाम चुनें.';

  @override
  String get whFieldAddress1 => 'पता पंक्ति 1';

  @override
  String get whFieldAddress2 => 'पता पंक्ति 2';

  @override
  String get whFieldAddress2Hint => 'कमरा, फर्श, सुइट, आदि।';

  @override
  String get whFieldCity => 'शहर';

  @override
  String get whFieldState => 'राज्य';

  @override
  String get whFieldZip => 'ज़िप कोड';

  @override
  String get whSectionMore => 'वेयरहाउस विवरण';

  @override
  String get whFieldDescription => 'विवरण';

  @override
  String get whFieldDefault =>
      'डिफ़ॉल्ट वेयरहाउस (उपयोग तब किया जाता है जब लेनदेन में कोई वेयरहाउस नहीं होता है)';

  @override
  String get whFieldActive => 'सक्रिय';

  @override
  String get whAddressHeading => 'पता';

  @override
  String get whNoAddress => 'फ़ाइल पर कोई पता नहीं।';

  @override
  String get whTabProducts => 'उत्पाद';

  @override
  String get whTabHistory => 'स्टॉक इतिहास';

  @override
  String get whColProduct => 'उत्पाद का नाम';

  @override
  String get whColOnHand => 'स्टॉक मात्रा';

  @override
  String get whColCost => 'खरीदारी (कर को छोड़कर)';

  @override
  String get whColSale => 'बिक्री (कर को छोड़कर)';

  @override
  String get whProductsEmpty => 'इस गोदाम में कोई उत्पाद नहीं है।';

  @override
  String get whColDate => 'दिनांक';

  @override
  String get whColMovement => 'आंदोलन';

  @override
  String get whColQuantity => 'मात्रा';

  @override
  String get whColReference => 'Reference';

  @override
  String get whHistoryEmpty => 'अभी स्टॉक में कोई हलचल नहीं।';

  @override
  String get trNew => 'नया स्थानांतरण';

  @override
  String get trNewTitle => 'नया गोदाम स्थानांतरण';

  @override
  String get trEditTitle => 'गोदाम स्थानांतरण संपादित करें';

  @override
  String get trBack => 'वापस';

  @override
  String get trEdit => 'संपादन करना';

  @override
  String get trPrint => 'प्रिंट करें';

  @override
  String get trSaveNew => 'ट्रांसफर सहेजें';

  @override
  String get trSaveEdit => 'परिवर्तन सहेजें';

  @override
  String get trApprovalsTitle => 'अनुमोदन स्थानांतरण';

  @override
  String get trFilterLabel => 'स्थिति के अनुसार स्थानांतरण फ़िल्टर करें';

  @override
  String get trFilterAll => 'सभी';

  @override
  String get trEmpty => 'कोई भी स्थानांतरण इस फ़िल्टर से मेल नहीं खाता।';

  @override
  String get trColTitle => 'शीर्षक';

  @override
  String get trColStatus => 'स्थिति';

  @override
  String get trFieldTitle => 'ट्रांसफर नाम';

  @override
  String get trFieldIssueDate => 'पर बनाया गया';

  @override
  String get trFieldShipAt => 'पर भेजा गया';

  @override
  String get trStatusInProgress => 'प्रगति पर';

  @override
  String get trStatusChangesRequested => 'परिवर्तन का अनुरोध किया गया';

  @override
  String get trStatusApproved => 'स्वीकृत';

  @override
  String get trStatusCompleted => 'Completed';

  @override
  String get trStatusRejected => 'Rejected';

  @override
  String get trApprove => 'स्वीकृत';

  @override
  String get trRequestChanges => 'परिवर्तन का अनुरोध करें';

  @override
  String get trReject => 'Reject';

  @override
  String get trComplete => 'भेजा गया के रूप में चिह्नित करें (पूर्ण)';

  @override
  String get trCompleteHint =>
      'स्वीकृत. जब माल स्रोत गोदाम से निकल जाए, तो स्टॉक को अपडेट करने के लिए स्थानांतरण पूर्ण हो गया चिह्नित करें।';

  @override
  String get trNoteLabel => 'नोट (परिवर्तन या अस्वीकृति के लिए आवश्यक)';

  @override
  String get trNoteRequiredChanges =>
      'वर्णन करें कि क्या सुधार करने की आवश्यकता है।';

  @override
  String get trNoteRequiredReject =>
      'स्थानान्तरण अस्वीकार करने का कारण बतायें।';

  @override
  String get trLastNote => 'अंतिम नोट';

  @override
  String get trResubmitHint =>
      'अनुमोदन के लिए वापस भेजने के लिए स्थानांतरण को संपादित करें और सहेजें।';

  @override
  String get trEventsHeading => 'इतिहास';

  @override
  String get trEventCreated => 'बनाया था';

  @override
  String get trEventUpdated => 'संपादित';

  @override
  String get trEventResubmitted => 'अनुमोदन के लिए पुनः सबमिट किया गया';

  @override
  String get trEventApproved => 'स्वीकृत';

  @override
  String get trEventChangesRequested => 'परिवर्तन का अनुरोध किया गया';

  @override
  String get trEventRejected => 'Rejected';

  @override
  String get trEventCompleted => 'पूर्ण (स्टॉक स्थानांतरित)';

  @override
  String get trSlipTitle => 'वेयरहाउस ट्रांसफर स्लिप';

  @override
  String get trApprovedBy => 'पर स्वीकृत';

  @override
  String get navDeliveryApprovals => 'डिलीवरी अनुमोदन';

  @override
  String get whFieldCode => 'वेयरहाउस कोड';

  @override
  String get whFieldCodeHint =>
      'छोटा अद्वितीय कोड, उदाहरण के लिए WH-001। एक उत्पन्न करने के लिए खाली छोड़ें.';

  @override
  String get whFieldType => 'वेयरहाउस प्रकार';

  @override
  String get whFieldContactName => 'संपर्क व्यक्ति';

  @override
  String get whFieldContactPhone => 'फ़ोन से संपर्क करें';

  @override
  String get whFieldNegative =>
      'स्टॉक को नकारात्मक होने दें (शिपमेंट अवरुद्ध नहीं हैं)';

  @override
  String get whNegativeAllowed => 'नकारात्मक स्टॉक की अनुमति';

  @override
  String get whTypeOwn => 'खुद का गोदाम';

  @override
  String get whTypeWarehouseOnly => 'केवल गोदाम';

  @override
  String get whTypeThirdParty => 'तृतीय-पक्ष (3पीएल)';

  @override
  String get whTypeTransit => 'पारगमन / खेप';

  @override
  String get dlApprovalsTitle => 'डिलीवरी नोट अनुमोदन';

  @override
  String get dlNewOut => 'नया आउटगोइंग डिलीवरी नोट';

  @override
  String get dlNewIn => 'नया आने वाला डिलीवरी नोट';

  @override
  String get dlColDirection => 'Direction';

  @override
  String get dlDirOut => 'आउटगोइंग';

  @override
  String get dlDirIn => 'आनेवाला';

  @override
  String get dlFormOut => 'आउटगोइंग डिलीवरी नोट';

  @override
  String get dlFormIn => 'आने वाली डिलीवरी नोट';

  @override
  String get dlSaveNew => 'डिलीवरी नोट सहेजें';

  @override
  String get dlSaveEdit => 'परिवर्तन सहेजें';

  @override
  String get dlCompletedHint =>
      'पूरा हुआ। स्टॉक गतिविधियों को दर्ज किया गया है।';

  @override
  String get dlCompleteHintOut =>
      'स्वीकृत. जब माल गोदाम से निकल जाए तो स्टॉक कम करने के लिए नोट पर पूरा का निशान लगा दें।';

  @override
  String get dlCompleteHintIn =>
      'स्वीकृत. जब सामान आ जाए तो स्टॉक जोड़ने के लिए नोट पर पूरा अंकित करें।';

  @override
  String get dlCompleteOut => 'भेजा गया के रूप में चिह्नित करें (पूर्ण)';

  @override
  String get dlCompleteIn => 'प्राप्त के रूप में चिह्नित करें (पूर्ण)';

  @override
  String get dlSlipTitle => 'डिलीवरी नोट';

  @override
  String get dlSignSender => 'द्वारा भेजा गया';

  @override
  String get dlSignReceiver => 'द्वारा प्राप्त किया गया';

  @override
  String get navGroupExpenses => 'खर्च';

  @override
  String get navGroupCash => 'नकद';

  @override
  String get navStockCount => 'स्टॉक गिनती';

  @override
  String get navExpenses => 'खर्च';

  @override
  String get navSuppliers => 'आपूर्तिकर्ता';

  @override
  String get navEmployees => 'कर्मचारी';

  @override
  String get navExpenseReport => 'व्यय रिपोर्ट';

  @override
  String get navPaymentReport => 'भुगतान रिपोर्ट';

  @override
  String get navChecks => 'चेक';

  @override
  String get navCashBankReport => 'नकद और बैंक रिपोर्ट';

  @override
  String get navCashFlow => 'कैश फ्लो रिपोर्ट';

  @override
  String get commonEdit => 'संपादन करना';

  @override
  String get supTitle => 'आपूर्तिकर्ता';

  @override
  String get supSearch => 'नाम, कंपनी या EIN खोजें';

  @override
  String get supEdit => 'आपूर्तिकर्ता संपादित करें';

  @override
  String get supNew => 'नया आपूर्तिकर्ता';

  @override
  String get supName => 'नाम';

  @override
  String get supCompanyName => 'Company name';

  @override
  String get supType => 'Type';

  @override
  String get supTypeBusiness => 'व्यवसाय';

  @override
  String get supTypeIndividual => 'व्यक्तिगत';

  @override
  String get supEin => 'EIN';

  @override
  String get supSsn => 'एसएसएन';

  @override
  String get supEmail => 'ईमेल';

  @override
  String get supPhone => 'फ़ोन';

  @override
  String get supFax => 'फैक्स';

  @override
  String get supAddress => 'पता';

  @override
  String get supCity => 'शहर';

  @override
  String get supState => 'राज्य';

  @override
  String get supZip => 'ज़िप';

  @override
  String get supRouting => 'Routing number';

  @override
  String get supAccount => 'Account number';

  @override
  String get supCurrency => 'Currency';

  @override
  String get supPriceList => 'मूल्य सूची';

  @override
  String get supPriceListBuy => 'खरीद (खरीदें)';

  @override
  String get supPriceListSell => 'बिक्री (बेचना)';

  @override
  String get supOpeningBalance => 'ओपनिंग बैलेंस';

  @override
  String get supContacts => 'संपर्क';

  @override
  String get supContactName => 'संपर्क नाम';

  @override
  String get supAddContact => 'संपर्क जोड़ें';

  @override
  String get supEmpty => 'अभी तक कोई आपूर्तिकर्ता नहीं।';

  @override
  String get empTitle => 'कर्मचारी';

  @override
  String get empEdit => 'कर्मचारी संपादित करें';

  @override
  String get empNew => 'नया कर्मचारी';

  @override
  String get empFullName => 'पूरा नाम';

  @override
  String get empEmail => 'ईमेल';

  @override
  String get empSsn => 'एसएसएन';

  @override
  String get empSsnHint => 'केवल अंतिम 4 अंक संग्रहीत हैं।';

  @override
  String get empRouting => 'Routing number';

  @override
  String get empAccount => 'Account number';

  @override
  String get empCategory => 'Category';

  @override
  String get empActive => 'सक्रिय';

  @override
  String get empInactive => 'निष्क्रिय';

  @override
  String get empEmpty => 'अभी तक कोई कर्मचारी नहीं।';

  @override
  String get expTitle => 'खर्च';

  @override
  String get expNew => 'नया खर्च';

  @override
  String get expEdit => 'खर्च संपादित करें';

  @override
  String get expFilter => 'भुगतान स्थिति के अनुसार फ़िल्टर करें';

  @override
  String get expFilterAll => 'सभी';

  @override
  String get expTitleField => 'शीर्षक';

  @override
  String get expSupplier => 'आपूर्तिकर्ता';

  @override
  String get expEmployee => 'कर्मचारी (जेब से भुगतान)';

  @override
  String get expCategory => 'Category';

  @override
  String get expTags => 'टैग';

  @override
  String get expDate => 'व्यय तिथि';

  @override
  String get expDueDate => 'Due date';

  @override
  String get expTotalWithTax => 'कुल (टैक्स सहित)';

  @override
  String get expTaxRate => 'बिक्री कर दर %';

  @override
  String expPreview(String subtotal, String tax) {
    return 'कुल योग $subtotal · कर $tax';
  }

  @override
  String get expPaymentStatus => 'भुगतान स्थिति';

  @override
  String get expPayAccount => 'खाते से भुगतान किया गया';

  @override
  String get expPayMethod => 'विधि';

  @override
  String get expPayDate => 'भुगतान तिथि';

  @override
  String get expPayAmount => 'Amount';

  @override
  String get expRecordPayment => 'रिकॉर्ड भुगतान';

  @override
  String get expNumber => 'नहीं.';

  @override
  String get expPayee => 'आपूर्तिकर्ता/कर्मचारी';

  @override
  String get expStatus => 'स्थिति';

  @override
  String get expTotal => 'कुल';

  @override
  String get expOpen => 'खुली रकम';

  @override
  String get expSubtotal => 'सबटोटल';

  @override
  String get expTax => 'बिक्री कर';

  @override
  String get expPayments => 'Payments';

  @override
  String get expNoPayments => 'अभी तक कोई भुगतान नहीं।';

  @override
  String get expEmpty => 'इस दृष्टि से कोई व्यय नहीं।';

  @override
  String get expStatusUnpaid => 'भुगतान करना';

  @override
  String get expStatusPaid => 'भुगतान किया गया';

  @override
  String get expStatusEmployeePaid => 'कर्मचारी द्वारा भुगतान';

  @override
  String get chkTitle => 'चेक';

  @override
  String get chkDirection => 'Direction';

  @override
  String get chkDirReceived => 'प्राप्त';

  @override
  String get chkDirIssued => 'जारी';

  @override
  String get chkNumber => 'चेक नं.';

  @override
  String get chkBank => 'बैंक';

  @override
  String get chkFrom => 'से प्राप्त हुआ';

  @override
  String get chkTo => 'को जारी किया गया';

  @override
  String get chkAmount => 'Amount';

  @override
  String get chkDueDate => 'Due date';

  @override
  String get chkAccount => 'खाता';

  @override
  String get chkAdd => 'चेक जोड़ें';

  @override
  String get chkStatus => 'स्थिति';

  @override
  String get chkActions => 'कार्रवाई';

  @override
  String get chkClear => 'साफ़ करें';

  @override
  String get chkBounce => 'बाउंस हो गया';

  @override
  String get chkChooseAccount => 'वह नकद खाता चुनें जिसमें चेक क्लियर होता है।';

  @override
  String get chkEmpty => 'इस दृश्य में कोई जाँच नहीं।';

  @override
  String get chkStatusPending => 'Pending';

  @override
  String get chkStatusCleared => 'साफ़ किया गया';

  @override
  String get chkStatusBounced => 'बाउंस हो गया';

  @override
  String get cashMovementsTitle => 'मैन्युअल नकदी संचलन';

  @override
  String get cashAccount => 'खाता';

  @override
  String get cashDirection => 'Direction';

  @override
  String get cashDirIn => 'में';

  @override
  String get cashDirOut => 'बाहर';

  @override
  String get cashAmount => 'Amount';

  @override
  String get cashDate => 'दिनांक';

  @override
  String get cashDescription => 'विवरण';

  @override
  String get cashAddMovement => 'आंदोलन जोड़ें';

  @override
  String get cashNoMovements => 'इस खाते के लिए कोई हलचल नहीं।';

  @override
  String get rptExpenseTitle => 'व्यय रिपोर्ट';

  @override
  String get rptPaymentTitle => 'भुगतान रिपोर्ट';

  @override
  String get rptCashBankTitle => 'नकद और बैंक रिपोर्ट';

  @override
  String get rptCashFlowTitle => 'नकद प्रवाह पूर्वानुमान';

  @override
  String get rptCashFlowMode => 'पूर्वानुमान अवधि';

  @override
  String get rptCategory => 'Category';

  @override
  String get rptCount => 'गिनती';

  @override
  String get rptPaid => 'भुगतान किया गया';

  @override
  String get rptOpen => 'Open';

  @override
  String get rptTotal => 'कुल';

  @override
  String get rptTotalPaid => 'कुल भुगतान';

  @override
  String get rptMethod => 'विधि';

  @override
  String get rptInflow => 'आविष्कार';

  @override
  String get rptOutflow => 'बहिर्वाह';

  @override
  String get rptNet => 'नेट';

  @override
  String get rptEmpty => 'इस अवधि के लिए कोई डेटा नहीं।';

  @override
  String get rptTodayBalance => 'आज ही बैलेंस करें';

  @override
  String get rptOverdueReceipts => 'अतिदेय रसीदें';

  @override
  String get rptOverduePayments => 'अतिदेय भुगतान';

  @override
  String get rptTwelveWeeks => '12 सप्ताह';

  @override
  String get rptTwelveMonths => '12 महीने';

  @override
  String get rptPeriod => 'अवधि';

  @override
  String get rptReceipts => 'रसीदें';

  @override
  String get rptPayments => 'Payments';

  @override
  String get rptClosing => 'समापन शेष';

  @override
  String get scTitle => 'स्टॉक गिनती';

  @override
  String get scWarehouse => 'गोदाम';

  @override
  String get scNote => 'गिनती नोट (वैकल्पिक)';

  @override
  String get scSave => 'गिनती सहेजें';

  @override
  String get scSystem => 'सिस्टम मात्रा';

  @override
  String get scCounted => 'गणित मात्रा';

  @override
  String get scDifference => 'अंतर';

  @override
  String get scEmpty => 'कोई ट्रैक किए गए उत्पाद नहीं।';

  @override
  String scSaved(String lines, String net) {
    return 'सहेजी गई गिनती: $lines समायोजित पंक्तियाँ, शुद्ध परिवर्तन $net।';
  }

  @override
  String get pdOpen => 'विवरण';

  @override
  String get pdTabStock => 'स्टॉक इतिहास';

  @override
  String get pdTabPrices => 'मूल्य इतिहास';

  @override
  String get pdTabSales => 'Sales';

  @override
  String get pdTabPurchases => 'खरीदारी';

  @override
  String get pdWhen => 'दिनांक';

  @override
  String get pdWarehouse => 'गोदाम';

  @override
  String get pdType => 'Type';

  @override
  String get pdQuantity => 'मात्रा';

  @override
  String get pdReference => 'Reference';

  @override
  String get pdBy => 'द्वारा';

  @override
  String get pdInvoice => 'चालान';

  @override
  String get pdUnitPrice => 'यूनिट मूल्य';

  @override
  String get pdAmount => 'Amount';

  @override
  String get pdDeliveryNote => 'डिलीवरी नोट';

  @override
  String get pdCounterparty => 'प्रतिपक्ष';

  @override
  String get pdEmpty => 'अभी तक कोई इतिहास नहीं।';

  @override
  String get quoteFormUsdPerUnit => 'USD प्रति 1 यूनिट';

  @override
  String get authEmailInvalid =>
      'मान्य ईमेल पता दर्ज करें, जैसे name@example.com।';

  @override
  String get authNameShort => 'कम से कम 2 अक्षर लिखें।';

  @override
  String get authPhoneInvalid =>
      '10 अंकों का वैध अमेरिकी मोबाइल नंबर दर्ज करें।';

  @override
  String get authPasswordRules =>
      'पासवर्ड में कम से कम 8 अक्षर हों, एक बड़ा अक्षर, एक छोटा अक्षर और एक अंक हो।';

  @override
  String get authRuleLength => 'कम से कम 8 अक्षर';

  @override
  String get authRuleUpper => 'एक बड़ा अक्षर';

  @override
  String get authRuleLower => 'एक छोटा अक्षर';

  @override
  String get authRuleDigit => 'एक अंक';

  @override
  String get authVerifyTitle => 'अपने संपर्क विवरण सत्यापित करें';

  @override
  String get authVerifySub =>
      'हम आपके ईमेल और मोबाइल पर 6 अंकों का कोड भेजेंगे। आगे बढ़ने के लिए हर कोड दर्ज करें।';

  @override
  String get authVerifyEmailLabel => 'ईमेल';

  @override
  String get authVerifySmsLabel => 'मोबाइल';

  @override
  String get authVerifySendEmail => 'ईमेल कोड भेजें';

  @override
  String get authVerifySendSms => 'SMS कोड भेजें';

  @override
  String get authVerifyResend => 'नया कोड भेजें';

  @override
  String get authVerifyCode => '6 अंकों का कोड';

  @override
  String get authVerifyConfirm => 'सत्यापित करें';

  @override
  String get authVerifySent => 'कोड भेजा गया। यह 10 मिनट में समाप्त हो जाएगा।';

  @override
  String get authVerifyNotDelivered =>
      'अभी कोड नहीं भेजा जा सका। कुछ मिनट बाद फिर से कोशिश करें।';

  @override
  String get authVerifyWrongCode =>
      'कोड गलत है या समाप्त हो चुका है। नया कोड मांगें।';

  @override
  String get authVerifyDone => 'सत्यापित';

  @override
  String get authVerifyContinue => 'जारी रखें';

  @override
  String get authVerifyNeedBoth =>
      'आगे बढ़ने के लिए ईमेल और मोबाइल दोनों सत्यापित करें।';

  @override
  String get authEmailTaken =>
      'इस ईमेल से पहले से एक खाता है। इसके बजाय साइन इन करें।';

  @override
  String get authMobileTaken =>
      'इस नंबर से पहले से एक खाता है। इसके बजाय साइन इन करें।';

  @override
  String get authCheckFailed =>
      'अभी जांच नहीं हो सकी। फ़ील्ड से बाहर जाएं और फिर से कोशिश करें।';

  @override
  String get authRuleMatch => 'पासवर्ड मेल खाते हैं';

  @override
  String get gsAgreeAccuracyText =>
      'मैं प्रमाणित करता/करती हूँ कि मेरी दर्ज की गई कंपनी की जानकारी सटीक है और मैं इस संस्था की ओर से कार्य करने के लिए अधिकृत हूँ।';

  @override
  String get gsAgreeCommLink => 'इलेक्ट्रॉनिक संचार सहमति';

  @override
  String get gsAgreeCommText =>
      'मैं अपने खाते और कर फ़ाइलिंग के बारे में Ayanlab से ईमेल, टेक्स्ट संदेश और ऐप सूचनाएँ प्राप्त करने से सहमत हूँ।';

  @override
  String get gsAgreeEsignLink => 'इलेक्ट्रॉनिक हस्ताक्षर सहमति';

  @override
  String get gsAgreeEsignText =>
      'मैं E-Sign सहमति में बताए अनुसार रिकॉर्ड इलेक्ट्रॉनिक रूप से प्राप्त करने और हस्ताक्षर करने से सहमत हूँ।';

  @override
  String get gsAgreementsSub =>
      'हर दस्तावेज़ पढ़कर उसे चिह्नित करें। पाँचों चिह्नित होने पर बटन खुलेगा।';

  @override
  String get gsAgreementsTitle => 'एक आखिरी चरण';

  @override
  String get gsAgreePrivacyLink => 'गोपनीयता सूचना';

  @override
  String get gsAgreePrivacyText =>
      'मैंने गोपनीयता सूचना पढ़ ली है और उसमें बताए अनुसार मेरी व्यक्तिगत जानकारी के प्रसंस्करण और साझाकरण से सहमत हूँ।';

  @override
  String get gsAgreeTermsLink => 'सेवा की शर्तें';

  @override
  String get gsAgreeTermsText =>
      'मैंने सेवा की शर्तें पढ़ ली हैं और उन्हें स्वीकार करता/करती हूँ।';

  @override
  String get gsBack => 'वापस';

  @override
  String get gsCheckApproval => 'संस्था स्वीकृत';

  @override
  String get gsCheckCompany => 'कंपनी प्रोफ़ाइल सहेजी गई';

  @override
  String get gsCheckDocuments => 'आवश्यक दस्तावेज़ अपलोड किए गए';

  @override
  String get gsCheckEmail => 'ईमेल सत्यापित';

  @override
  String get gsCheckMobile => 'मोबाइल सत्यापित';

  @override
  String get gsCompanySub =>
      'IRS और राज्य के दस्तावेज़ों में दिए अनुसार अपनी कानूनी व्यावसायिक जानकारी दर्ज करें।';

  @override
  String get gsCompanyTitle => 'कंपनी की जानकारी';

  @override
  String get gsContinue => 'आगे बढ़ें';

  @override
  String get gsDocOptional => 'वैकल्पिक';

  @override
  String get gsDocRequired => 'आवश्यक';

  @override
  String get gsDocsWebOnly =>
      'फ़िलहाल दस्तावेज़ केवल वेब ऐप पर अपलोड होते हैं।';

  @override
  String get gsDocumentsNeedCompany => 'पहले अपनी कंपनी की जानकारी सहेजें।';

  @override
  String get gsDocumentsSub =>
      'आवश्यक दस्तावेज़ वेब ऐप पर अपलोड करें, फिर संस्था को समीक्षा के लिए भेजें।';

  @override
  String get gsDocumentsTitle => 'दस्तावेज़ और स्वीकृति';

  @override
  String get gsEinLocked => 'स्वीकृति के बाद EIN नहीं बदला जा सकता।';

  @override
  String get gsEntityCCorporation => 'C कॉरपोरेशन';

  @override
  String get gsEntityLLC => 'लिमिटेड लायबिलिटी कंपनी (LLC)';

  @override
  String get gsEntityNonprofit => 'गैर-लाभकारी संस्था';

  @override
  String get gsEntityPartnership => 'पार्टनरशिप';

  @override
  String get gsEntitySCorporation => 'S कॉरपोरेशन';

  @override
  String get gsEntitySoleProprietorship => 'एकल स्वामित्व';

  @override
  String get gsErrEin => '9 अंकों का EIN दर्ज करें, जैसे 12-3456789।';

  @override
  String get gsErrEmail => 'वैध ईमेल पता दर्ज करें।';

  @override
  String gsErrLength(int min, int max) {
    return '$min से $max अक्षर दर्ज करें।';
  }

  @override
  String get gsErrPercent => '1 से 100 के बीच पूर्ण संख्या दर्ज करें।';

  @override
  String get gsErrPhone => '10 अंकों का वैध US फ़ोन नंबर दर्ज करें।';

  @override
  String get gsErrRequired => 'यह फ़ील्ड आवश्यक है।';

  @override
  String get gsErrUrl => 'http:// या https:// से शुरू करें।';

  @override
  String get gsErrZip => '5 अंकों का ZIP कोड या ZIP+4 दर्ज करें।';

  @override
  String get gsFAddress1 => 'सड़क का पता';

  @override
  String get gsFAddress2 => 'सुइट / यूनिट (वैकल्पिक)';

  @override
  String get gsFBusinessEmail => 'व्यावसायिक ईमेल (वैकल्पिक)';

  @override
  String get gsFCity => 'शहर';

  @override
  String get gsFDba => 'DBA / ट्रेड नाम (वैकल्पिक)';

  @override
  String get gsFEin => 'EIN (नियोक्ता पहचान संख्या)';

  @override
  String get gsFEntityType => 'इकाई का प्रकार';

  @override
  String get gsFIndustry => 'उद्योग (वैकल्पिक)';

  @override
  String get gsFLegalName => 'कानूनी व्यावसायिक नाम';

  @override
  String get gsFOwnerName => 'पूरा नाम';

  @override
  String get gsFOwnerPercent => 'स्वामित्व प्रतिशत';

  @override
  String get gsFOwnerTitle => 'पद (जैसे Owner, CEO या Managing Member)';

  @override
  String get gsFPhone => 'व्यावसायिक फ़ोन (US)';

  @override
  String get gsFState => 'राज्य';

  @override
  String get gsFStateFormed => 'गठन का राज्य';

  @override
  String get gsFWebsite => 'वेबसाइट (वैकल्पिक)';

  @override
  String get gsFZip => 'ZIP कोड';

  @override
  String get gsHomeOpening =>
      'सब कुछ स्वीकृत है। अगली बार ऐप खोलने पर वर्कस्पेस खुलेगा।';

  @override
  String get gsHomeSub =>
      'ये चरण पूरे करें। सभी पूरे होने पर बाकी पेज खुलेंगे।';

  @override
  String gsHomeTitle(String name) {
    return 'स्वागत है, $name';
  }

  @override
  String get gsHomeWaiting =>
      'आपकी संस्था स्वीकृति की प्रतीक्षा में है। स्वीकृत होते ही आपको पहुँच मिल जाएगी।';

  @override
  String get gsLockedHint =>
      'ईमेल, मोबाइल और कंपनी सत्यापित व स्वीकृत होने पर खुलेगा';

  @override
  String get gsNavCompany => 'कंपनी';

  @override
  String get gsNavDocuments => 'दस्तावेज़ और स्वीकृति';

  @override
  String get gsNavHome => 'शुरू करें';

  @override
  String get gsNavProfile => 'प्रोफ़ाइल';

  @override
  String get gsNavVerifyEmail => 'ईमेल सत्यापित करें';

  @override
  String get gsNavVerifyMobile => 'मोबाइल सत्यापित करें';

  @override
  String get gsNo => 'नहीं';

  @override
  String get gsOpen => 'खोलें';

  @override
  String get gsProfileName => 'नाम';

  @override
  String get gsProfileOrg => 'संस्था';

  @override
  String get gsProfileSub => 'आपके खाते का विवरण और सत्यापन स्थिति।';

  @override
  String get gsProfileTitle => 'प्रोफ़ाइल';

  @override
  String gsReviewStatus(String status) {
    return 'समीक्षा स्थिति: $status';
  }

  @override
  String get gsSaveContinue => 'सहेजें और आगे बढ़ें';

  @override
  String get gsSectionAddress => 'व्यावसायिक पता';

  @override
  String get gsSectionContact => 'संपर्क';

  @override
  String get gsSectionOwner => 'मालिक या हस्ताक्षरकर्ता';

  @override
  String get gsStepAgreements => '3. समझौते';

  @override
  String get gsStepCompany => '2. कंपनी';

  @override
  String get gsSubmitReview => 'समीक्षा के लिए भेजें';

  @override
  String get gsVerifyEmailLabel => 'ईमेल';

  @override
  String get gsVerifyEmailSub =>
      'हमने आपके ईमेल पर भेजा 6 अंकों का कोड दर्ज करें।';

  @override
  String get gsVerifyMobileLabel => 'मोबाइल';

  @override
  String get gsVerifyMobileSub =>
      'हमने आपके मोबाइल पर भेजा 6 अंकों का कोड दर्ज करें।';

  @override
  String get gsYes => 'हाँ';

  @override
  String get authEmailLabel => 'ईमेल';

  @override
  String get gsStepOrg => '1. संस्था';

  @override
  String get gsOrgTitle => 'अपनी संस्था चुनें';

  @override
  String get gsOrgSub =>
      'Ayanlab पहले से इस्तेमाल करने वाली कंपनी से जुड़ें, या नई संस्था बनाएँ। जुड़ने के लिए एडमिन की स्वीकृति चाहिए।';

  @override
  String get gsOrgJoinTitle => 'मौजूदा संस्था से जुड़ें';

  @override
  String get gsOrgSearchHint => 'संस्था का नाम या कोड';

  @override
  String get gsOrgSearch => 'खोजें';

  @override
  String get gsOrgNone => 'आपकी खोज से कोई स्वीकृत संस्था मेल नहीं खाती।';

  @override
  String get gsOrgRequest => 'जुड़ने का अनुरोध करें';

  @override
  String get gsOrgCreateTitle => 'नई संस्था बनाएँ';

  @override
  String get gsOrgCreateSub =>
      'आप संस्था के एडमिन बन जाएँगे। इसके बाद कंपनी का विवरण भरेंगे।';

  @override
  String get gsOrgCreateButton => 'संस्था बनाएँ';

  @override
  String gsJoinedPending(String name) {
    return '$name से जुड़ने का आपका अनुरोध भेज दिया गया है। एडमिन की स्वीकृति के बाद पहुँच खुलेगी।';
  }

  @override
  String get gsCompanyJoinedNote =>
      'केवल आपकी संस्था का एडमिन ही उसका कंपनी विवरण संपादित कर सकता है।';

  @override
  String get gsCompanyEditSub =>
      'अपना कानूनी व्यावसायिक विवरण अपडेट करें। बदलावों की जाँच प्लेटफ़ॉर्म नियमों के अनुसार होती है।';

  @override
  String get gsSaveChanges => 'बदलाव सहेजें';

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
