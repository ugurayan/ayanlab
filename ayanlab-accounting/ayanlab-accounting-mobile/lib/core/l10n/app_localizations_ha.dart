// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hausa (`ha`).
class AppLocalizationsHa extends AppLocalizations {
  AppLocalizationsHa([String locale = 'ha']) : super(locale);

  @override
  String get appName => 'Ayanlab Accounting';

  @override
  String get appTagline =>
      'Harajin tallace-tallace ga ƙananan kasuwancin Amurka';

  @override
  String get commonLanguage => 'Harshe';

  @override
  String get commonUnexpectedError =>
      'Wani abu ya faru. Da fatan za a sake gwadawa.';

  @override
  String get commonSave => 'Ajiye';

  @override
  String get commonCancel => 'Soke';

  @override
  String get commonRemove => 'Cire';

  @override
  String get commonAdd => 'Ƙara';

  @override
  String get commonSelect => 'Zaɓi\n⟦11 An gama';

  @override
  String get commonYes => 'Iya';

  @override
  String get commonNo => 'No';

  @override
  String get commonNone => '—';

  @override
  String get commonOnFile => 'A kan fayil';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navInvoices => 'Daftari';

  @override
  String get navCustomers => 'Customers';

  @override
  String get navProducts => 'Kayayyaki';

  @override
  String get navReports => 'harajin tallace-tallace';

  @override
  String get navSettings => 'Saituna';

  @override
  String get dashboardTitle => 'Dashboard';

  @override
  String get dashboardOpenReceivable => 'Kasuwancin buɗaɗɗe';

  @override
  String get dashboardOpenInvoices => 'Takardun da ba a biya ba';

  @override
  String get dashboardTaxCollected => 'Tax da aka tara (duk daftari)';

  @override
  String get statusDraft => 'Daftar\n⟦10\n⟦11 An tabbatar';

  @override
  String get statusSent => 'An aika';

  @override
  String get statusPartiallyPaid => 'An biya wani bangare';

  @override
  String get statusPaid => 'An biya\n⟦11 ⟧Babu';

  @override
  String get statusVoid => 'Babu';

  @override
  String get invoicesTitle => 'Daftari';

  @override
  String get invoicesNew => 'Sabon daftari';

  @override
  String get invoicesColNumber => 'No.';

  @override
  String get invoicesColDate => 'Date';

  @override
  String get invoicesColState => 'Jiha';

  @override
  String get invoicesColStatus => 'Matsayi';

  @override
  String get invoicesColTax => 'Tax\nMataki na 6';

  @override
  String get invoicesColTotal => 'Total\n⟦16 ⟧Mai inganci har zuwa';

  @override
  String get invoicesColBalance => 'Balance';

  @override
  String get invoicesEmpty => 'Babu daftari tukuna.';

  @override
  String get invoicesSend => 'Aika';

  @override
  String get invoicesRecordPayment => 'Biyan kuɗi';

  @override
  String get invoicesPaymentAmountPrompt => 'Yawan biya';

  @override
  String get invoiceFormTitle => 'Sabon daftari';

  @override
  String get invoiceFormCustomer => 'Abokin ciniki';

  @override
  String get invoiceFormIssueDate => 'Ranar daftari';

  @override
  String get invoiceFormColProduct => 'samfur';

  @override
  String get invoiceFormColDescription => 'Bayani';

  @override
  String get invoiceFormColQty => 'Qty';

  @override
  String get invoiceFormColUnitPrice => 'Farashin raka\'\'a';

  @override
  String get invoiceFormColTaxable => 'Mai haraji';

  @override
  String get invoiceFormAddLine => 'Ƙara layi';

  @override
  String get invoiceFormRemoveLine => 'Cire';

  @override
  String get invoiceFormSubtotal => 'Takaitaccen bayani';

  @override
  String get invoiceFormStateTax => 'Harajin Jiha';

  @override
  String get invoiceFormLocalTax => 'Harajin gida';

  @override
  String get invoiceFormTotal => 'Total\n⟦16 ⟧Mai inganci har zuwa';

  @override
  String get invoiceFormTaxHint => 'Zaɓi abokin ciniki don lissafin haraji.';

  @override
  String get invoiceFormSaveDraft => 'Ajiye azaman daftarin aiki';

  @override
  String get invoiceFormDiscard => 'Yadda';

  @override
  String get customersTitle => 'Customers';

  @override
  String get customersAdd => 'Ƙara abokin ciniki';

  @override
  String get customersFieldName => 'Suna';

  @override
  String get customersFieldEmail => 'Imel';

  @override
  String get customersFieldShipState => 'Jihar jigilar kaya';

  @override
  String get customersFieldShipCity => 'Birnin jigilar kaya\nZaɓi lambar ZIP';

  @override
  String get customersFieldShipZip => 'Lambar titi';

  @override
  String get customersFieldExemption => 'Takardar keɓewa';

  @override
  String get customersColName => 'Suna';

  @override
  String get customersColEmail => 'Imel';

  @override
  String get customersColShipState => 'Jihar jigilar kaya';

  @override
  String get customersColExempt => 'Babu';

  @override
  String get productsTitle => 'Kayayyaki';

  @override
  String get productsAdd => 'Ƙara samfur';

  @override
  String get productsFieldName => 'Suna';

  @override
  String get productsFieldUnitPrice => 'Farashin raka\'\'a';

  @override
  String get productsFieldTaxable => 'Mai haraji';

  @override
  String get productsColName => 'Suna';

  @override
  String get productsColUnitPrice => 'Farashin raka\'\'a';

  @override
  String get productsColTaxable => 'Mai haraji';

  @override
  String get reportsTitle => 'Rahoton harajin tallace-tallace';

  @override
  String get reportsFrom => 'Daga';

  @override
  String get reportsTo => 'Zuwa';

  @override
  String get reportsRun => 'Samun rahoto';

  @override
  String get reportsColState => 'Jiha';

  @override
  String get reportsColInvoices => 'Daftari';

  @override
  String get reportsColSales => 'Tallace-tallace';

  @override
  String get reportsColStateTax => 'Harajin Jiha';

  @override
  String get reportsColLocalTax => 'Harajin gida';

  @override
  String get reportsColTotalTax => 'Jimlar haraji';

  @override
  String get reportsEmpty => 'Babu bayanai na wannan lokacin.';

  @override
  String get settingsTitle => 'Saitunan kasuwanci';

  @override
  String get settingsNote =>
      'Zabi jihohin da dole ne ku karbi harajin tallace-tallace.';

  @override
  String get settingsFieldName => 'Sunan kasuwanci\nJihar gida (2 haruffa)';

  @override
  String get settingsFieldState => 'Jihar gida (haruffa 2)';

  @override
  String get settingsFieldNexus =>
      'Jihohin harajin tallace-tallace (rabu waƙafi)';

  @override
  String settingsSaved(String name, String nexus, String state) {
    return 'A ajiye: $name · $state · jihohin harajin tallace-tallace: $nexus';
  }

  @override
  String get invoiceFormProductOptional => 'samfur (na zaɓi)';

  @override
  String get invoiceFormSaving => 'Tana…';

  @override
  String mobilePaymentRecorded(String amount, String number) {
    return '$number: $amount an tattara';
  }

  @override
  String mobileLoadFailed(String error) {
    return 'An kasa lodawa: $error';
  }

  @override
  String mobileInvoiceSubtitle(String date, String state, String tax) {
    return '$date · $state · haraji $tax';
  }

  @override
  String get dashboardPanelReceivables => 'Kasuwanci';

  @override
  String get dashboardPanelTax => 'harajin tallace-tallace';

  @override
  String get dashboardGaugeCollected => 'Tattara';

  @override
  String get dashboardGaugeOverdue => 'Overdue';

  @override
  String get dashboardStatUnpaid => 'Ba\'\'a biya ba';

  @override
  String get dashboardStatOverdue => 'Ma\'\'auni mara kyau';

  @override
  String get dashboardStatInvoices => 'Takardun da aka bayar';

  @override
  String get dashboardStatTax => 'Harajin da aka bayar';

  @override
  String get dashboardPanelCollections => 'Tarin da ake tsammani';

  @override
  String get dashboardPanelMonthly => 'Invoiced vs tattara';

  @override
  String get dashboardPanelTaxStates => 'Harajin tallace-tallace ta jiha';

  @override
  String get dashboardKpiOverdue => 'Overdue';

  @override
  String get dashboardKpiCollected => 'Tattara';

  @override
  String get dashboardKpiUnpaid => 'Ba a biya ba';

