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
}
