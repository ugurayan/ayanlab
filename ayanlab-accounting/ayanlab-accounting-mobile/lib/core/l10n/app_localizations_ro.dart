// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get appName => 'Ayanlab Contabilitate';

  @override
  String get appTagline =>
      'Taxa pe vânzări pentru întreprinderile mici din SUA';

  @override
  String get commonLanguage => 'Limba';

  @override
  String get commonUnexpectedError =>
      'Ceva a mers prost. Vă rugăm să încercați din nou.';

  @override
  String get commonSave => 'Salvați';

  @override
  String get commonCancel => 'Anulează';

  @override
  String get commonRemove => 'Eliminați';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonSelect => 'Selectați';

  @override
  String get commonYes => 'Da';

  @override
  String get commonNo => 'Nu';

  @override
  String get commonNone => '—';

  @override
  String get commonOnFile => 'În dosar';

  @override
  String get navDashboard => 'Tabloul de bord';

  @override
  String get navInvoices => 'Facturi';

  @override
  String get navCustomers => 'Clienți';

  @override
  String get navProducts => 'Produse';

  @override
  String get navReports => 'Taxa pe vânzări';

  @override
  String get navSettings => 'Setări';

  @override
  String get dashboardTitle => 'Tabloul de bord';

  @override
  String get dashboardOpenReceivable => 'Creanțe deschise';

  @override
  String get dashboardOpenInvoices => 'Facturi neplătite';

  @override
  String get dashboardTaxCollected => 'Taxa colectată (toate facturile)';

  @override
  String get statusDraft => 'Ciornă';

  @override
  String get statusSent => 'Trimis';

  @override
  String get statusPartiallyPaid => 'Plătit parțial';

  @override
  String get statusPaid => 'Plătit';

  @override
  String get statusVoid => 'Vol';

  @override
  String get invoicesTitle => 'Facturi';

  @override
  String get invoicesNew => 'Factură nouă';

  @override
  String get invoicesColNumber => 'Nu.';

  @override
  String get invoicesColDate => 'Date';

  @override
  String get invoicesColState => 'State';

  @override
  String get invoicesColStatus => 'Stare';

  @override
  String get invoicesColTax => 'Taxa';

  @override
  String get invoicesColTotal => 'Total';

  @override
  String get invoicesColBalance => 'Echilibru';

  @override
  String get invoicesEmpty => 'Încă nu există facturi.';

  @override
  String get invoicesSend => 'Trimite';

  @override
  String get invoicesRecordPayment => 'Înregistrează plata';

  @override
  String get invoicesPaymentAmountPrompt => 'Suma de plată';

  @override
  String get invoiceFormTitle => 'Factură nouă';

  @override
  String get invoiceFormCustomer => 'Client';

  @override
  String get invoiceFormIssueDate => 'Data facturii';

  @override
  String get invoiceFormColProduct => 'Produs';

  @override
  String get invoiceFormColDescription => 'Descriere';

  @override
  String get invoiceFormColQty => 'Cant';

  @override
  String get invoiceFormColUnitPrice => 'Preț unitar';

  @override
  String get invoiceFormColTaxable => 'Impozabil';

  @override
  String get invoiceFormAddLine => 'Adăugați o linie';

  @override
  String get invoiceFormRemoveLine => 'Eliminați';

  @override
  String get invoiceFormSubtotal => 'Subtotal';

  @override
  String get invoiceFormStateTax => 'Taxa de stat';

  @override
  String get invoiceFormLocalTax => 'Taxa locală';

  @override
  String get invoiceFormTotal => 'Total';

  @override
  String get invoiceFormTaxHint =>
      'Selectați un client pentru a calcula impozitul.';

  @override
  String get invoiceFormSaveDraft => 'Salvați ca schiță';

  @override
  String get invoiceFormDiscard => 'Aruncă';

  @override
  String get customersTitle => 'Clienți';

  @override
  String get customersAdd => 'Adăugați client';

  @override
  String get customersFieldName => 'Nume';

  @override
  String get customersFieldEmail => 'E-mail';

  @override
  String get customersFieldShipState => 'Starea expedierii';

  @override
  String get customersFieldShipCity => 'Orașul de expediere';

  @override
  String get customersFieldShipZip => 'Cod poștal';

  @override
  String get customersFieldExemption => 'Certificat de scutire';

  @override
  String get customersColName => 'Nume';

  @override
  String get customersColEmail => 'E-mail';

  @override
  String get customersColShipState => 'Starea expedierii';

  @override
  String get customersColExempt => 'Exceptat';

  @override
  String get productsTitle => 'Produse';

  @override
  String get productsAdd => 'Adăugați produsul';

  @override
  String get productsFieldName => 'Nume';

  @override
  String get productsFieldUnitPrice => 'Preț unitar';

  @override
  String get productsFieldTaxable => 'Impozabil';

  @override
  String get productsColName => 'Nume';

  @override
  String get productsColUnitPrice => 'Preț unitar';

  @override
  String get productsColTaxable => 'Impozabil';

  @override
  String get reportsTitle => 'Raport de taxe pe vânzări';

  @override
  String get reportsFrom => 'De la';

  @override
  String get reportsTo => 'Pentru a';

  @override
  String get reportsRun => 'Obțineți raportul';

  @override
  String get reportsColState => 'State';

  @override
  String get reportsColInvoices => 'Facturi';

  @override
  String get reportsColSales => 'Vânzări';

  @override
  String get reportsColStateTax => 'Taxa de stat';

  @override
  String get reportsColLocalTax => 'Taxa locală';

  @override
  String get reportsColTotalTax => 'Taxa totală';

  @override
  String get reportsEmpty => 'Nu există date pentru această perioadă.';

  @override
  String get settingsTitle => 'Setări de afaceri';

  @override
  String get settingsNote =>
      'Alegeți statele în care trebuie să colectați impozitul pe vânzări.';

  @override
  String get settingsFieldName => 'Numele companiei';

  @override
  String get settingsFieldState => 'Starea de domiciliu (2 litere)';

  @override
  String get settingsFieldNexus =>
      'State cu impozitul pe vânzări (separate prin virgulă)';

  @override
  String settingsSaved(String name, String nexus, String state) {
    return 'Salvat: $name · $state · taxa pe vânzări indică: $nexus';
  }

  @override
  String get invoiceFormProductOptional => 'Produs (opțional)';

  @override
  String get invoiceFormSaving => 'Se salvează…';

  @override
  String mobilePaymentRecorded(String amount, String number) {
    return '$number: $amount colectate';
  }

  @override
  String mobileLoadFailed(String error) {
    return 'Nu s-a putut încărca: $error';
  }

  @override
  String mobileInvoiceSubtitle(String date, String state, String tax) {
    return '$date · $state · impozit $tax';
  }

  @override
  String get dashboardPanelReceivables => 'Creante';

  @override
  String get dashboardPanelTax => 'Taxa pe vânzări';

  @override
  String get dashboardGaugeCollected => 'Colectate';

  @override
  String get dashboardGaugeOverdue => 'Overdue';

  @override
  String get dashboardStatUnpaid => 'Sold neplătit';

  @override
  String get dashboardStatOverdue => 'Sold restante';

  @override
  String get dashboardStatInvoices => 'Facturi emise';

  @override
  String get dashboardStatTax => 'Taxa pe facturile emise';

  @override
  String get dashboardPanelCollections => 'Colecții așteptate';

  @override
  String get dashboardPanelMonthly => 'Facturat vs încasat';

  @override
  String get dashboardPanelTaxStates => 'Taxa pe vânzări pe stat';

  @override
  String get dashboardKpiOverdue => 'Overdue';

  @override
  String get dashboardKpiCollected => 'Colectate';

  @override
  String get dashboardKpiUnpaid => 'Neplătit';

  @override
  String get dashboardChartWeekTitle =>
      'Urmtoarele 12 saptamani, pana la data scadentei';

  @override
  String get dashboardChartOverdueBucket => 'Overdue';

  @override
  String get dashboardLegendInvoiced => 'Facturat';

  @override
  String get dashboardLegendCollected => 'Colectate';

  @override
  String get dashboardLegendExpected => 'Așteptată';

  @override
  String get dashboardNoData => 'Nu există date încă.';

  @override
  String get dashboardStateUnknown => 'Fără stare';

  @override
  String get settingsAccountTitle => 'Cont';

  @override
  String get settingsAccountNote =>
      'Profil de spațiu de lucru pentru acest cont. Conectarea nu este încă conectată.';

  @override
  String get settingsBusinessTitle => 'Detalii despre afacere';

  @override
  String get notificationsTitle => 'Notificări';

  @override
  String get notificationsOpen => 'Deschide notificările';

  @override
  String get notificationsEmpty => 'Fără facturi restante.';

  @override
  String notificationsOverdue(String amount, String number) {
    return '$number este întârziat: $amount scade';
  }

  @override
  String get navStockGroup => 'Stoc';

  @override
  String get navWarehouses => 'Depozite';

  @override
  String get navTransfers => 'Transferuri';

  @override
  String get navDeliveriesOut => 'Livrări de ieșire';

  @override
  String get navDeliveriesIn => 'Livrări primite';

  @override
  String get navPriceLists => 'Liste de prețuri';

  @override
  String get navMovements => 'Istoricul stocurilor';

  @override
  String get navStockReport => 'Raport de stoc';

  @override
  String get stockProductsTitle => 'Produse și servicii';

  @override
  String get stockWarehousesTitle => 'Depozite';

  @override
  String get stockTransfersTitle => 'Transferuri depozit';

  @override
  String get stockDeliveriesOutTitle => 'Bonete de livrare de ieșire';

  @override
  String get stockDeliveriesInTitle => 'Bonete de livrare primite';

  @override
  String get stockPriceListsTitle => 'Liste de prețuri';

  @override
  String get stockHistoryTitle => 'Istoricul stocurilor';

  @override
  String get stockReportTitle => 'Stoc la îndemână';

  @override
  String get stockHistoryEmpty => 'Încă nu există mișcări de stoc.';

  @override
  String get stockFieldSku => 'SKU';

  @override
  String get stockFieldBarcode => 'Cod de bare';

  @override
  String get stockFieldCategory => 'Categorie';

  @override
  String get stockFieldUnit => 'Unitate de măsură';

  @override
  String get stockFieldPurchasePrice => 'Preț de achiziție';

  @override
  String get stockFieldTrack => 'Urmăriți stocul';

  @override
  String get stockFieldOpeningStock => 'Stocul de deschidere';

  @override
  String get stockFieldOpeningWarehouse => 'Deschidere depozit stoc';

  @override
  String get stockFieldCritical => 'Nivelul stocului critic';

  @override
  String get stockFieldCriticalAlert => 'Alertă când stocul este scăzut';

  @override
  String get stockChooseWarehouse => 'Alege depozit';

  @override
  String get stockChooseCustomer => 'Alegeți clientul';

  @override
  String get stockChooseProduct => 'Alegeți produsul';

  @override
  String get stockAddWarehouse => 'Adăugați depozit';

  @override
  String get stockFieldWarehouseName => 'Numele depozitului';

  @override
  String get stockFieldAddress => 'Address';

  @override
  String get stockFieldState => 'State';

  @override
  String get stockFieldFromWarehouse => 'Din depozit';

  @override
  String get stockFieldToWarehouse => 'La depozit';

  @override
  String get stockFieldDeliveredBy => 'Livrat de';

  @override
  String get stockFieldReceivedBy => 'Primit de';

  @override
  String get stockFieldIssueDate => 'Date';

  @override
  String get stockCreateTransfer => 'Creează transfer';

  @override
  String get stockFieldShipFrom => 'Expediere din depozit';

  @override
  String get stockFieldReceiveInto => 'Primiți în depozit';

  @override
  String get stockFieldCustomer => 'Client';

  @override
  String get stockFieldCounterpartyOut => 'Numele clientului';

  @override
  String get stockFieldCounterpartyIn => 'Numele furnizorului';

  @override
  String get stockFieldTitle => 'Titlu';

  @override
  String get stockFieldShipAddress => 'Adresa de expediere';

  @override
  String get stockFieldCity => 'City';

  @override
  String get stockFieldZip => 'Cod poștal';

  @override
  String get stockFieldDeliveryMethod => 'Metoda de livrare';

  @override
  String get stockMethodCarrier => 'Carrier';

  @override
  String get stockMethodCourier => 'Curier';

  @override
  String get stockFieldDriver => 'Numele șoferului';

  @override
  String get stockFieldVehiclePlate => 'Plăcuța vehiculului';

  @override
  String get stockCreateDeliveryOut => 'Creați un bon de livrare';

  @override
  String get stockCreateDeliveryIn => 'Creați nota de livrare primită';

  @override
  String get stockFieldListName => 'Numele listei de prețuri';

  @override
  String get stockFieldScope => 'Reducerea se aplică la';

  @override
  String get stockScopeAll => 'Toate produsele';

  @override
  String get stockScopeCategory => 'O categorie';

  @override
  String get stockScopeSelected => 'Produse selectate';

  @override
  String get stockFieldBulkDiscount => '% reducere';

  @override
  String get stockColSelect => 'Selectați';

  @override
  String get stockColDiscount => '% reducere';

  @override
  String get stockColNewPrice => 'Preț nou';

  @override
  String get stockCreatePriceList => 'Creați lista de prețuri';

  @override
  String get stockColProduct => 'Produs';

  @override
  String get stockColQuantity => 'Cantitate';

  @override
  String get stockAddLine => 'Adăugați o linie';

  @override
  String get stockColNumber => 'Număr';

  @override
  String get stockColDate => 'Date';

  @override
  String get stockColFrom => 'De la';

  @override
  String get stockColTo => 'Pentru a';

  @override
  String get stockColMovement => 'Mișcare';

  @override
  String get stockColWarehouse => 'Depozit';

  @override
  String get stockColCounterparty => 'Client/furnizor';

  @override
  String get stockColSku => 'SKU';

  @override
  String get stockColProductCode => 'Produs';

  @override
  String get stockColOnHand => 'La îndemână';

  @override
  String get stockColCostValue => 'Valoarea costului';

  @override
  String get stockColSaleValue => 'Valoare de vânzare';

  @override
  String get stockColProfit => 'Profit potențial';

  @override
  String get stockTotalSaleValue => 'Valoarea estimată a vânzărilor';

  @override
  String get stockTotalCostValue => 'Valoarea costului estimat';

  @override
  String get stockTotalProfit => 'Profit potențial';

  @override
  String get stockUnitEach => 'Fiecare';

  @override
  String get stockUnitBox => 'Cutie';

  @override
  String get stockUnitPair => 'Pereche';

  @override
  String get stockUnitPound => 'Pound';

  @override
  String get stockUnitKilogram => 'Kilogram';

  @override
  String get stockUnitLiter => 'Litri';

  @override
  String get stockUnitHour => 'Oră';

  @override
  String get stockTypeOpening => 'Stocul de deschidere';

  @override
  String get stockTypeDeliveryOut => 'Livrare la ieșire';

  @override
  String get stockTypeDeliveryIn => 'Livrare primită';

  @override
  String get stockTypeTransferOut => 'Transfer afară';

  @override
  String get stockTypeTransferIn => 'Transfer în';

  @override
  String get navCash => 'Numerar și bănci';

  @override
  String get navTemplates => 'Șabloane';

  @override
  String get cashTitle => 'Numerar și bănci';

  @override
  String get cashReportTitle => 'Cash / raport bancar';

  @override
  String get cashAccountsTitle => 'Conturi';

  @override
  String get cashPeriodDay => 'Ziua';

  @override
  String get cashPeriodWeek => 'Săptămâna';

  @override
  String get cashPeriodMonth => 'Lună';

  @override
  String get cashPeriodYear => 'Anul';

  @override
  String get cashTotalInflow => 'Cash total in';

  @override
  String get cashTotalBalance => 'Sold total';

  @override
  String get cashColName => 'Cont';

  @override
  String get cashColType => 'Type';

  @override
  String get cashColInflow => 'Încasare';

  @override
  String get cashColBalance => 'Echilibru';

  @override
  String get cashReportEmpty => 'Niciun cont încă.';

  @override
  String get cashTypeCash => 'Numerar';

  @override
  String get cashTypeBank => 'Banca';

  @override
  String get cashFieldName => 'Numele contului';

  @override
  String get cashFieldType => 'Type';

  @override
  String get cashFieldCurrency => 'Moneda';

  @override
  String get cashFieldOpeningBalance => 'Sold de deschidere';

  @override
  String get cashFieldOpeningDate => 'Data deschiderii';

  @override
  String get cashAdd => 'Salvează contul';

  @override
  String get cashColCurrency => 'Moneda';

  @override
  String get cashColOpening => 'Sold de deschidere';

  @override
  String get cashColOpeningDate => 'Data deschiderii';

  @override
  String get cashColActive => 'Activ';

  @override
  String get cashDeactivate => 'Dezactivați';

  @override
  String get cashActivate => 'Activați';

  @override
  String get cashEmpty => 'Niciun cont încă.';

  @override
  String get templatesTitle => 'Șabloane de documente';

  @override
  String get templatesTypeInvoice => 'Șabloane de factură';

  @override
  String get templatesTypeQuote => 'Șabloane de citate';

  @override
  String get templatesFieldName => 'Numele șablonului';

  @override
  String get templatesFieldTitle => 'Titlul documentului';

  @override
  String get templatesFieldHeader => 'Notă de antet';

  @override
  String get templatesFieldFooter => 'Notă de subsol';

  @override
  String get templatesFieldTaxBreakdown => 'Afișați defalcarea fiscală';

  @override
  String get templatesFieldDefault => 'Setat ca implicit';

  @override
  String get templatesAdd => 'Salvați șablonul';

  @override
  String get templatesColName => 'Șablon';

  @override
  String get templatesColTitle => 'Titlu';

  @override
  String get templatesColFooter => 'Notă de subsol';

  @override
  String get templatesColTaxBreakdown => 'Defalcare fiscală';

  @override
  String get templatesColDefault => 'Implicit';

  @override
  String get templatesDefaultBadge => 'Implicit';

  @override
  String get templatesMakeDefault => 'Setarea implicită';

  @override
  String get templatesEmpty => 'Nu există încă șabloane.';

  @override
  String get navQuotes => 'Citate';

  @override
  String get quotesTitle => 'Citate';

  @override
  String get quotesNew => 'Citat nou';

  @override
  String get quotesFormTitle => 'Citat nou';

  @override
  String get quotesEmpty => 'Fără citate încă.';

  @override
  String get quotesColNumber => 'Citat';

  @override
  String get quotesColCustomer => 'Client';

  @override
  String get quotesColDate => 'Date';

  @override
  String get quotesColStatus => 'Stare';

  @override
  String get quotesColTotal => 'Total';

  @override
  String get quotesColProduct => 'Produs';

  @override
  String get quotesColDescription => 'Descriere';

  @override
  String get quotesColQty => 'Cant';

  @override
  String get quotesColUnitPrice => 'Preț unitar';

  @override
  String get quotesColTaxable => 'Impozabil';

  @override
  String get quotesStatusDraft => 'Ciornă';

  @override
  String get quotesStatusSent => 'Trimis';

  @override
  String get quotesStatusAccepted => 'Acceptat';

  @override
  String get quotesStatusRejected => 'Respins';

  @override
  String get quotesStatusConverted => 'Convertit în factură';

  @override
  String get quotesSend => 'Trimite';

  @override
  String get quotesAccept => 'Accept';

  @override
  String get quotesReject => 'Respinge';

  @override
  String get quotesConvert => 'Conversie în factură';

  @override
  String get quotesConvertedNote => 'Facturat';

  @override
  String get quotesFieldCustomer => 'Client';

  @override
  String get quotesFieldTitle => 'Citat titlul';

  @override
  String get quotesFieldIssueDate => 'Data emiterii';

  @override
  String get quotesFieldValidUntil => 'Valabil până la';

  @override
  String get quotesFieldConditions => 'Condiții';

  @override
  String get quotesAddLine => 'Adăugați o linie';

  @override
  String get quotesTotalEstimate => 'Total estimat';

  @override
  String get quotesSave => 'Salvați cotația';

  @override
  String get quotesConvertedMsg => 'Convertit în factură';

  @override
  String get navSalesReport => 'Raport de vânzări';

  @override
  String get navCollectionsReport => 'Raport de colectare';

  @override
  String get navIncomeReport => 'Venituri și cheltuieli';

  @override
  String get salesReportTitle => 'Raport de vânzări';

  @override
  String get salesReportWithTax => 'Taxe incluse';

  @override
  String get salesReportWithoutTax => 'Taxe excluse';

  @override
  String get salesReportColAmount => 'Suma';

  @override
  String get salesReportEmpty => 'Fără facturi în această perioadă.';

  @override
  String get salesReportTotal => 'Total';

  @override
  String get collectionsTitle => 'Raport de colectare';

  @override
  String get collectionsUnplanned => 'Neplanificat';

  @override
  String get collectionsOverdue => 'Overdue';

  @override
  String get collectionsCollected => 'Colectate în perioada';

  @override
  String get collectionsAvgOverdue => 'Media întârziat';

  @override
  String get collectionsDays => 'zile';

  @override
  String get collectionsColBucket => 'Găleată';

  @override
  String get collectionsColCount => 'Facturi';

  @override
  String get collectionsColAmount => 'Sold deschis';

  @override
  String get collectionsBucketUnplanned => 'Neplanificat (fără termen limită)';

  @override
  String get collectionsBucketCurrent => 'Actual';

  @override
  String get collectionsBucketDays130 => '1–30 de zile restante';

  @override
  String get collectionsBucketDays3160 => '31–60 de zile restante';

  @override
  String get collectionsBucketDays6190 => '61–90 de zile întârziate';

  @override
  String get collectionsBucketDays91120 => '91–120 de zile restante';

  @override
  String get collectionsBucketDays120Plus => '120+ zile întârziate';

  @override
  String get incomeReportTitle => 'Raport de venituri și cheltuieli';

  @override
  String get incomeReportIncome => 'Venit (facturat)';

  @override
  String get incomeReportCollected => 'Colectate';

  @override
  String get incomeReportExpenses => 'Cheltuieli';

  @override
  String get incomeReportNoExpenseModule =>
      'Urmărirea cheltuielilor nu este încă disponibilă, așa că cheltuielile nu sunt incluse.';

  @override
  String get navReportsHub => 'Rapoarte';

  @override
  String get navGroupSales => 'Vânzări';

  @override
  String get navGroupFinance => 'Finanțe';

  @override
  String get navGroupStock => 'Stoc';

  @override
  String get loginTitle => 'Conectați-vă';

  @override
  String get loginSubtitle => 'Utilizați contul platformei Ayanlab.';

  @override
  String get loginEmail => 'E-mail';

  @override
  String get loginPassword => 'Parolă';

  @override
  String get loginSubmit => 'Conectați-vă';

  @override
  String get loginSigningIn => 'Se conectează...';

  @override
  String get loginFailed => 'E-mail sau parolă nevalidă.';

  @override
  String get loginLoadingPermissions => 'Se încarcă accesul...';

  @override
  String get navLogout => 'Deconectați-vă';

  @override
  String get authCreateAccount => 'Creați cont';

  @override
  String get authHaveAccount => 'Ai deja un cont? Conectați-vă';

  @override
  String get authForgotPassword => 'Ați uitat parola?';

  @override
  String get authForgotUsername => 'Ați uitat numele de utilizator?';

  @override
  String get authSignupTitle => 'Creează-ți contul';

  @override
  String get authSignupSub =>
      'Administratorul dvs. vă atribuie accesul după ce vă alăturați.';

  @override
  String get authFirstName => 'Prenume';

  @override
  String get authLastName => 'Nume de familie';

  @override
  String get authPhone => 'Telefon mobil (SUA)';

  @override
  String get authConfirmPassword => 'Confirmați parola';

  @override
  String get authPasswordShort => 'Folosiți cel puțin 8 caractere.';

  @override
  String get authPasswordMismatch => 'Parolele nu se potrivesc.';

  @override
  String get authSignupDone =>
      'Cont creat. Verificați e-mailul pentru a o confirma, apoi conectați-vă.';

  @override
  String get authForgotTitle => 'Resetați parola';

  @override
  String get authForgotSub =>
      'Introduceți e-mailul sau mobilul dvs. Dacă există un cont, trimitem un link de resetare.';

  @override
  String get authSendLink => 'Trimite linkul de resetare';

  @override
  String get authSentGeneric =>
      'Dacă există un cont, i-am trimis instrucțiuni. Deschideți linkul în e-mailul dvs. sau inserați codul de mai jos.';

  @override
  String get authEmailOrPhone => 'E-mail sau mobil';

  @override
  String get authBackToLogin => 'Înapoi pentru a vă conecta';

  @override
  String get authResetTitle => 'Alegeți o nouă parolă';

  @override
  String get authResetSub =>
      'Inserați codul din e-mailul dvs. și alegeți o nouă parolă.';

  @override
  String get authResetToken => 'Resetați codul';

  @override
  String get authNewPassword => 'Parolă nouă';

  @override
  String get authResetSubmit => 'Setați o nouă parolă';

  @override
  String get authResetDone =>
      'Parola a fost actualizată. Conectați-vă cu noua parolă.';

  @override
  String get authUsernameTitle => 'V-ați uitat numele de utilizator?';

  @override
  String get authUsernameSub =>
      'Introduceți adresa de e-mail sau mobilul dvs. Vă trimitem e-mailul de conectare la adresa din dosar.';

  @override
  String get authUsernameSubmit => 'Trimite numele de utilizator';

  @override
  String get authUsernameSent =>
      'Dacă există un cont, i-am trimis numele de utilizator.';

  @override
  String get authPendingAccess =>
      'Contul tău nu are încă acces. Solicitați administratorului organizației dvs. să atribuie un rol.';

  @override
  String get customersColCompany => 'Companie';

  @override
  String get customersColTaxId => 'EIN / SSN';

  @override
  String get customersColCurrency => 'Moneda';

  @override
  String get quotesConvertUsdOnly =>
      'Deocamdată pot fi convertite doar cotațiile USD';

  @override
  String get quoteFormNamePlaceholder => 'de ex. Cotație anuală de licență';

  @override
  String get quoteFormCustomer => 'Client';

  @override
  String get quoteFormCustomerPlaceholder =>
      'Tastați cel puțin 3 litere pentru a căuta clienți';

  @override
  String get quoteFormCustomerHint =>
      'Căutați după nume, companie, e-mail sau cod fiscal.';

  @override
  String get quoteFormTypeMore => 'Tastați cel puțin 3 litere pentru a căuta.';

  @override
  String get quoteFormNoMatch =>
      'Nu s-a găsit niciun client potrivit. Adăugați unul nou din panou.';

  @override
  String get quoteFormAddNewCustomer => 'Adăugați un client nou';

  @override
  String get quoteFormChangeCustomer => 'Schimbați';

  @override
  String get quoteFormTerms => 'Termeni';

  @override
  String get quoteFormTermSameDay => 'Aceeași zi';

  @override
  String quoteFormTermDays(String days) {
    return 'Net $days';
  }

  @override
  String get quoteFormCurrency => 'Moneda';

  @override
  String get quoteFormChangeCurrency => 'Schimbați moneda';

  @override
  String quoteFormExchangeRate(String code) {
    return 'Rata de schimb (USD per 1 $code)';
  }

  @override
  String get quoteFormNeedRate =>
      'Introduceți un curs de schimb pentru această monedă.';

  @override
  String get quoteFormConditionsPlaceholder =>
      'Perioada de valabilitate, termene de plată și alte note pentru client.';

  @override
  String get quoteFormColAmount => 'Suma';

  @override
  String get quoteFormSubtotal => 'Subtotal';

  @override
  String get quoteFormTaxNote => 'Taxa pe vânzări (calculată la economisire)';

  @override
  String get quoteFormUsdEquivalent => 'USD echivalent';

  @override
  String get customerDrawerTitle => 'Adăugați informații despre client';

  @override
  String get customerDrawerType => 'Type';

  @override
  String get customerDrawerTypeBusiness => 'Business';

  @override
  String get customerDrawerTypeIndividual => 'Individ';

  @override
  String get customerDrawerTypeBusinessNote =>
      'Include SRL-uri, corporații, parteneriate și toate celelalte companii.';

  @override
  String get customerDrawerTypeIndividualNote =>
      'O persoană care acționează în nume propriu.';

  @override
  String get customerDrawerTaxIdEin => 'EIN';

  @override
  String get customerDrawerTaxIdSsn => 'SSN';

  @override
  String get customerDrawerTaxIdInvalid => 'Introduceți 9 cifre.';

  @override
  String get customerDrawerCompanyName => 'Numele companiei';

  @override
  String get customerDrawerShortName => 'Nume afișat';

  @override
  String get customerDrawerFullName => 'Nume complet';

  @override
  String get customerDrawerPhone => 'Telefon';

  @override
  String get customerDrawerEmail => 'E-mail';

  @override
  String get customerDrawerAddress => 'Address';

  @override
  String get customerDrawerForeignAddress =>
      'Adresa este în afara Statelor Unite';

  @override
  String get customerDrawerZip => 'Cod poștal';

  @override
  String get customerDrawerCity => 'City';

  @override
  String get customerDrawerStateCounty => 'Stat, județ';

  @override
  String get customerDrawerState => 'State';

  @override
  String get customerDrawerCounty => 'Județ';

  @override
  String get customerDrawerExemption =>
      'Certificat de scutire de taxa pe vânzări';

  @override
  String get customerDrawerCurrency => 'Moneda';

  @override
  String get customerDrawerRateType => 'Rata de schimb valutar';

  @override
  String get customerDrawerRateBuy => 'Cumpărați';

  @override
  String get customerDrawerRateSell => 'Vând';

  @override
  String get customerDrawerOk => 'OK';

  @override
  String get commonLoading => 'Se încarcă…';

  @override
  String get navTransferApprovals => 'Transfer aprobări';

  @override
  String get whTitle => 'Depozite';

  @override
  String get whAdd => 'Adăugați depozit';

  @override
  String get whSearch => 'Căutați după nume sau adresă';

  @override
  String get whColName => 'Depozit';

  @override
  String get whColAddress => 'Address';

  @override
  String get whColProducts => 'Produse';

  @override
  String get whColUnits => 'Unități în stoc';

  @override
  String get whColValue => 'Valoare de vânzare (fără taxe)';

  @override
  String get whEmpty => 'Fără depozite încă.';

  @override
  String get whNoMatch => 'Niciun depozit nu corespunde căutării dvs.';

  @override
  String get whDefaultBadge => 'Implicit';

  @override
  String get whInactiveBadge => 'Inactiv';

  @override
  String get whNewTitle => 'Depozit nou';

  @override
  String get whEditTitle => 'Editați depozitul';

  @override
  String get whEdit => 'Editați';

  @override
  String get whBack => 'Back';

  @override
  String get whCancel => 'Anulează';

  @override
  String get whSave => 'Salvați';

  @override
  String get whSectionInfo => 'Depozit';

  @override
  String get whFieldName => 'Nume oficial';

  @override
  String get whFieldDisplayName => 'Nume afișat';

  @override
  String get whFieldDisplayHint =>
      'Afișat în liste. Lăsați gol pentru a utiliza numele oficial.';

  @override
  String get whSectionAddress => 'Address';

  @override
  String get whSearchLabel => 'Căutați adresa (Google)';

  @override
  String get whSearchPlaceholder => 'Începe să tastați o adresă de stradă...';

  @override
  String get whSearchHint =>
      'Tastați cel puțin 3 caractere. Alegeți un rezultat pentru a completa câmpurile de adresă.';

  @override
  String get whFieldAddress1 => 'Linia de adresă 1';

  @override
  String get whFieldAddress2 => 'Rândul de adresă 2';

  @override
  String get whFieldAddress2Hint => 'Cameră, etaj, apartament etc.';

  @override
  String get whFieldCity => 'City';

  @override
  String get whFieldState => 'State';

  @override
  String get whFieldZip => 'Cod poștal';

  @override
  String get whSectionMore => 'Detalii depozit';

  @override
  String get whFieldDescription => 'Descriere';

  @override
  String get whFieldDefault =>
      'Depozit implicit (utilizat atunci când o tranzacție nu are depozit)';

  @override
  String get whFieldActive => 'Activ';

  @override
  String get whAddressHeading => 'Address';

  @override
  String get whNoAddress => 'Nici o adresă în dosar.';

  @override
  String get whTabProducts => 'Produse';

  @override
  String get whTabHistory => 'Istoricul stocurilor';

  @override
  String get whColProduct => 'Numele produsului';

  @override
  String get whColOnHand => 'Cantitate stoc';

  @override
  String get whColCost => 'Achiziție (fără taxe)';

  @override
  String get whColSale => 'Vânzare (fără taxe)';

  @override
  String get whProductsEmpty => 'Nu există produse în acest depozit.';

  @override
  String get whColDate => 'Date';

  @override
  String get whColMovement => 'Mișcare';

  @override
  String get whColQuantity => 'Cantitate';

  @override
  String get whColReference => 'Referință';

  @override
  String get whHistoryEmpty => 'Încă nu există mișcări de stoc.';

  @override
  String get trNew => 'Transfer nou';

  @override
  String get trNewTitle => 'Transfer depozit nou';

  @override
  String get trEditTitle => 'Editați transferul depozitului';

  @override
  String get trBack => 'Back';

  @override
  String get trEdit => 'Editați';

  @override
  String get trPrint => 'Tipărește';

  @override
  String get trSaveNew => 'Salvați transferul';

  @override
  String get trSaveEdit => 'Salvați modificările';

  @override
  String get trApprovalsTitle => 'Transfer aprobări';

  @override
  String get trFilterLabel => 'Filtrați transferurile după stare';

  @override
  String get trFilterAll => 'Toate';

  @override
  String get trEmpty => 'Niciun transfer nu se potrivește cu acest filtru.';

  @override
  String get trColTitle => 'Titlu';

  @override
  String get trColStatus => 'Stare';

  @override
  String get trFieldTitle => 'Numele transferului';

  @override
  String get trFieldIssueDate => 'Creat pe';

  @override
  String get trFieldShipAt => 'Livrat la';

  @override
  String get trStatusInProgress => 'În desfășurare';

  @override
  String get trStatusChangesRequested => 'Modificări solicitate';

  @override
  String get trStatusApproved => 'Aprobat';

  @override
  String get trStatusCompleted => 'Terminat';

  @override
  String get trStatusRejected => 'Respins';

  @override
  String get trApprove => 'Aprobați';

  @override
  String get trRequestChanges => 'Solicitați modificări';

  @override
  String get trReject => 'Respinge';

  @override
  String get trComplete => 'Marcați ca expediat (finalizat)';

  @override
  String get trCompleteHint =>
      'Aprobat. Când mărfurile au părăsit depozitul sursă, marcați transferul finalizat pentru a actualiza stocul.';

  @override
  String get trNoteLabel =>
      'Notă (obligatorie pentru modificări sau respingere)';

  @override
  String get trNoteRequiredChanges => 'Descrieți ceea ce trebuie corectat.';

  @override
  String get trNoteRequiredReject =>
      'Oferiți un motiv pentru respingerea transferului.';

  @override
  String get trLastNote => 'Ultima notă';

  @override
  String get trResubmitHint =>
      'Editați și salvați transferul pentru a-l trimite înapoi spre aprobare.';

  @override
  String get trEventsHeading => 'Istorie';

  @override
  String get trEventCreated => 'Creat';

  @override
  String get trEventUpdated => 'Editat';

  @override
  String get trEventResubmitted => 'Retrimis spre aprobare';

  @override
  String get trEventApproved => 'Aprobat';

  @override
  String get trEventChangesRequested => 'Modificări solicitate';

  @override
  String get trEventRejected => 'Respins';

  @override
  String get trEventCompleted => 'Finalizat (stocul mutat)';

  @override
  String get trSlipTitle => 'Bon de transfer depozit';

  @override
  String get trApprovedBy => 'Aprobat pe';

  @override
  String get navDeliveryApprovals => 'Aprobari de livrare';

  @override
  String get whFieldCode => 'Cod depozit';

  @override
  String get whFieldCodeHint =>
      'Cod unic scurt, de exemplu WH-001. Lăsați gol pentru a genera unul.';

  @override
  String get whFieldType => 'Tip depozit';

  @override
  String get whFieldContactName => 'Persoana de contact';

  @override
  String get whFieldContactPhone => 'Contactați telefonul';

  @override
  String get whFieldNegative =>
      'Permite stocului să devină negativ (transporturile nu sunt blocate)';

  @override
  String get whNegativeAllowed => 'Stoc negativ permis';

  @override
  String get whTypeOwn => 'Depozit propriu';

  @override
  String get whTypeWarehouseOnly => 'Numai depozit';

  @override
  String get whTypeThirdParty => 'Terț (3PL)';

  @override
  String get whTypeTransit => 'Tranzit / consignație';

  @override
  String get dlApprovalsTitle => 'Aprobarea bonului de livrare';

  @override
  String get dlNewOut => 'Noul bon de livrare de ieșire';

  @override
  String get dlNewIn => 'Noul bon de livrare primit';

  @override
  String get dlColDirection => 'Direcția';

  @override
  String get dlDirOut => 'Ieșire';

  @override
  String get dlDirIn => 'Sosire';

  @override
  String get dlFormOut => 'Bon de livrare de ieșire';

  @override
  String get dlFormIn => 'Notă de livrare primită';

  @override
  String get dlSaveNew => 'Salvați nota de livrare';

  @override
  String get dlSaveEdit => 'Salvați modificările';

  @override
  String get dlCompletedHint =>
      'Finalizat. Mișcările stocurilor au fost înregistrate.';

  @override
  String get dlCompleteHintOut =>
      'Aprobat. Când mărfurile au părăsit depozitul, marcați nota completată pentru a reduce stocul.';

  @override
  String get dlCompleteHintIn =>
      'Aprobat. Când mărfurile au sosit, marcați nota completată pentru a adăuga stoc.';

  @override
  String get dlCompleteOut => 'Marcați ca expediat (finalizat)';

  @override
  String get dlCompleteIn => 'Marcați ca primit (finalizat)';

  @override
  String get dlSlipTitle => 'Bon de livrare';

  @override
  String get dlSignSender => 'Trimis de';

  @override
  String get dlSignReceiver => 'Primit de';

  @override
  String get navGroupExpenses => 'Cheltuieli';

  @override
  String get navGroupCash => 'Numerar';

  @override
  String get navStockCount => 'Număr de stocuri';

  @override
  String get navExpenses => 'Cheltuieli';

  @override
  String get navSuppliers => 'Furnizori';

  @override
  String get navEmployees => 'Angajați';

  @override
  String get navExpenseReport => 'Raport de cheltuieli';

  @override
  String get navPaymentReport => 'Raport de plăți';

  @override
  String get navChecks => 'Verificări';

  @override
  String get navCashBankReport => 'Numerar și raport bancar';

  @override
  String get navCashFlow => 'Raportul fluxului de numerar';

  @override
  String get commonEdit => 'Editați';

  @override
  String get supTitle => 'Furnizori';

  @override
  String get supSearch => 'Căutați numele, compania sau EIN';

  @override
  String get supEdit => 'Editați furnizorul';

  @override
  String get supNew => 'Furnizor nou';

  @override
  String get supName => 'Nume';

  @override
  String get supCompanyName => 'Numele companiei';

  @override
  String get supType => 'Type';

  @override
  String get supTypeBusiness => 'Business';

  @override
  String get supTypeIndividual => 'Individ';

  @override
  String get supEin => 'EIN';

  @override
  String get supSsn => 'SSN';

  @override
  String get supEmail => 'E-mail';

  @override
  String get supPhone => 'Telefon';

  @override
  String get supFax => 'Fax';

  @override
  String get supAddress => 'Address';

  @override
  String get supCity => 'City';

  @override
  String get supState => 'State';

  @override
  String get supZip => 'ZIP';

  @override
  String get supRouting => 'Număr de rutare';

  @override
  String get supAccount => 'Număr de cont';

  @override
  String get supCurrency => 'Moneda';

  @override
  String get supPriceList => 'Lista de prețuri';

  @override
  String get supPriceListBuy => 'Cumpărați (CUMPĂRĂ)';

  @override
  String get supPriceListSell => 'Vânzare (Vânzare)';

  @override
  String get supOpeningBalance => 'Sold de deschidere';

  @override
  String get supContacts => 'Contacte';

  @override
  String get supContactName => 'Numele persoanei de contact';

  @override
  String get supAddContact => 'Adaugă contact';

  @override
  String get supEmpty => 'Fără furnizori încă.';

  @override
  String get empTitle => 'Angajați';

  @override
  String get empEdit => 'Editați angajat';

  @override
  String get empNew => 'Angajat nou';

  @override
  String get empFullName => 'Nume complet';

  @override
  String get empEmail => 'E-mail';

  @override
  String get empSsn => 'SSN';

  @override
  String get empSsnHint => 'Sunt stocate doar ultimele 4 cifre.';

  @override
  String get empRouting => 'Număr de rutare';

  @override
  String get empAccount => 'Număr de cont';

  @override
  String get empCategory => 'Categorie';

  @override
  String get empActive => 'Activ';

  @override
  String get empInactive => 'inactiv';

  @override
  String get empEmpty => 'Niciun angajat încă.';

  @override
  String get expTitle => 'Cheltuieli';

  @override
  String get expNew => 'Cheltuială nouă';

  @override
  String get expEdit => 'Editați cheltuiala';

  @override
  String get expFilter => 'Filtrați după starea plății';

  @override
  String get expFilterAll => 'Toate';

  @override
  String get expTitleField => 'Titlu';

  @override
  String get expSupplier => 'Furnizor';

  @override
  String get expEmployee => 'Angajat (plătit din buzunar)';

  @override
  String get expCategory => 'Categorie';

  @override
  String get expTags => 'Etichete';

  @override
  String get expDate => 'Data cheltuielii';

  @override
  String get expDueDate => 'Data scadentă';

  @override
  String get expTotalWithTax => 'Total (inclusiv taxe)';

  @override
  String get expTaxRate => 'Cota impozitului pe vânzări %';

  @override
  String expPreview(String subtotal, String tax) {
    return 'Subtotal $subtotal · Taxe $tax';
  }

  @override
  String get expPaymentStatus => 'Starea plății';

  @override
  String get expPayAccount => 'Plătit din cont';

  @override
  String get expPayMethod => 'Metoda';

  @override
  String get expPayDate => 'Data plății';

  @override
  String get expPayAmount => 'Suma';

  @override
  String get expRecordPayment => 'Înregistrează plata';

  @override
  String get expNumber => 'Nu.';

  @override
  String get expPayee => 'Furnizor/angajat';

  @override
  String get expStatus => 'Stare';

  @override
  String get expTotal => 'Total';

  @override
  String get expOpen => 'Suma deschisă';

  @override
  String get expSubtotal => 'Subtotal';

  @override
  String get expTax => 'Taxa pe vânzări';

  @override
  String get expPayments => 'Plăți';

  @override
  String get expNoPayments => 'Nici o plată încă.';

  @override
  String get expEmpty => 'Fără cheltuieli în această vedere.';

  @override
  String get expStatusUnpaid => 'Pentru a plăti';

  @override
  String get expStatusPaid => 'Plătit';

  @override
  String get expStatusEmployeePaid => 'Plătit de angajat';

  @override
  String get chkTitle => 'Verificări';

  @override
  String get chkDirection => 'Direcția';

  @override
  String get chkDirReceived => 'Primit';

  @override
  String get chkDirIssued => 'Emis';

  @override
  String get chkNumber => 'Verifica nr.';

  @override
  String get chkBank => 'Banca';

  @override
  String get chkFrom => 'Primit de la';

  @override
  String get chkTo => 'Emis către';

  @override
  String get chkAmount => 'Suma';

  @override
  String get chkDueDate => 'Data scadentă';

  @override
  String get chkAccount => 'Cont';

  @override
  String get chkAdd => 'Adăugați cecul';

  @override
  String get chkStatus => 'Stare';

  @override
  String get chkActions => 'Acțiuni';

  @override
  String get chkClear => 'Clear';

  @override
  String get chkBounce => 'Sărit';

  @override
  String get chkChooseAccount =>
      'Alegeți contul de numerar în care intră cecul.';

  @override
  String get chkEmpty => 'Nu există verificări în această vizualizare.';

  @override
  String get chkStatusPending => 'În așteptare';

  @override
  String get chkStatusCleared => 'Solicit';

  @override
  String get chkStatusBounced => 'Sărit';

  @override
  String get cashMovementsTitle => 'Mișcări manuale de numerar';

  @override
  String get cashAccount => 'Cont';

  @override
  String get cashDirection => 'Direcția';

  @override
  String get cashDirIn => 'În';

  @override
  String get cashDirOut => 'Afara';

  @override
  String get cashAmount => 'Suma';

  @override
  String get cashDate => 'Date';

  @override
  String get cashDescription => 'Descriere';

  @override
  String get cashAddMovement => 'Adăugați mișcare';

  @override
  String get cashNoMovements => 'Fără mișcări pentru acest cont.';

  @override
  String get rptExpenseTitle => 'Raport de cheltuieli';

  @override
  String get rptPaymentTitle => 'Raport de plăți';

  @override
  String get rptCashBankTitle => 'Numerar și raport bancar';

  @override
  String get rptCashFlowTitle => 'Prognoza fluxului de numerar';

  @override
  String get rptCashFlowMode => 'Perioada de prognoză';

  @override
  String get rptCategory => 'Categorie';

  @override
  String get rptCount => 'Număr';

  @override
  String get rptPaid => 'Plătit';

  @override
  String get rptOpen => 'Open';

  @override
  String get rptTotal => 'Total';

  @override
  String get rptTotalPaid => 'Total plătit';

  @override
  String get rptMethod => 'Metoda';

  @override
  String get rptInflow => 'Aflux';

  @override
  String get rptOutflow => 'Ieșire';

  @override
  String get rptNet => 'Net';

  @override
  String get rptEmpty => 'Nu există date pentru această perioadă.';

  @override
  String get rptTodayBalance => 'Echilibru azi';

  @override
  String get rptOverdueReceipts => 'Chitanțe restante';

  @override
  String get rptOverduePayments => 'Plăți restante';

  @override
  String get rptTwelveWeeks => '12 săptămâni';

  @override
  String get rptTwelveMonths => '12 luni';

  @override
  String get rptPeriod => 'Perioada';

  @override
  String get rptReceipts => 'Chitanțe';

  @override
  String get rptPayments => 'Plăți';

  @override
  String get rptClosing => 'Sold de închidere';

  @override
  String get scTitle => 'Număr de stocuri';

  @override
  String get scWarehouse => 'Depozit';

  @override
  String get scNote => 'Notă de numărare (opțional)';

  @override
  String get scSave => 'Salvează numărul';

  @override
  String get scSystem => 'Cantitate sistem';

  @override
  String get scCounted => 'Cantitate numărată';

  @override
  String get scDifference => 'Diferență';

  @override
  String get scEmpty => 'Fără produse urmărite.';

  @override
  String scSaved(String lines, String net) {
    return 'Număr salvat: $lines linii ajustate, modificare netă $net.';
  }

  @override
  String get pdOpen => 'Detalii';

  @override
  String get pdTabStock => 'Istoricul stocurilor';

  @override
  String get pdTabPrices => 'Istoricul prețurilor';

  @override
  String get pdTabSales => 'Vânzări';

  @override
  String get pdTabPurchases => 'Achiziții';

  @override
  String get pdWhen => 'Date';

  @override
  String get pdWarehouse => 'Depozit';

  @override
  String get pdType => 'Type';

  @override
  String get pdQuantity => 'Cantitate';

  @override
  String get pdReference => 'Referință';

  @override
  String get pdBy => 'De';

  @override
  String get pdInvoice => 'Factură';

  @override
  String get pdUnitPrice => 'Preț unitar';

  @override
  String get pdAmount => 'Suma';

  @override
  String get pdDeliveryNote => 'Bon de livrare';

  @override
  String get pdCounterparty => 'Contraparte';

  @override
  String get pdEmpty => 'Încă nu există istoric.';

  @override
  String get quoteFormUsdPerUnit => 'USD per 1 unitate';

  @override
  String get authEmailInvalid =>
      'Introdu o adresă de e-mail validă, de exemplu nume@exemplu.com.';

  @override
  String get authNameShort => 'Folosește cel puțin 2 caractere.';

  @override
  String get authPhoneInvalid =>
      'Introdu un număr de mobil american valid, cu 10 cifre.';

  @override
  String get authPasswordRules =>
      'Parola trebuie să aibă cel puțin 8 caractere, cu o literă mare, o literă mică și o cifră.';

  @override
  String get authRuleLength => 'Cel puțin 8 caractere';

  @override
  String get authRuleUpper => 'O literă mare';

  @override
  String get authRuleLower => 'O literă mică';

  @override
  String get authRuleDigit => 'O cifră';

  @override
  String get authVerifyTitle => 'Verifică datele de contact';

  @override
  String get authVerifySub =>
      'Trimitem un cod de 6 cifre la e-mail și la mobil. Introdu fiecare cod pentru a continua.';

  @override
  String get authVerifyEmailLabel => 'E-mail';

  @override
  String get authVerifySmsLabel => 'Mobil';

  @override
  String get authVerifySendEmail => 'Trimite codul pe e-mail';

  @override
  String get authVerifySendSms => 'Trimite codul prin SMS';

  @override
  String get authVerifyResend => 'Trimite un cod nou';

  @override
  String get authVerifyCode => 'Cod de 6 cifre';

  @override
  String get authVerifyConfirm => 'Verifică';

  @override
  String get authVerifySent => 'Cod trimis. Expiră în 10 minute.';

  @override
  String get authVerifyNotDelivered =>
      'Nu am putut trimite codul acum. Încearcă din nou peste câteva minute.';

  @override
  String get authVerifyWrongCode =>
      'Codul este greșit sau a expirat. Cere unul nou.';

  @override
  String get authVerifyDone => 'Verificat';

  @override
  String get authVerifyContinue => 'Continuă';

  @override
  String get authVerifyNeedBoth =>
      'Verifică e-mailul și mobilul pentru a continua.';

  @override
  String get authEmailTaken =>
      'Există deja un cont cu acest e-mail. Autentifică-te în schimb.';

  @override
  String get authMobileTaken =>
      'Există deja un cont cu acest număr. Autentifică-te în schimb.';

  @override
  String get authCheckFailed =>
      'Nu putem verifica acum. Părăsește câmpul și încearcă din nou.';

  @override
  String get authRuleMatch => 'Parolele se potrivesc';

  @override
  String get gsAgreeAccuracyText =>
      'Certific că informațiile despre companie pe care le-am introdus sunt corecte și că sunt autorizat să acționez în numele acestei organizații.';

  @override
  String get gsAgreeCommLink => 'Consimțământ pentru comunicări electronice';

  @override
  String get gsAgreeCommText =>
      'Sunt de acord să primesc e-mailuri, mesaje text și notificări din aplicație de la Ayanlab despre contul meu și declarațiile fiscale.';

  @override
  String get gsAgreeEsignLink => 'Consimțământ pentru semnătura electronică';

  @override
  String get gsAgreeEsignText =>
      'Sunt de acord să primesc și să semnez documente în format electronic, așa cum este descris în Consimțământul E-Sign.';

  @override
  String get gsAgreementsSub =>
      'Citește fiecare document și bifează-l pentru a continua. Butonul se activează când toate cele cinci sunt bifate.';

  @override
  String get gsAgreementsTitle => 'Un ultim pas';

  @override
  String get gsAgreePrivacyLink => 'Notificare de confidențialitate';

  @override
  String get gsAgreePrivacyText =>
      'Am citit Notificarea de confidențialitate și sunt de acord cu prelucrarea și partajarea datelor mele personale, așa cum este descris în ea.';

  @override
  String get gsAgreeTermsLink => 'Termeni și condiții';

  @override
  String get gsAgreeTermsText => 'Am citit și accept Termenii și condițiile.';

  @override
  String get gsBack => 'Înapoi';

  @override
  String get gsCheckApproval => 'Organizație aprobată';

  @override
  String get gsCheckCompany => 'Profilul companiei a fost salvat';

  @override
  String get gsCheckDocuments => 'Documentele obligatorii au fost încărcate';

  @override
  String get gsCheckEmail => 'E-mail verificat';

  @override
  String get gsCheckMobile => 'Telefon verificat';

  @override
  String get gsCompanySub =>
      'Introdu datele legale ale afacerii așa cum apar în documentele IRS și ale statului.';

  @override
  String get gsCompanyTitle => 'Informații despre companie';

  @override
  String get gsContinue => 'Continuă';

  @override
  String get gsDocOptional => 'Opțional';

  @override
  String get gsDocRequired => 'Obligatoriu';

  @override
  String get gsDocsWebOnly =>
      'Deocamdată, documentele se încarcă doar în aplicația web.';

  @override
  String get gsDocumentsNeedCompany =>
      'Salvează mai întâi informațiile companiei.';

  @override
  String get gsDocumentsSub =>
      'Încarcă documentele obligatorii în aplicația web, apoi trimite organizația spre analiză.';

  @override
  String get gsDocumentsTitle => 'Documente și aprobare';

  @override
  String get gsEinLocked => 'EIN nu poate fi modificat după aprobare.';

  @override
  String get gsEntityCCorporation => 'Corporație C';

  @override
  String get gsEntityLLC => 'Companie cu răspundere limitată (LLC)';

  @override
  String get gsEntityNonprofit => 'Organizație nonprofit';

  @override
  String get gsEntityPartnership => 'Parteneriat';

  @override
  String get gsEntitySCorporation => 'Corporație S';

  @override
  String get gsEntitySoleProprietorship => 'Întreprindere individuală';

  @override
  String get gsErrEin => 'Introdu un EIN de 9 cifre, de exemplu 12-3456789.';

  @override
  String get gsErrEmail => 'Introdu o adresă de e-mail validă.';

  @override
  String gsErrLength(int min, int max) {
    return 'Introdu între $min și $max caractere.';
  }

  @override
  String get gsErrPercent => 'Introdu un număr întreg între 1 și 100.';

  @override
  String get gsErrPhone =>
      'Introdu un număr de telefon american valid, cu 10 cifre.';

  @override
  String get gsErrRequired => 'Acest câmp este obligatoriu.';

  @override
  String get gsErrUrl => 'Începe cu http:// sau https://';

  @override
  String get gsErrZip => 'Introdu un cod poștal de 5 cifre sau ZIP+4.';

  @override
  String get gsFAddress1 => 'Adresa';

  @override
  String get gsFAddress2 => 'Apartament / unitate (opțional)';

  @override
  String get gsFBusinessEmail => 'E-mail de business (opțional)';

  @override
  String get gsFCity => 'Oraș';

  @override
  String get gsFDba => 'DBA / nume comercial (opțional)';

  @override
  String get gsFEin => 'EIN (număr de identificare a angajatorului)';

  @override
  String get gsFEntityType => 'Tip de entitate';

  @override
  String get gsFIndustry => 'Industrie (opțional)';

  @override
  String get gsFLegalName => 'Denumire legală';

  @override
  String get gsFOwnerName => 'Nume complet';

  @override
  String get gsFOwnerPercent => 'Procent de proprietate';

  @override
  String get gsFOwnerTitle =>
      'Funcție (de exemplu Owner, CEO sau Managing Member)';

  @override
  String get gsFPhone => 'Telefon de business (SUA)';

  @override
  String get gsFState => 'Stat';

  @override
  String get gsFStateFormed => 'Statul de înregistrare';

  @override
  String get gsFWebsite => 'Site web (opțional)';

  @override
  String get gsFZip => 'Cod poștal';

  @override
  String get gsHomeOpening =>
      'Totul este aprobat. Spațiul de lucru se deschide la următoarea pornire a aplicației.';

  @override
  String get gsHomeSub =>
      'Finalizează acești pași. Celelalte pagini se deschid când sunt gata toate.';

  @override
  String gsHomeTitle(String name) {
    return 'Bun venit, $name';
  }

  @override
  String get gsHomeWaiting =>
      'Organizația ta așteaptă aprobarea. Vei avea acces imediat ce este aprobată.';

  @override
  String get gsLockedHint =>
      'Se deschide când e-mailul, telefonul și compania sunt verificate și aprobate';

  @override
  String get gsNavCompany => 'Companie';

  @override
  String get gsNavDocuments => 'Documente și aprobare';

  @override
  String get gsNavHome => 'Primii pași';

  @override
  String get gsNavProfile => 'Profil';

  @override
  String get gsNavVerifyEmail => 'Verifică e-mailul';

  @override
  String get gsNavVerifyMobile => 'Verifică telefonul';

  @override
  String get gsNo => 'Nu';

  @override
  String get gsOpen => 'Deschide';

  @override
  String get gsProfileName => 'Nume';

  @override
  String get gsProfileOrg => 'Organizație';

  @override
  String get gsProfileSub => 'Detaliile contului și starea verificării.';

  @override
  String get gsProfileTitle => 'Profil';

  @override
  String gsReviewStatus(String status) {
    return 'Starea analizei: $status';
  }

  @override
  String get gsSaveContinue => 'Salvează și continuă';

  @override
  String get gsSectionAddress => 'Adresa afacerii';

  @override
  String get gsSectionContact => 'Contact';

  @override
  String get gsSectionOwner => 'Proprietar sau semnatar';

  @override
  String get gsStepAgreements => '3. Acorduri';

  @override
  String get gsStepCompany => '2. Companie';

  @override
  String get gsSubmitReview => 'Trimite spre analiză';

  @override
  String get gsVerifyEmailLabel => 'E-mail';

  @override
  String get gsVerifyEmailSub => 'Introdu codul de 6 cifre trimis pe e-mail.';

  @override
  String get gsVerifyMobileLabel => 'Telefon';

  @override
  String get gsVerifyMobileSub => 'Introdu codul de 6 cifre trimis pe telefon.';

  @override
  String get gsYes => 'Da';

  @override
  String get authEmailLabel => 'E-mail';

  @override
  String get gsStepOrg => '1. Organizație';

  @override
  String get gsOrgTitle => 'Alege organizația';

  @override
  String get gsOrgSub =>
      'Alătură-te unei companii care folosește deja Ayanlab sau creează o organizație nouă. Alăturarea necesită aprobarea administratorului.';

  @override
  String get gsOrgJoinTitle => 'Alătură-te unei organizații existente';

  @override
  String get gsOrgSearchHint => 'Numele sau codul organizației';

  @override
  String get gsOrgSearch => 'Caută';

  @override
  String get gsOrgNone => 'Nicio organizație aprobată nu corespunde căutării.';

  @override
  String get gsOrgRequest => 'Cere să te alături';

  @override
  String get gsOrgCreateTitle => 'Creează o organizație nouă';

  @override
  String get gsOrgCreateSub =>
      'Vei deveni administratorul organizației. Apoi vei introduce datele companiei.';

  @override
  String get gsOrgCreateButton => 'Creează organizația';

  @override
  String gsJoinedPending(String name) {
    return 'Cererea ta de a te alătura $name a fost trimisă. Accesul se deschide când un administrator o aprobă.';
  }

  @override
  String get gsCompanyJoinedNote =>
      'Doar administratorul organizației tale poate modifica datele companiei.';

  @override
  String get gsCompanyEditSub =>
      'Actualizează datele legale ale afacerii. Modificările sunt verificate conform regulilor platformei.';

  @override
  String get gsSaveChanges => 'Salvează modificările';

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