  @override
  String get dashboardChartWeekTitle =>
      'Makwanni 12 masu zuwa, zuwa ranar da aka kayyade\n⟦5';

  @override
  String get dashboardChartOverdueBucket => 'Overdue';

  @override
  String get dashboardLegendInvoiced => 'Daftari';

  @override
  String get dashboardLegendCollected => 'Tattara';

  @override
  String get dashboardLegendExpected => 'Ana tsammani';

  @override
  String get dashboardNoData => 'Babu bayanai tukuna.';

  @override
  String get dashboardStateUnknown => 'Babu jiha';

  @override
  String get settingsAccountTitle => 'Asusu';

  @override
  String get settingsAccountNote =>
      'Bayanin sararin aiki don wannan asusu. Har yanzu ba a haɗa shiga ba.';

  @override
  String get settingsBusinessTitle => 'Bayanan kasuwanci';

  @override
  String get notificationsTitle => 'Sanarwa';

  @override
  String get notificationsOpen => 'Bude sanarwar';

  @override
  String get notificationsEmpty => 'Babu lasifikan da suka wuce.';

  @override
  String notificationsOverdue(String amount, String number) {
    return '$number ya ƙare: $amount ya ƙare';
  }

  @override
  String get navStockGroup => 'Hannun jari';

  @override
  String get navWarehouses => 'Warehouses';

  @override
  String get navTransfers => 'Canja wurin';

  @override
  String get navDeliveriesOut => 'Kashi mai fita';

  @override
  String get navDeliveriesIn => 'Kashi mai shigowa';

  @override
  String get navPriceLists => 'Jerin farashin';

  @override
  String get navMovements => 'Tarihin haja';

  @override
  String get navStockReport => 'Rahoton hannun jari';

  @override
  String get stockProductsTitle => 'kayayyaki & ayyuka';

  @override
  String get stockWarehousesTitle => 'Warehouses';

  @override
  String get stockTransfersTitle => 'Canja wurin Warehouse';

  @override
  String get stockDeliveriesOutTitle => 'Bayanan isarwa mai fita';

  @override
  String get stockDeliveriesInTitle =>
      'Bayanan isarwa mai shigowa\n⟦13 ⟧ Jerin farashin';

  @override
  String get stockPriceListsTitle => 'Jerin farashin';

  @override
  String get stockHistoryTitle => 'Tarihin haja';

  @override
  String get stockReportTitle => 'Hana a hannu';

  @override
  String get stockHistoryEmpty =>
      'Babu motsin hannun jari tukuna.\nLambar code 17';

  @override
  String get stockFieldSku => 'SKU';

  @override
  String get stockFieldBarcode => 'Barcode';

  @override
  String get stockFieldCategory => 'Kashi';

  @override
  String get stockFieldUnit => 'Raka\'\'ar awo';

  @override
  String get stockFieldPurchasePrice => 'Farshin sayayya\n⟦20';

  @override
  String get stockFieldTrack => 'Bibiya hannun jari';

  @override
  String get stockFieldOpeningStock => 'Buɗewar hannun jari';

  @override
  String get stockFieldOpeningWarehouse => 'Bude rumbun ajiya';

  @override
  String get stockFieldCritical => 'Mahimmin matakin haja';

  @override
  String get stockFieldCriticalAlert =>
      'Faɗakarwa lokacin da hannun jari yayi ƙasa';

  @override
  String get stockChooseWarehouse => 'Zabi sito';

  @override
  String get stockChooseCustomer => 'Zaɓi abokin ciniki';

  @override
  String get stockChooseProduct => 'Zaɓi samfur';

  @override
  String get stockAddWarehouse => 'Ƙara sito';

  @override
  String get stockFieldWarehouseName => 'warehouse sunan';

  @override
  String get stockFieldAddress => 'Adireshi';

  @override
  String get stockFieldState => 'Jiha';

  @override
  String get stockFieldFromWarehouse => 'Daga sito';

  @override
  String get stockFieldToWarehouse => 'To sito';

  @override
  String get stockFieldDeliveredBy => 'Tabayar da shi';

  @override
  String get stockFieldReceivedBy => 'An karɓe ta';

  @override
  String get stockFieldIssueDate => 'Date';

  @override
  String get stockCreateTransfer => 'Ƙirƙiri transfer';

  @override
  String get stockFieldShipFrom => 'Jigi daga sito';

  @override
  String get stockFieldReceiveInto => 'Saba cikin sito';

  @override
  String get stockFieldCustomer => 'Abokin ciniki';

  @override
  String get stockFieldCounterpartyOut => 'Sunan abokin ciniki';

  @override
  String get stockFieldCounterpartyIn =>
      'Sunan mai kaya\nAdireshin jigilar kaya ⟦14';

  @override
  String get stockFieldTitle => 'Take';

  @override
  String get stockFieldShipAddress => 'Adireshin sufuri';

  @override
  String get stockFieldCity => 'City';

  @override
  String get stockFieldZip => 'Lambar titi';

  @override
  String get stockFieldDeliveryMethod => 'Hanyar jigilar kaya';

  @override
  String get stockMethodCarrier => 'Dauke\n⟦17';

  @override
  String get stockMethodCourier => 'Courier';

  @override
  String get stockFieldDriver => 'Sunan direba';

  @override
  String get stockFieldVehiclePlate => 'wa farantin abin hawa';

  @override
  String get stockCreateDeliveryOut => 'Ƙirƙiri bayanin isarwa mai fita';

  @override
  String get stockCreateDeliveryIn => 'Ƙirƙiri bayanin isarwa mai shigowa';

  @override
  String get stockFieldListName => 'Sunan lissafin farashi';

  @override
  String get stockFieldScope => 'Rangwame ya shafi';

  @override
  String get stockScopeAll => 'Duk samfuran';

  @override
  String get stockScopeCategory => 'A category';

  @override
  String get stockScopeSelected => 'Kayayyakin da aka zaɓa';

  @override
  String get stockFieldBulkDiscount => 'Rangwame%';

  @override
  String get stockColSelect => 'Zaɓi\n⟦11 An gama';

  @override
  String get stockColDiscount => 'Rangwame%';

  @override
  String get stockColNewPrice => 'Sabon farashi';

  @override
  String get stockCreatePriceList => 'Ƙirƙiri lissafin farashi';

  @override
  String get stockColProduct => 'samfur';

  @override
  String get stockColQuantity => 'Yawa';

  @override
  String get stockAddLine => 'Ƙara layi';

  @override
  String get stockColNumber => 'la';

  @override
  String get stockColDate => 'Date';

  @override
  String get stockColFrom => 'Daga';

  @override
  String get stockColTo => 'Zuwa';

  @override
  String get stockColMovement => 'Motsi';

  @override
  String get stockColWarehouse => 'Warehouse\n⟦8';

  @override
  String get stockColCounterparty => 'Abokin ciniki / mai bayarwa';

  @override
  String get stockColSku => 'SKU';

  @override
  String get stockColProductCode => 'samfur';

  @override
  String get stockColOnHand => 'A hannu\n⟦10';

  @override
  String get stockColCostValue => 'Darajar farashi';

  @override
  String get stockColSaleValue => 'Kimar tallace-tallace';

  @override
  String get stockColProfit => 'Riba mai yuwuwa';

  @override
  String get stockTotalSaleValue => 'Kimanin tallace-tallace';

  @override
  String get stockTotalCostValue => 'Kimanin farashi';

  @override
  String get stockTotalProfit => 'Riba mai yuwuwa';

  @override
  String get stockUnitEach => 'Kowane\n⟦17. Akwatin';

  @override
  String get stockUnitBox => 'Akwatin';

  @override
  String get stockUnitPair =>
      'Biyu\n⟦19 Pound\nKilogram 20\n⟦21 lita\n⟦22 Sa\'\'a';

  @override
  String get stockUnitPound => 'Fam';

  @override
  String get stockUnitKilogram => 'Kilogram';

  @override
  String get stockUnitLiter => 'Lita';

  @override
  String get stockUnitHour => 'Sa\'\'a';

  @override
  String get stockTypeOpening => 'Buɗewar hannun jari';

  @override
  String get stockTypeDeliveryOut => 'Bayarwa mai fita';

  @override
  String get stockTypeDeliveryIn => 'Bayarwa mai shigowa';

  @override
  String get stockTypeTransferOut => 'Canja wurin';

  @override
  String get stockTypeTransferIn => 'Canja wurin';

  @override
  String get navCash => 'Cash & Bankunan\nRahoton kudi / banki';

