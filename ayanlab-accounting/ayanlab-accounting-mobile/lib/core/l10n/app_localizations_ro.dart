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
}
