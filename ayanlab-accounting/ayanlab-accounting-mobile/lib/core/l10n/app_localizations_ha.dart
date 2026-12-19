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
}