  @override
  String get navTemplates => 'Samfura';

  @override
  String get cashTitle => 'Cash & Bankunan\nRahoton kudi / banki';

  @override
  String get cashReportTitle => 'Rahoton kudi / banki';

  @override
  String get cashAccountsTitle => 'Accounts';

  @override
  String get cashPeriodDay => 'Rana';

  @override
  String get cashPeriodWeek => 'Mako';

  @override
  String get cashPeriodMonth => 'wata\nShekara 7';

  @override
  String get cashPeriodYear => 'Shekara';

  @override
  String get cashTotalInflow => 'Total tsabar kudi a ciki';

  @override
  String get cashTotalBalance => 'Total balance\n⟦10 ⟧Cash in';

  @override
  String get cashColName => 'Asusu';

  @override
  String get cashColType => 'Nau\'\'i';

  @override
  String get cashColInflow => 'Cash in';

  @override
  String get cashColBalance => 'Balance';

  @override
  String get cashReportEmpty => 'Babu asusu tukuna.';

  @override
  String get cashTypeCash => 'Kuɗi';

  @override
  String get cashTypeBank => 'Banki';

  @override
  String get cashFieldName => 'Account Name';

  @override
  String get cashFieldType => 'Nau\'\'i';

  @override
  String get cashFieldCurrency => 'Kudi';

  @override
  String get cashFieldOpeningBalance => 'Ma\'\'auni na buɗewa';

  @override
  String get cashFieldOpeningDate => 'Ranar budewa';

  @override
  String get cashAdd => 'Ajiye asusu';

  @override
  String get cashColCurrency => 'Kudi';

  @override
  String get cashColOpening => 'Ma\'\'auni na buɗewa';

  @override
  String get cashColOpeningDate => 'Ranar budewa';

  @override
  String get cashColActive => 'Mai aiki';

  @override
  String get cashDeactivate => 'Kashe';

  @override
  String get cashActivate => 'Kunna';

  @override
  String get cashEmpty => 'Babu asusu tukuna.';

  @override
  String get templatesTitle => 'Samfuran daftarin aiki';

  @override
  String get templatesTypeInvoice => 'Samfuran daftari\n⟦23';

  @override
  String get templatesTypeQuote => 'Quote samfuri';

  @override
  String get templatesFieldName => 'Tambarin sunan';

  @override
  String get templatesFieldTitle => 'Takarda take';

  @override
  String get templatesFieldHeader => 'Takarda rubutu';

  @override
  String get templatesFieldFooter => 'Bayanan kafa';

  @override
  String get templatesFieldTaxBreakdown => 'Nuna tabarbarewar haraji';

  @override
  String get templatesFieldDefault => 'Saita azaman tsoho';

  @override
  String get templatesAdd => 'Ajiye samfuri';

  @override
  String get templatesColName => 'Samfura';

  @override
  String get templatesColTitle => 'Take';

  @override
  String get templatesColFooter => 'Bayanan kafa';

  @override
  String get templatesColTaxBreakdown => 'Rashin haraji';

  @override
  String get templatesColDefault => 'Default';

  @override
  String get templatesDefaultBadge => 'Default';

  @override
  String get templatesMakeDefault => 'Yi tsoho';

  @override
  String get templatesEmpty => 'Babu samfuri tukuna.';

  @override
  String get navQuotes => 'Magana';

  @override
  String get quotesTitle => 'Magana';

  @override
  String get quotesNew => 'Sabuwar magana';

  @override
  String get quotesFormTitle => 'Sabuwar magana';

  @override
  String get quotesEmpty => 'Babu magana tukuna.';

  @override
  String get quotesColNumber => 'Magana';

  @override
  String get quotesColCustomer => 'Abokin ciniki';

  @override
  String get quotesColDate => 'Date';

  @override
  String get quotesColStatus => 'Matsayi';

  @override
  String get quotesColTotal => 'Total\n⟦16 ⟧Mai inganci har zuwa';

  @override
  String get quotesColProduct => 'samfur';

  @override
  String get quotesColDescription => 'Bayani';

  @override
  String get quotesColQty => 'Qty';

  @override
  String get quotesColUnitPrice => 'Farashin raka\'\'a';

  @override
  String get quotesColTaxable => 'Mai haraji';

  @override
  String get quotesStatusDraft => 'Daftar\n⟦10\n⟦11 An tabbatar';

  @override
  String get quotesStatusSent => 'An aika';

  @override
  String get quotesStatusAccepted => 'Karba';

  @override
  String get quotesStatusRejected => 'An ƙi';

  @override
  String get quotesStatusConverted => 'An canza zuwa daftari';

  @override
  String get quotesSend => 'Aika';

  @override
  String get quotesAccept => 'Karba\n⟦17';

  @override
  String get quotesReject => 'Ƙi';

  @override
  String get quotesConvert => 'Canza zuwa daftari';

  @override
  String get quotesConvertedNote => 'Daftari';

  @override
  String get quotesFieldCustomer => 'Abokin ciniki';

  @override
  String get quotesFieldTitle => 'Take take';

  @override
  String get quotesFieldIssueDate => 'Ranar fitowa';

  @override
  String get quotesFieldValidUntil => 'Mai inganci har zuwa';

  @override
  String get quotesFieldConditions => 'Sharadi';

  @override
  String get quotesAddLine => 'Ƙara layi';

  @override
  String get quotesTotalEstimate => 'Kiyasin jimlar';

  @override
  String get quotesSave => 'Ajiye magana';

  @override
  String get quotesConvertedMsg => 'An canza zuwa daftari';

  @override
  String get navSalesReport => 'Rahoton tallace-tallace';

  @override
  String get navCollectionsReport => 'Rahoton tattarawa';

  @override
  String get navIncomeReport =>
      'Shiga & kashe kudi\nRahoton tallace-tallace ⟦3';

  @override
  String get salesReportTitle => 'Rahoton tallace-tallace';

  @override
  String get salesReportWithTax => 'Haran haraji';

  @override
  String get salesReportWithoutTax => 'Ba a cire haraji';

  @override
  String get salesReportColAmount => 'Adadin';

  @override
  String get salesReportEmpty => 'Babu daftari a wannan lokacin.';

  @override
  String get salesReportTotal => 'Total\n⟦16 ⟧Mai inganci har zuwa';

  @override
  String get collectionsTitle => 'Rahoton tattarawa';

  @override
  String get collectionsUnplanned => 'Ba a shirya ba';

  @override
  String get collectionsOverdue => 'Overdue';

  @override
  String get collectionsCollected => 'Tattara cikin lokaci';

  @override
  String get collectionsAvgOverdue => 'Am wanda ya wuce\n⟦11 kwanaki\n⟦12';

  @override
  String get collectionsDays => 'kwanaki';

  @override
  String get collectionsColBucket => 'Guga';

  @override
  String get collectionsColCount => 'Daftari';

  @override
  String get collectionsColAmount => 'Bude ma\'\'auni';

  @override
  String get collectionsBucketUnplanned =>
      'Ba a shirya ba (babu ranar ƙarshe)\n⟦15 Yanzu';

  @override
  String get collectionsBucketCurrent => 'A halin yanzu';

  @override
  String get collectionsBucketDays130 => '1-30 kwanakin da suka wuce';

  @override
  String get collectionsBucketDays3160 => '31-60 kwanakin da suka wuce';

  @override
  String get collectionsBucketDays6190 => '61-90 kwanakin da suka wuce';

  @override
  String get collectionsBucketDays91120 => '91-120 kwanakin da suka wuce';

  @override
  String get collectionsBucketDays120Plus => '120+ kwanaki da suka wuce';

  @override
  String get incomeReportTitle => 'Rahoton shiga & kashe kudi\nKudin shiga ⟦22';

  @override
  String get incomeReportIncome => 'Kudin shiga (rashi)';

  @override
  String get incomeReportCollected => 'Tattara';

  @override
  String get incomeReportExpenses => 'Takarda';

  @override
  String get incomeReportNoExpenseModule =>
      'Ba a samu biyan kuɗi ba tukuna, don haka ba a haɗa kashe kuɗi ba.';

  @override
  String get navReportsHub => 'Rahoto';

  @override
  String get navGroupSales => 'Tallace-tallace';

  @override
  String get navGroupFinance => 'Kudi';

  @override
  String get navGroupStock => 'Hannun jari';

  @override
  String get loginTitle => 'Shiga';

  @override
  String get loginSubtitle => 'Yi amfani da dandalin dandalin Ayanlab.';

  @override
  String get loginEmail => 'Imel';

  @override
  String get loginPassword => 'Kalmar wucewa';

  @override
  String get loginSubmit => 'Shiga';

  @override
  String get loginSigningIn => 'Ana shiga…';

  @override
  String get loginFailed => 'Imel ko kalmar sirri mara inganci.';

  @override
  String get loginLoadingPermissions => 'Loading your access…';

  @override
  String get navLogout => 'Fita';

  @override
  String get authCreateAccount => 'Ƙirƙiri asusu';

  @override
  String get authHaveAccount => 'Tuni kuna da asusu? Shiga';

  @override
  String get authForgotPassword => 'Manta kalmar sirri?';

  @override
  String get authForgotUsername => 'An manta sunan mai amfani?';

  @override
  String get authSignupTitle => 'Create your account';

  @override
  String get authSignupSub =>
      'Mai sarrafa ku ne ke ba da damar shiga ku bayan kun shiga.';

  @override
  String get authFirstName => 'Sunan farko';

  @override
  String get authLastName => 'Sunan karshe';

  @override
  String get authPhone => 'wayar hannu (US)';

  @override
  String get authConfirmPassword => 'Tabbatar da kalmar sirri';

  @override
  String get authPasswordShort => 'Yi amfani da aƙalla haruffa 8.';

  @override
  String get authPasswordMismatch => 'Password ba sa daidaita.';

  @override
  String get authSignupDone =>
      'An ƙirƙira Account. Duba imel ɗin ku don tabbatar da shi, sannan ku shiga.';

  @override
  String get authForgotTitle => 'Sake saita kalmar wucewa';

  @override
  String get authForgotSub =>
      'Shigar da imel ko wayar hannu. Idan akwai asusu, muna aika hanyar haɗin sake saiti.';

  @override
  String get authSendLink => 'Aika hanyar sake saiti';

  @override
  String get authSentGeneric =>
      'Idan akwai asusu, mun aika umarni zuwa gare shi. Bude hanyar haɗi a cikin imel ɗinku, ko liƙa lambar da ke ƙasa.';

  @override
  String get authEmailOrPhone => 'Imel ko wayar hannu';

  @override
  String get authBackToLogin => 'Komawa don shiga';

  @override
  String get authResetTitle => 'Zaɓi sabon kalmar sirri';

  @override
  String get authResetSub =>
      'Manna lambar daga imel ɗin ku kuma zaɓi sabon kalmar sirri.';

  @override
  String get authResetToken => 'Sake saitin code';

  @override
  String get authNewPassword => 'Sabon kalmar sirri';

  @override
  String get authResetSubmit => 'Sabuwar kalmar sirri';

  @override
  String get authResetDone =>
      'An sabunta kalmar sirri. Shiga tare da sabon kalmar sirrinku.';

  @override
  String get authUsernameTitle =>
      'Manta sunan mai amfani?\n⟦18 Shigar da imel ko wayar hannu. Muna aika imel ɗin shiga ku zuwa adireshin da ke kan fayil.';

  @override
  String get authUsernameSub =>
      'Shigar da imel ko wayar hannu. Muna aika imel ɗin shiga ku zuwa adireshin da ke kan fayil.';

  @override
  String get authUsernameSubmit => 'Aika username';

  @override
  String get authUsernameSent =>
      'Idan akwai asusu, mun aika da sunan mai amfani gare shi.';

  @override
  String get authPendingAccess =>
      'Asusun ku ba shi da hanyar shiga tukuna. Tambayi mai kula da kungiyar ku don sanya rawar.';

  @override
  String get customersColCompany => 'Kamfani';

  @override
  String get customersColTaxId => 'EIN/SSN';

  @override
  String get customersColCurrency => 'Kudi';

  @override
  String get quotesConvertUsdOnly =>
      'Dalar Amurka kawai za\'\'a iya canzawa a yanzu\n⟦2 misali. Ƙimar lasisi na shekara';

  @override
  String get quoteFormNamePlaceholder => 'misali Ƙimar lasisi na shekara';

  @override
  String get quoteFormCustomer => 'Abokin ciniki';

  @override
  String get quoteFormCustomerPlaceholder =>
      'Buga aƙalla haruffa 3 don bincika abokan ciniki';

  @override
  String get quoteFormCustomerHint =>
      'Bincika da suna, kamfani, imel ko ID na haraji.';

  @override
  String get quoteFormTypeMore => 'Buga akalla haruffa 3 don bincika.';

  @override
  String get quoteFormNoMatch =>
      'Ba a sami abokin ciniki da ya dace ba. Ƙara sabon daga cikin kwamitin.';

  @override
  String get quoteFormAddNewCustomer => 'Ƙara sabon abokin ciniki\n⟦8. Canji';

  @override
  String get quoteFormChangeCustomer => 'Canza';

  @override
  String get quoteFormTerms => 'Sharuɗɗa';

  @override
  String get quoteFormTermSameDay => 'Rana guda\n11 Net ⟪0⟫';

  @override
  String quoteFormTermDays(String days) {
    return 'Net $days';
  }

  @override
  String get quoteFormCurrency => 'Kudi';

  @override
  String get quoteFormChangeCurrency => 'Canjin kudi';

  @override
  String quoteFormExchangeRate(String code) {
    return 'Yawan canjin kuɗi (USD akan 1 $code)';
  }

  @override
  String get quoteFormNeedRate => 'Shigar da canjin kudin wannan kudin.';

  @override
  String get quoteFormConditionsPlaceholder =>
      'Lokacin inganci, sharuɗɗan biyan kuɗi da sauran bayanan kula ga abokin ciniki.';

  @override
  String get quoteFormColAmount => 'Adadin';

  @override
  String get quoteFormSubtotal => 'Takaitaccen bayani';

  @override
  String get quoteFormTaxNote =>
      'Harajin tallace-tallace (ƙididdigewa akan ajiya)\n⟦17 daidai da USD';

  @override
  String get quoteFormUsdEquivalent => 'USD daidai';

  @override
  String get customerDrawerTitle => 'Ƙara bayanin abokin ciniki';

  @override
  String get customerDrawerType => 'Nau\'\'i';

  @override
  String get customerDrawerTypeBusiness => 'Kasuwanci';

  @override
  String get customerDrawerTypeIndividual => 'Mai Mutum';

  @override
  String get customerDrawerTypeBusinessNote =>
      'Ya haɗa da LLCs, kamfanoni, haɗin gwiwa da duk sauran kamfanoni.';

  @override
  String get customerDrawerTypeIndividualNote =>
      'Mutumin da yake yin aiki da sunansa.';

  @override
  String get customerDrawerTaxIdEin => 'EIN';

  @override
  String get customerDrawerTaxIdSsn => 'SSN';

  @override
  String get customerDrawerTaxIdInvalid =>
      'Shiga lambobi 9.\nAdireshin yana wajen Amurka';

  @override
  String get customerDrawerCompanyName => 'Sunan kamfani';

  @override
  String get customerDrawerShortName =>
      'Nuni sunan\nCanja kalmar sirri ta hanyar dandali account (ba\'\'a) ⟦11';

  @override
  String get customerDrawerFullName => 'Cikakken suna';

  @override
  String get customerDrawerPhone => 'Waya';

  @override
  String get customerDrawerEmail => 'Imel';

  @override
  String get customerDrawerAddress => 'Adireshi';

  @override
  String get customerDrawerForeignAddress => 'Adireshin yana wajen Amurka';

  @override
  String get customerDrawerZip => 'Lambar titi';

  @override
  String get customerDrawerCity => 'City';

  @override
  String get customerDrawerStateCounty => 'State, County\n⟦1 ⟧ County';

  @override
  String get customerDrawerState => 'Jiha';

  @override
  String get customerDrawerCounty => 'Karamar hukuma';

  @override
  String get customerDrawerExemption => 'Takardar keɓe harajin tallace-tallace';

  @override
  String get customerDrawerCurrency => 'Kudi';

  @override
  String get customerDrawerRateType => 'Yawan canjin kudi';

  @override
  String get customerDrawerRateBuy => 'Saya';

  @override
  String get customerDrawerRateSell => 'Sayarwa';

  @override
  String get customerDrawerOk => 'Ok';

  @override
  String get commonLoading => 'Ana lodawa…';

  @override
  String get navTransferApprovals => 'Canja wurin yarda';

  @override
  String get whTitle => 'Warehouses';

  @override
  String get whAdd => 'Ƙara sito';

  @override
  String get whSearch => 'Bincika da suna ko adreshi';

  @override
  String get whColName => 'Warehouse\n⟦8';

  @override
  String get whColAddress => 'Adireshi';

  @override
  String get whColProducts => 'Kayayyaki';

  @override
  String get whColUnits => 'Raka\'\'a a hannun jari';

  @override
  String get whColValue => 'Kimanin siyarwa (ban da haraji)';

  @override
  String get whEmpty => 'Babu sito tukuna.';

  @override
  String get whNoMatch => 'Babu ɗakunan ajiya da suka dace da bincikenku.';

  @override
  String get whDefaultBadge => 'Default';

  @override
  String get whInactiveBadge => 'Mara aiki';

  @override
  String get whNewTitle => 'Sabon sito';

  @override
  String get whEditTitle => 'Gyara sito\nSunan hukuma ⟦8';

  @override
  String get whEdit => 'Gyara';

  @override
  String get whBack => 'Back';

  @override
  String get whCancel => 'Soke';

  @override
  String get whSave => 'Ajiye';

  @override
  String get whSectionInfo => 'Warehouse\n⟦8';

  @override
  String get whFieldName => 'Sunan hukuma';

  @override
  String get whFieldDisplayName =>
      'Nuni sunan\nCanja kalmar sirri ta hanyar dandali account (ba\'\'a) ⟦11';

  @override
  String get whFieldDisplayHint =>
      'An nuna a lissafin. Bar komai don amfani da sunan hukuma.\nAdireshin Bincike (Google) ⟦10';

  @override
  String get whSectionAddress => 'Adireshi';

  @override
  String get whSearchLabel => 'Neman adireshin (Google)';

  @override
  String get whSearchPlaceholder => 'Fara buga adireshin titi…';

  @override
  String get whSearchHint =>
      'Buga akalla haruffa 3. Zaɓi sakamako don cike filayen adireshi.\nLayin adireshi 13\nLayin Adireshi 2. 14';

  @override
  String get whFieldAddress1 => 'Layin adireshi 1';

  @override
  String get whFieldAddress2 => 'Layin adireshi 2';

  @override
  String get whFieldAddress2Hint => 'Daki, bene, suite, da dai sauransu.';

  @override
  String get whFieldCity => 'City';

  @override
  String get whFieldState => 'Jiha';

  @override
  String get whFieldZip => 'Lambar titi';

  @override
  String get whSectionMore => 'Bayanan Warehouse';

  @override
  String get whFieldDescription => 'Bayani';

  @override
  String get whFieldDefault =>
      'Tsoffin sito (ana amfani da shi lokacin da ma\'\'amala ba ta da sito)';

  @override
  String get whFieldActive => 'Mai aiki';

  @override
  String get whAddressHeading => 'Adireshi';

  @override
  String get whNoAddress => 'Babu adireshi akan fayil.';

  @override
  String get whTabProducts => 'Kayayyaki';

  @override
  String get whTabHistory => 'Tarihin haja';

  @override
  String get whColProduct => 'Sunan samfur';

  @override
  String get whColOnHand => 'Yawan jari';

  @override
  String get whColCost => 'Sai (ban da haraji)';

  @override
  String get whColSale => 'Sale (ban da haraji)';

  @override
  String get whProductsEmpty => 'Babu samfura a cikin wannan sito.';

  @override
  String get whColDate => 'Date';

  @override
  String get whColMovement => 'Motsi';

  @override
  String get whColQuantity => 'Yawa';

  @override
  String get whColReference => 'Magana';

  @override
  String get whHistoryEmpty =>
      'Babu motsin hannun jari tukuna.\nLambar code 17';

  @override
  String get trNew => 'Sabon canja wuri';

  @override
  String get trNewTitle => 'Sabon canja wurin sito';

  @override
  String get trEditTitle => 'Gyara canja wurin sito';

  @override
  String get trBack => 'Back';

  @override
  String get trEdit => 'Gyara';

  @override
  String get trPrint => 'Buga';

  @override
  String get trSaveNew => 'Ajiye canja wuri';

  @override
  String get trSaveEdit => 'A adana canje-canje';

  @override
  String get trApprovalsTitle => 'Canja wurin yarda';

  @override
  String get trFilterLabel => 'Tace canja wuri ta matsayi';

  @override
  String get trFilterAll => 'Duk';

  @override
  String get trEmpty => 'Babu canja wuri da ya dace da wannan tace.';

  @override
  String get trColTitle => 'Take';

  @override
  String get trColStatus => 'Matsayi';

  @override
  String get trFieldTitle => 'Canja wurin suna';

  @override
  String get trFieldIssueDate => 'An ƙirƙira akan';

  @override
  String get trFieldShipAt => 'An aika a';

  @override
  String get trStatusInProgress => 'A ci gaba';

  @override
  String get trStatusChangesRequested => 'Canje-canje da ake nema';

  @override
  String get trStatusApproved => 'An Amince';

  @override
  String get trStatusCompleted => 'An kammala';

  @override
  String get trStatusRejected => 'An ƙi';

  @override
  String get trApprove => 'Amincewa';

  @override
  String get trRequestChanges => 'Nemi canje-canje';

  @override
  String get trReject => 'Ƙi';

  @override
  String get trComplete =>
      'Alama kamar yadda aka aika (kammala)\n⟦15 ⟧An Amince. Lokacin da kayan sun bar rumbun ajiyar tushe, yi alama an kammala canja wurin don sabunta haja.';

  @override
  String get trCompleteHint =>
      'An amince. Lokacin da kayan sun bar rumbun ajiyar tushe, yi alama an kammala canja wurin don sabunta haja.';

  @override
  String get trNoteLabel => 'Note (ana buƙatar canje-canje ko ƙi)';

  @override
  String get trNoteRequiredChanges => 'Bayyana abin da ya kamata a gyara.';

  @override
  String get trNoteRequiredReject => 'Bayan dalilin kin transfer.';

  @override
  String get trLastNote => 'Labarin ƙarshe';

  @override
  String get trResubmitHint =>
      'Edit da ajiye transfer don mayar da shi domin amincewa.';

  @override
  String get trEventsHeading => 'Tarihi\n⟦22 An gyara';

  @override
  String get trEventCreated => 'Ƙirƙiri';

  @override
  String get trEventUpdated => 'Gyara';

  @override
  String get trEventResubmitted => 'An sake gabatar da shi don amincewa';

  @override
  String get trEventApproved => 'An Amince';

  @override
  String get trEventChangesRequested => 'Canje-canje da ake nema';

  @override
  String get trEventRejected => 'An ƙi';

  @override
  String get trEventCompleted => 'An kammala (akwai kaya)';

  @override
  String get trSlipTitle => 'warehouse transfer slip';

  @override
  String get trApprovedBy => 'An amince akan';

  @override
  String get navDeliveryApprovals => 'Amincewar isarwa';

  @override
  String get whFieldCode => 'warehouse code';

  @override
  String get whFieldCodeHint =>
      'Gajeren lambar musamman, misali WH-001. Bar komai don samar da ɗaya.';

  @override
  String get whFieldType => 'Nau\'\'in Warehouse';

  @override
  String get whFieldContactName => 'A tuntube mutum';

  @override
  String get whFieldContactPhone => 'Tuntuɓi waya';

  @override
  String get whFieldNegative =>
      'Ba da izinin haja zuwa mara kyau (ba a toshe jigilar kaya)';

  @override
  String get whNegativeAllowed => 'Negative stock halatta';

  @override
  String get whTypeOwn => 'Taskokin kansa';

  @override
  String get whTypeWarehouseOnly => 'Warehouse kawai\nƘungiya ta uku (3PL)';

  @override
  String get whTypeThirdParty => 'Na uku (3PL)';

  @override
  String get whTypeTransit => 'Transit / kaya';

  @override
  String get dlApprovalsTitle => 'Amincewar bayanin isarwa';

  @override
  String get dlNewOut => 'Sabuwar bayanin isarwa mai fita';

  @override
  String get dlNewIn =>
      'Sabuwar bayanin isarwa mai shigowa\n⟦14 ⟧Mai fita\n⟦15 ⟧ Mai shigowa';

  @override
  String get dlColDirection => 'Hanyar';

  @override
  String get dlDirOut => 'Mai fita';

  @override
  String get dlDirIn => 'Mai shigowa';

  @override
  String get dlFormOut => 'wa bayanin isarwa mai fita';

  @override
  String get dlFormIn => 'Takardun isarwa mai shigowa';

  @override
  String get dlSaveNew => 'Ajiye bayanin isarwa';

  @override
  String get dlSaveEdit => 'A adana canje-canje';

  @override
  String get dlCompletedHint => 'An kammala. An yi rikodin motsin hannun jari.';

  @override
  String get dlCompleteHintOut =>
      'An Amince. Lokacin da kayan sun bar wurin ajiyar kaya, yi alama ga bayanin da aka kammala don rage haja.\n⟦21 An Amince. Lokacin da kaya suka iso, yiwa alamar bayanin da aka kammala don ƙara haja.';

  @override
  String get dlCompleteHintIn =>
      'An amince. Lokacin da kaya suka iso, yiwa alamar bayanin da aka kammala don ƙara haja.';

  @override
  String get dlCompleteOut =>
      'Alama kamar yadda aka aika (kammala)\n⟦15 ⟧An Amince. Lokacin da kayan sun bar rumbun ajiyar tushe, yi alama an kammala canja wurin don sabunta haja.';

  @override
  String get dlCompleteIn => 'Yi alama kamar yadda aka karɓa (kammala)';

  @override
  String get dlSlipTitle => 'Bayanan bayarwa';

  @override
  String get dlSignSender => 'A aiko ta';

  @override
  String get dlSignReceiver => 'An karɓe ta';

  @override
  String get navGroupExpenses => 'Takarda';

  @override
  String get navGroupCash => 'Kuɗi';

  @override
  String get navStockCount => 'Kirga hannun jari';

  @override
  String get navExpenses => 'Takarda';

  @override
  String get navSuppliers => 'Masu kawo kaya\nSunan bincike, kamfani ko EIN';

  @override
  String get navEmployees => 'Ma\'\'aikata';

  @override
  String get navExpenseReport => 'Rahoton kashe kudi';

  @override
  String get navPaymentReport => 'Rahoton biyan kuɗi';

  @override
  String get navChecks => 'Check';

  @override
  String get navCashBankReport => 'Cash & rahoton banki';

  @override
  String get navCashFlow => 'Rahoton tsabar kudi';

  @override
  String get commonEdit => 'Gyara';

  @override
  String get supTitle => 'Masu kawo kaya\nSunan bincike, kamfani ko EIN';

  @override
  String get supSearch => 'Sunan bincike, kamfani ko EIN';

  @override
  String get supEdit => 'Gyaran kaya';

  @override
  String get supNew => 'Sabon mai kaya\n⟦12⃣ZIP\n⟦13 ⟧ Jerin farashin';

  @override
  String get supName => 'Suna';

  @override
  String get supCompanyName => 'Sunan kamfani';

  @override
  String get supType => 'Nau\'\'i';

  @override
  String get supTypeBusiness => 'Kasuwanci';

  @override
  String get supTypeIndividual => 'Mai Mutum';

  @override
  String get supEin => 'EIN';

  @override
  String get supSsn => 'SSN';

  @override
  String get supEmail => 'Imel';

  @override
  String get supPhone => 'Waya';

  @override
  String get supFax => 'Fax';

  @override
  String get supAddress => 'Adireshi';

  @override
  String get supCity => 'City';

  @override
  String get supState => 'Jiha';

  @override
  String get supZip => 'ZIP';

  @override
  String get supRouting => 'Lambar hanya';

  @override
  String get supAccount => 'Account number';

  @override
  String get supCurrency => 'Kudi';

  @override
  String get supPriceList => 'Jerin farashin';

  @override
  String get supPriceListBuy => 'Saya (SAY)';

  @override
  String get supPriceListSell => 'Sayarwa (SELL)';

  @override
  String get supOpeningBalance => 'Ma\'\'auni na buɗewa';

  @override
  String get supContacts => 'Lambobi';

  @override
  String get supContactName => 'Sunan lamba';

  @override
  String get supAddContact => 'Ƙara lamba';

  @override
  String get supEmpty => 'Babu masu kaya tukuna.';

  @override
  String get empTitle => 'Ma\'\'aikata';

  @override
  String get empEdit => 'Editan ma\'\'aikaci';

  @override
  String get empNew => 'Sabon ma\'\'aikaci';

  @override
  String get empFullName => 'Cikakken suna';

  @override
  String get empEmail => 'Imel';

  @override
  String get empSsn => 'SSN';

  @override
  String get empSsnHint =>
      'Lambobi 4 na ƙarshe ne kawai aka adana.\n⟦22 ⟧ban aiki';

  @override
  String get empRouting => 'Lambar hanya';

  @override
  String get empAccount => 'Account number';

  @override
  String get empCategory => 'Kashi';

  @override
  String get empActive => 'Mai aiki';

  @override
  String get empInactive => 'rashin aiki';

  @override
  String get empEmpty => 'Babu ma\'\'aikata tukuna.';

  @override
  String get expTitle => 'Takarda';

  @override
  String get expNew => 'Sabon kudi';

  @override
  String get expEdit => 'Kudin gyara';

  @override
  String get expFilter => 'Tace ta halin biya';

  @override
  String get expFilterAll => 'Duk';

  @override
  String get expTitleField => 'Take';

  @override
  String get expSupplier => 'Mai kawowa';

  @override
  String get expEmployee => 'Ma\'\'aikaci (an biya daga aljihu)';

  @override
  String get expCategory => 'Kashi';

  @override
  String get expTags => 'Tags';

  @override
  String get expDate => 'Ranar kashe kudi';

  @override
  String get expDueDate => 'wa ranar ƙarshe';

  @override
  String get expTotalWithTax => 'Total (ciki har da haraji)';

  @override
  String get expTaxRate => 'Yawan harajin tallace-tallace %';

  @override
  String expPreview(String subtotal, String tax) {
    return 'Takaitaccen bayani';
  }

  @override
  String get expPaymentStatus => 'Halin biyan kuɗi';

  @override
  String get expPayAccount => 'An biya daga account';

  @override
  String get expPayMethod => 'Hanyar';

  @override
  String get expPayDate => 'Ranar biya';

  @override
  String get expPayAmount => 'Adadin';

  @override
  String get expRecordPayment => 'Biyan kuɗi';

  @override
  String get expNumber => 'No.';

  @override
  String get expPayee => 'Mai bayarwa/ma\'\'aikaci';

  @override
  String get expStatus => 'Matsayi';

  @override
  String get expTotal => 'Total\n⟦16 ⟧Mai inganci har zuwa';

  @override
  String get expOpen => 'Bude adadin';

  @override
  String get expSubtotal => 'Takaitaccen bayani';

  @override
  String get expTax => 'harajin tallace-tallace';

  @override
  String get expPayments => 'Biyan kuɗi';

  @override
  String get expNoPayments => 'Babu biyan kuɗi tukuna.';

  @override
  String get expEmpty => 'Babu kudi a wannan ra\'\'ayi.';

  @override
  String get expStatusUnpaid => 'Don biya';

  @override
  String get expStatusPaid => 'An biya\n⟦11 ⟧Babu';

  @override
  String get expStatusEmployeePaid => 'Ma\'\'aikaci ya biya';

  @override
  String get chkTitle => 'Check';

  @override
  String get chkDirection => 'Hanyar';

  @override
  String get chkDirReceived => 'An karɓa\n⟦20 An fitar';

  @override
  String get chkDirIssued => 'Bayar';

  @override
  String get chkNumber => 'Duba no.';

  @override
  String get chkBank => 'Banki';

  @override
  String get chkFrom => 'An karbo daga\n⟦23 An bayar da shi';

  @override
  String get chkTo => 'Bayar zuwa';

  @override
  String get chkAmount => 'Adadin';

  @override
  String get chkDueDate => 'wa ranar ƙarshe';

  @override
  String get chkAccount => 'Asusu';

  @override
  String get chkAdd => 'Ƙara cak';

  @override
  String get chkStatus => 'Matsayi';

  @override
  String get chkActions => 'Ayyuka';

  @override
  String get chkClear => 'A share\n⟦1 ⟧Bawul';

  @override
  String get chkBounce => 'Bounced';

  @override
  String get chkChooseAccount => 'Zaɓi asusun kuɗi da cak ɗin ya share cikin.';

  @override
  String get chkEmpty => 'Babu cak a wannan ra\'\'ayi.';

  @override
  String get chkStatusPending => 'Ana jiran';

  @override
  String get chkStatusCleared => 'An share\n⟦5 ⟧Bawul';

  @override
  String get chkStatusBounced => 'Bounced';

  @override
  String get cashMovementsTitle => 'Tashin kuɗi na hannu';

  @override
  String get cashAccount => 'Asusu';

  @override
  String get cashDirection => 'Hanyar';

  @override
  String get cashDirIn => 'In\n⟦8 ⟧Fita';

  @override
  String get cashDirOut => 'Fita';

  @override
  String get cashAmount => 'Adadin';

  @override
  String get cashDate => 'Date';

  @override
  String get cashDescription => 'Bayani';

  @override
  String get cashAddMovement => 'Ƙara motsi';

  @override
  String get cashNoMovements => 'Babu motsi don wannan asusu.';

  @override
  String get rptExpenseTitle => 'Rahoton kashe kudi';

  @override
  String get rptPaymentTitle => 'Rahoton biyan kuɗi';

  @override
  String get rptCashBankTitle => 'Cash & rahoton banki';

  @override
  String get rptCashFlowTitle => 'Kashi na kwarara Hasashen';

  @override
  String get rptCashFlowMode => 'Lokacin hasashen\n⟦16';

  @override
  String get rptCategory => 'Kashi';

  @override
  String get rptCount => 'Kidaya';

  @override
  String get rptPaid => 'An biya\n⟦11 ⟧Babu';

  @override
  String get rptOpen => 'Open';

  @override
  String get rptTotal => 'Total\n⟦16 ⟧Mai inganci har zuwa';

  @override
  String get rptTotalPaid => 'Jimlar da aka biya\nHanyar ⟦18\n⟦19\n⟦20 ⟧Fitowa';

  @override
  String get rptMethod => 'Hanyar';

  @override
  String get rptInflow => 'shigowa';

  @override
  String get rptOutflow => 'Fitowa';

  @override
  String get rptNet => 'net';

  @override
  String get rptEmpty => 'Babu bayanai na wannan lokacin.';

  @override
  String get rptTodayBalance => 'Balance a yau';

  @override
  String get rptOverdueReceipts => 'Rasitun da suka wuce';

  @override
  String get rptOverduePayments => 'Biyan kuɗi da suka wuce';

  @override
  String get rptTwelveWeeks => '12 makonni';

  @override
  String get rptTwelveMonths => '12 months';

  @override
  String get rptPeriod => 'Lokaci';

  @override
  String get rptReceipts => 'Rasit';

  @override
  String get rptPayments => 'Biyan kuɗi';

  @override
  String get rptClosing => 'Rufe ma\'\'auni';

  @override
  String get scTitle => 'Kirga hannun jari';

  @override
  String get scWarehouse => 'Warehouse\n⟦8';

  @override
  String get scNote => 'Kirga bayanin kula (na zaɓi)';

  @override
  String get scSave => 'Ajiye kirga';

  @override
  String get scSystem => 'System qty';

  @override
  String get scCounted => 'Kidaya qty';

  @override
  String get scDifference => 'Bambanci';

  @override
  String get scEmpty =>
      'Babu samfuran da aka sa ido.\nAn adana ƙidaya: ⟪0⟫ madaidaiciyar layi (s), canjin net ⟪1⟫.';

  @override
  String scSaved(String lines, String net) {
    return 'Adadin ƙidayar: $lines daidaitacce layi (s), canjin gidan yanar gizo $net.';
  }

  @override
  String get pdOpen => 'Cikakkun bayanai';

  @override
  String get pdTabStock => 'Tarihin haja';

  @override
  String get pdTabPrices => 'Tarihin farashi';

  @override
  String get pdTabSales => 'Tallace-tallace';

  @override
  String get pdTabPurchases => 'Sayayya';

  @override
  String get pdWhen => 'Date';

  @override
  String get pdWarehouse => 'Warehouse\n⟦8';

  @override
  String get pdType => 'Nau\'\'i';

  @override
  String get pdQuantity => 'Yawa';

  @override
  String get pdReference => 'Magana';

  @override
  String get pdBy => 'Ta\n⟦14. Invoice';

  @override
  String get pdInvoice => 'Daftari';

  @override
  String get pdUnitPrice => 'Farashin raka\'\'a';

  @override
  String get pdAmount => 'Adadin';

  @override
  String get pdDeliveryNote => 'Bayanan bayarwa';

  @override
  String get pdCounterparty => 'Jam\'\'iyya';

  @override
  String get pdEmpty => 'Babu tarihi tukuna.';

  @override
  String get quoteFormUsdPerUnit => 'USD akan raka\'\'a 1';

  @override
  String get authEmailInvalid =>
      'Shigar da ingantaccen adireshin imel, misali name@example.com.';

  @override
  String get authNameShort => 'Yi amfani da akalla haruffa 2.';

  @override
  String get authPhoneInvalid =>
      'Shigar da ingantacciyar lambar wayar hannu ta Amurka mai lambobi 10.';

  @override
  String get authPasswordRules =>
      'Kalmar sirri dole ta kasance tana da akalla haruffa 8, da babban harafi, karamin harafi da lamba.';

  @override
  String get authRuleLength => 'Akalla haruffa 8';

  @override
  String get authRuleUpper => 'Babban harafi daya';

  @override
  String get authRuleLower => 'Karamin harafi daya';

  @override
  String get authRuleDigit => 'Lamba daya';

  @override
  String get authVerifyTitle => 'Tabbatar da bayanan tuntuɓarka';

  @override
  String get authVerifySub =>
      'Za mu aika lambar lamba 6 zuwa imel da wayarka. Shigar da kowace lamba don ci gaba.';

  @override
  String get authVerifyEmailLabel => 'Imel';

  @override
  String get authVerifySmsLabel => 'Waya';

  @override
  String get authVerifySendEmail => 'Aika lambar imel';

  @override
  String get authVerifySendSms => 'Aika lambar SMS';

  @override
  String get authVerifyResend => 'Aika sabuwar lamba';

  @override
  String get authVerifyCode => 'Lamba mai lambobi 6';

  @override
  String get authVerifyConfirm => 'Tabbatar';

  @override
  String get authVerifySent => 'An aika lambar. Za ta ƙare cikin mintuna 10.';

  @override
  String get authVerifyNotDelivered =>
      'Ba a iya aika lambar yanzu ba. Sake gwadawa cikin \'yan mintuna.';

  @override
  String get authVerifyWrongCode =>
      'Lambar ba daidai ba ce ko ta ƙare. Nemi sabuwa.';

  @override
  String get authVerifyDone => 'An tabbatar';

  @override
  String get authVerifyContinue => 'Ci gaba';

  @override
  String get authVerifyNeedBoth => 'Tabbatar da imel da wayarka don ci gaba.';

  @override
  String get authEmailTaken =>
      'Wannan imel yana da asusu. Shiga maimakon haka.';

  @override
  String get authMobileTaken =>
      'Wannan lamba tana da asusu. Shiga maimakon haka.';

  @override
  String get authCheckFailed =>
      'Ba a iya dubawa yanzu ba. Fita daga filin ka sake gwadawa.';

  @override
  String get authRuleMatch => 'Kalmomin sirri sun dace';

  @override
  String get gsAgreeAccuracyText =>
      'Na tabbatar cewa bayanan kamfanin da na shigar daidai ne kuma ina da izinin yin aiki a madadin wannan ƙungiyar.';

  @override
  String get gsAgreeCommLink => 'Yarda da Sadarwa ta Lantarki';

  @override
  String get gsAgreeCommText =>
      'Na amince in karɓi imel, saƙonnin rubutu da sanarwa na cikin manhaja daga Ayanlab game da asusuna da harajina.';

  @override
  String get gsAgreeEsignLink => 'Yarda da Sa hannu na Lantarki';

  @override
  String get gsAgreeEsignText =>
      'Na amince in karɓa in sa hannu kan takardu ta hanyar lantarki kamar yadda aka bayyana a Yarda da E-Sign.';

  @override
  String get gsAgreementsSub =>
      'Karanta kowane takarda sannan ka yi alama don ci gaba. Maɓallin zai buɗe idan an yi alama a duka biyar.';

  @override
  String get gsAgreementsTitle => 'Mataki na ƙarshe';

  @override
  String get gsAgreePrivacyLink => 'Sanarwar Sirri';

  @override
  String get gsAgreePrivacyText =>
      'Na karanta Sanarwar Sirri kuma na amince da sarrafawa da raba bayanaina na sirri kamar yadda aka bayyana a ciki.';

  @override
  String get gsAgreeTermsLink => 'Sharuɗɗan Sabis';

  @override
  String get gsAgreeTermsText =>
      'Na karanta kuma na amince da Sharuɗɗan Sabis.';

  @override
  String get gsBack => 'Koma baya';

  @override
  String get gsCheckApproval => 'An amince da ƙungiya';

  @override
  String get gsCheckCompany => 'An adana bayanan kamfani';

  @override
  String get gsCheckDocuments => 'An loda takardun da ake buƙata';

  @override
  String get gsCheckEmail => 'An tabbatar da imel';

  @override
  String get gsCheckMobile => 'An tabbatar da waya';

  @override
  String get gsCompanySub =>
      'Shigar da cikakkun bayanan kasuwancinku na doka kamar yadda suke a takardun IRS da na jiha.';

  @override
  String get gsCompanyTitle => 'Bayanan kamfani';

  @override
  String get gsContinue => 'Ci gaba';

  @override
  String get gsDocOptional => 'Zaɓi';

  @override
  String get gsDocRequired => 'Dole';

  @override
  String get gsDocsWebOnly =>
      'A yanzu ana loda takardu ne a manhajar yanar gizo kawai.';

  @override
  String get gsDocumentsNeedCompany => 'Da farko ku adana bayanan kamfaninku.';

  @override
  String get gsDocumentsSub =>
      'Loda takardun da ake buƙata a manhajar yanar gizo, sannan ku aika ƙungiyar don dubawa.';

  @override
  String get gsDocumentsTitle => 'Takardu da amincewa';

  @override
  String get gsEinLocked => 'Ba za a iya canza EIN bayan amincewa ba.';

  @override
  String get gsEntityCCorporation => 'Kamfanin C';

  @override
  String get gsEntityLLC => 'Kamfanin iyakantaccen abin alhaki (LLC)';

  @override
  String get gsEntityNonprofit => 'Ƙungiyar da ba ta riba ba';

  @override
  String get gsEntityPartnership => 'Haɗin gwiwa';

  @override
  String get gsEntitySCorporation => 'Kamfanin S';

  @override
  String get gsEntitySoleProprietorship => 'Kasuwancin mutum ɗaya';

  @override
  String get gsErrEin => 'Shigar da EIN mai lambobi 9, misali 12-3456789.';

  @override
  String get gsErrEmail => 'Shigar da ingantaccen adireshin imel.';

  @override
  String gsErrLength(int min, int max) {
    return 'Shigar da haruffa $min zuwa $max.';
  }

  @override
  String get gsErrPercent => 'Shigar da lamba mai cikakke daga 1 zuwa 100.';

  @override
  String get gsErrPhone =>
      'Shigar da ingantacciyar lambar wayar US mai lambobi 10.';

  @override
  String get gsErrRequired => 'Wannan filin yana da mahimmanci.';

  @override
  String get gsErrUrl => 'Fara da http:// ko https://';

  @override
  String get gsErrZip => 'Shigar da lambar ZIP mai lambobi 5 ko ZIP+4.';

  @override
  String get gsFAddress1 => 'Adireshin titi';

  @override
  String get gsFAddress2 => 'Suite / unit (zaɓi)';

  @override
  String get gsFBusinessEmail => 'Imel na kasuwanci (zaɓi)';

  @override
  String get gsFCity => 'Birni';

  @override
  String get gsFDba => 'DBA / sunan kasuwanci (zaɓi)';

  @override
  String get gsFEin => 'EIN (Lambar Gano Ma\'aikaci)';

  @override
  String get gsFEntityType => 'Nau\'in ƙungiya';

  @override
  String get gsFIndustry => 'Masana\'anta (zaɓi)';

  @override
  String get gsFLegalName => 'Sunan kasuwanci na doka';

  @override
  String get gsFOwnerName => 'Cikakken suna';

  @override
  String get gsFOwnerPercent => 'Kashi na mallaka';

  @override
  String get gsFOwnerTitle => 'Mukami (misali Owner, CEO ko Managing Member)';

  @override
  String get gsFPhone => 'Wayar kasuwanci (US)';

  @override
  String get gsFState => 'Jiha';

  @override
  String get gsFStateFormed => 'Jihar kafawa';

  @override
  String get gsFWebsite => 'Shafin yanar gizo (zaɓi)';

  @override
  String get gsFZip => 'Lambar ZIP';

  @override
  String get gsHomeOpening =>
      'An amince da komai. Wurin aiki zai buɗe a lokacin da kuka sake buɗe manhajar.';

  @override
  String get gsHomeSub =>
      'Kammala waɗannan matakan. Sauran shafuka za su buɗe idan duk sun cika.';

  @override
  String gsHomeTitle(String name) {
    return 'Barka da zuwa, $name';
  }

  @override
  String get gsHomeWaiting =>
      'Ƙungiyarku tana jiran amincewa. Za ku sami shiga da zarar an amince da ita.';

  @override
  String get gsLockedHint =>
      'Zai buɗe idan an tabbatar da imel, waya da kamfani kuma an amince da su';

  @override
  String get gsNavCompany => 'Kamfani';

  @override
  String get gsNavDocuments => 'Takardu da amincewa';

  @override
  String get gsNavHome => 'Fara';

  @override
  String get gsNavProfile => 'Bayanin martaba';

  @override
  String get gsNavVerifyEmail => 'Tabbatar da imel';

  @override
  String get gsNavVerifyMobile => 'Tabbatar da waya';

  @override
  String get gsNo => 'A\'a';

  @override
  String get gsOpen => 'Buɗe';

  @override
  String get gsProfileName => 'Suna';

  @override
  String get gsProfileOrg => 'Ƙungiya';

  @override
  String get gsProfileSub => 'Bayanan asusunku da matsayin tabbatarwa.';

  @override
  String get gsProfileTitle => 'Bayanin martaba';

  @override
  String gsReviewStatus(String status) {
    return 'Matsayin dubawa: $status';
  }

  @override
  String get gsSaveContinue => 'Ajiye kuma ci gaba';

  @override
  String get gsSectionAddress => 'Adireshin kasuwanci';

  @override
  String get gsSectionContact => 'Tuntuɓa';

  @override
  String get gsSectionOwner => 'Mai mallaka ko mai sa hannu';

  @override
  String get gsStepAgreements => '3. Yarjejeniyoyi';

  @override
  String get gsStepCompany => '2. Kamfani';

  @override
  String get gsSubmitReview => 'Aika don dubawa';

  @override
  String get gsVerifyEmailLabel => 'Imel';

  @override
  String get gsVerifyEmailSub =>
      'Shigar da lambar lambobi 6 da muka aika zuwa imel ɗinku.';

  @override
  String get gsVerifyMobileLabel => 'Waya';

  @override
  String get gsVerifyMobileSub =>
      'Shigar da lambar lambobi 6 da muka aika zuwa wayarku.';

  @override
  String get gsYes => 'Eh';

  @override
  String get authEmailLabel => 'Imel';

  @override
  String get gsStepOrg => '1. Ƙungiya';

  @override
  String get gsOrgTitle => 'Zaɓi ƙungiyarka';

  @override
  String get gsOrgSub =>
      'Shiga kamfanin da ke amfani da Ayanlab, ko ƙirƙiri sabuwar ƙungiya. Shiga yana buƙatar amincewar admin.';

  @override
  String get gsOrgJoinTitle => 'Shiga ƙungiyar da ke akwai';

  @override
  String get gsOrgSearchHint => 'Sunan ƙungiya ko lambar ta';

  @override
  String get gsOrgSearch => 'Bincika';

  @override
  String get gsOrgNone =>
      'Babu ƙungiyar da aka amince da ita da ta dace da bincikenka.';

  @override
  String get gsOrgRequest => 'Nemi shiga';

  @override
  String get gsOrgCreateTitle => 'Ƙirƙiri sabuwar ƙungiya';

  @override
  String get gsOrgCreateSub =>
      'Za ka zama admin ƙungiyar. Na gaba za ka shigar da bayanan kamfani.';

  @override
  String get gsOrgCreateButton => 'Ƙirƙiri ƙungiya';

  @override
  String gsJoinedPending(String name) {
    return 'An aika buƙatarka ta shiga $name. Samun dama zai buɗe idan admin ya amince.';
  }

  @override
  String get gsCompanyJoinedNote =>
      'Admin ɗin ƙungiyarka ne kaɗai zai iya gyara bayanan kamfaninta.';

  @override
  String get gsCompanyEditSub =>
      'Sabunta cikakkun bayanan kasuwancinka na doka. Ana duba canje-canje bisa ƙa\'idojin dandamali.';

  @override
  String get gsSaveChanges => 'Ajiye canje-canje';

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
