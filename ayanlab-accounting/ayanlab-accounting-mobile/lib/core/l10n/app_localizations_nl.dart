// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appName => 'Ayanlab Boekhouding';

  @override
  String get appTagline => 'Omzetbelasting voor kleine Amerikaanse bedrijven';

  @override
  String get commonLanguage => 'Taal';

  @override
  String get commonUnexpectedError =>
      'Er is iets misgegaan. Probeer het opnieuw.';

  @override
  String get commonSave => 'Opslaan';

  @override
  String get commonCancel => 'Annuleer';

  @override
  String get commonRemove => 'Verwijderen';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonSelect => 'Selecteer';

  @override
  String get commonYes => 'Ja';

  @override
  String get commonNo => 'Nee';

  @override
  String get commonNone => '—';

  @override
  String get commonOnFile => 'Geregistreerd';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navInvoices => 'Facturen';

  @override
  String get navCustomers => 'Klanten';

  @override
  String get navProducts => 'Producten';

  @override
  String get navReports => 'Omzetbelasting';

  @override
  String get navSettings => 'Instellingen';

  @override
  String get dashboardTitle => 'Dashboard';

  @override
  String get dashboardOpenReceivable => 'Openstaande vorderingen';

  @override
  String get dashboardOpenInvoices => 'Onbetaalde facturen';

  @override
  String get dashboardTaxCollected => 'Geïnde belasting (alle facturen)';

  @override
  String get statusDraft => 'Concept';

  @override
  String get statusSent => 'Verzonden';

  @override
  String get statusPartiallyPaid => 'Gedeeltelijk betaald';

  @override
  String get statusPaid => 'Betaald';

  @override
  String get statusVoid => 'Ongeldig';

  @override
  String get invoicesTitle => 'Facturen';

  @override
  String get invoicesNew => 'Nieuwe factuur';

  @override
  String get invoicesColNumber => 'Nee.';

  @override
  String get invoicesColDate => 'Date';

  @override
  String get invoicesColState => 'Staat';

  @override
  String get invoicesColStatus => 'Status';

  @override
  String get invoicesColTax => 'Belasting';

  @override
  String get invoicesColTotal => 'Totaal';

  @override
  String get invoicesColBalance => 'Balans';

  @override
  String get invoicesEmpty => 'Nog geen facturen.';

  @override
  String get invoicesSend => 'Verzenden';

  @override
  String get invoicesRecordPayment => 'Registreer de betaling';

  @override
  String get invoicesPaymentAmountPrompt => 'Betalingsbedrag';

  @override
  String get invoiceFormTitle => 'Nieuwe factuur';

  @override
  String get invoiceFormCustomer => 'Klant';

  @override
  String get invoiceFormIssueDate => 'Factuurdatum';

  @override
  String get invoiceFormColProduct => 'Product';

  @override
  String get invoiceFormColDescription => 'Beschrijving';

  @override
  String get invoiceFormColQty => 'Aantal';

  @override
  String get invoiceFormColUnitPrice => 'Eenheidsprijs';

  @override
  String get invoiceFormColTaxable => 'Belastbaar';

  @override
  String get invoiceFormAddLine => 'Lijn toevoegen';

  @override
  String get invoiceFormRemoveLine => 'Verwijderen';

  @override
  String get invoiceFormSubtotal => 'Subtotaal';

  @override
  String get invoiceFormStateTax => 'Staatsbelasting';

  @override
  String get invoiceFormLocalTax => 'Lokale belasting';

  @override
  String get invoiceFormTotal => 'Totaal';

  @override
  String get invoiceFormTaxHint =>
      'Selecteer een klant om de belasting te berekenen.';

  @override
  String get invoiceFormSaveDraft => 'Opslaan als concept';

  @override
  String get invoiceFormDiscard => 'Weggooien';

  @override
  String get customersTitle => 'Klanten';

  @override
  String get customersAdd => 'Klant toevoegen';

  @override
  String get customersFieldName => 'Naam';

  @override
  String get customersFieldEmail => 'E-mail';

  @override
  String get customersFieldShipState => 'Verzendstatus';

  @override
  String get customersFieldShipCity => 'Verzendingsstad';

  @override
  String get customersFieldShipZip => 'Postcode';

  @override
  String get customersFieldExemption => 'Vrijstellingscertificaat';

  @override
  String get customersColName => 'Naam';

  @override
  String get customersColEmail => 'E-mail';

  @override
  String get customersColShipState => 'Verzendstatus';

  @override
  String get customersColExempt => 'Vrijgesteld';

  @override
  String get productsTitle => 'Producten';

  @override
  String get productsAdd => 'Product toevoegen';

  @override
  String get productsFieldName => 'Naam';

  @override
  String get productsFieldUnitPrice => 'Eenheidsprijs';

  @override
  String get productsFieldTaxable => 'Belastbaar';

  @override
  String get productsColName => 'Naam';

  @override
  String get productsColUnitPrice => 'Eenheidsprijs';

  @override
  String get productsColTaxable => 'Belastbaar';

  @override
  String get reportsTitle => 'Belastingrapport';

  @override
  String get reportsFrom => 'Van';

  @override
  String get reportsTo => 'Aan';

  @override
  String get reportsRun => 'Rapport ophalen';

  @override
  String get reportsColState => 'Staat';

  @override
  String get reportsColInvoices => 'Facturen';

  @override
  String get reportsColSales => 'Verkoop';

  @override
  String get reportsColStateTax => 'Staatsbelasting';

  @override
  String get reportsColLocalTax => 'Lokale belasting';

  @override
  String get reportsColTotalTax => 'Totale belasting';

  @override
  String get reportsEmpty => 'Geen gegevens voor deze periode.';

  @override
  String get settingsTitle => 'Bedrijfsinstellingen';

  @override
  String get settingsNote => 'Kies de staten waar u omzetbelasting moet innen.';

  @override
  String get settingsFieldName => 'Bedrijfsnaam';

  @override
  String get settingsFieldState => 'Thuisstaat (2 letters)';

  @override
  String get settingsFieldNexus =>
      'Belastingstaten (door komma\'\'s gescheiden)';

  @override
  String settingsSaved(String name, String nexus, String state) {
    return 'Opgeslagen: $name · $state · BTW-staten: $nexus';
  }

  @override
  String get invoiceFormProductOptional => 'Product (optioneel)';

  @override
  String get invoiceFormSaving => 'Opslaan…';

  @override
  String mobilePaymentRecorded(String amount, String number) {
    return '$number: $amount verzameld';
  }

  @override
  String mobileLoadFailed(String error) {
    return 'Kon niet laden: $error';
  }

  @override
  String mobileInvoiceSubtitle(String date, String state, String tax) {
    return '$date · $state · belasting $tax';
  }

  @override
  String get dashboardPanelReceivables => 'Vorderingen';

  @override
  String get dashboardPanelTax => 'Omzetbelasting';

  @override
  String get dashboardGaugeCollected => 'Verzameld';

  @override
  String get dashboardGaugeOverdue => 'Overdue';

  @override
  String get dashboardStatUnpaid => 'Onbetaald saldo';

  @override
  String get dashboardStatOverdue => 'Achterstallig saldo';

  @override
  String get dashboardStatInvoices => 'Uitgegeven facturen';

  @override
  String get dashboardStatTax => 'Belasting op uitgegeven facturen';

  @override
  String get dashboardPanelCollections => 'Verwachte collecties';

  @override
  String get dashboardPanelMonthly => 'Gefactureerd versus geïnd';

  @override
  String get dashboardPanelTaxStates => 'Omzetbelasting per staat';

  @override
  String get dashboardKpiOverdue => 'Overdue';

  @override
  String get dashboardKpiCollected => 'Verzameld';

  @override
  String get dashboardKpiUnpaid => 'Onbetaald';

  @override
  String get dashboardChartWeekTitle =>
      'Volgende 12 weken, op uitgerekende datum';

  @override
  String get dashboardChartOverdueBucket => 'Overdue';

  @override
  String get dashboardLegendInvoiced => 'Gefactureerd';

  @override
  String get dashboardLegendCollected => 'Verzameld';

  @override
  String get dashboardLegendExpected => 'Verwacht';

  @override
  String get dashboardNoData => 'Nog geen gegevens.';

  @override
  String get dashboardStateUnknown => 'Geen status';

  @override
  String get settingsAccountTitle => 'Rekening';

  @override
  String get settingsAccountNote =>
      'Werkruimteprofiel voor dit account. Inloggen is nog niet verbonden.';

  @override
  String get settingsBusinessTitle => 'Bedrijfsgegevens';

  @override
  String get notificationsTitle => 'Meldingen';

  @override
  String get notificationsOpen => 'Open meldingen';

  @override
  String get notificationsEmpty => 'Geen achterstallige facturen.';

  @override
  String notificationsOverdue(String amount, String number) {
    return '$number is te laat: $amount verschuldigd';
  }

  @override
  String get navStockGroup => 'Voorraad';

  @override
  String get navWarehouses => 'Magazijnen';

  @override
  String get navTransfers => 'Overboekingen';

  @override
  String get navDeliveriesOut => 'Uitgaande leveringen';

  @override
  String get navDeliveriesIn => 'Inkomende leveringen';

  @override
  String get navPriceLists => 'Prijslijsten';

  @override
  String get navMovements => 'Voorraadgeschiedenis';

  @override
  String get navStockReport => 'Voorraadrapport';

  @override
  String get stockProductsTitle => 'Producten & diensten';

  @override
  String get stockWarehousesTitle => 'Magazijnen';

  @override
  String get stockTransfersTitle => 'Magazijnoverdrachten';

  @override
  String get stockDeliveriesOutTitle => 'Uitgaande leveringsbonnen';

  @override
  String get stockDeliveriesInTitle => 'Inkomende leveringsbonnen';

  @override
  String get stockPriceListsTitle => 'Prijslijsten';

  @override
  String get stockHistoryTitle => 'Voorraadgeschiedenis';

  @override
  String get stockReportTitle => 'Voorraad bij de hand';

  @override
  String get stockHistoryEmpty => 'Nog geen voorraadbewegingen.';

  @override
  String get stockFieldSku => 'SKU';

  @override
  String get stockFieldBarcode => 'Streepjescode';

  @override
  String get stockFieldCategory => 'Categorie';

  @override
  String get stockFieldUnit => 'Meeteenheid';

  @override
  String get stockFieldPurchasePrice => 'Aankoopprijs';

  @override
  String get stockFieldTrack => 'Voorraad bijhouden';

  @override
  String get stockFieldOpeningStock => 'Openingsvoorraad';

  @override
  String get stockFieldOpeningWarehouse => 'Opening voorraadmagazijn';

  @override
  String get stockFieldCritical => 'Kritiek voorraadniveau';

  @override
  String get stockFieldCriticalAlert =>
      'Waarschuwing wanneer de voorraad laag is';

  @override
  String get stockChooseWarehouse => 'Kies magazijn';

  @override
  String get stockChooseCustomer => 'Kies klant';

  @override
  String get stockChooseProduct => 'Kies product';

  @override
  String get stockAddWarehouse => 'Magazijn toevoegen';

  @override
  String get stockFieldWarehouseName => 'Magazijnnaam';

  @override
  String get stockFieldAddress => 'Address';

  @override
  String get stockFieldState => 'Staat';

  @override
  String get stockFieldFromWarehouse => 'Van magazijn';

  @override
  String get stockFieldToWarehouse => 'Naar magazijn';

  @override
  String get stockFieldDeliveredBy => 'Bezorgd door';

  @override
  String get stockFieldReceivedBy => 'Ontvangen door';

  @override
  String get stockFieldIssueDate => 'Date';

  @override
  String get stockCreateTransfer => 'Overdracht maken';

  @override
  String get stockFieldShipFrom => 'Verzenden vanuit magazijn';

  @override
  String get stockFieldReceiveInto => 'Ontvangen in magazijn';

  @override
  String get stockFieldCustomer => 'Klant';

  @override
  String get stockFieldCounterpartyOut => 'Naam van klant';

  @override
  String get stockFieldCounterpartyIn => 'Naam leverancier';

  @override
  String get stockFieldTitle => 'Titel';

  @override
  String get stockFieldShipAddress => 'Verzendadres';

  @override
  String get stockFieldCity => 'City';

  @override
  String get stockFieldZip => 'Postcode';

  @override
  String get stockFieldDeliveryMethod => 'Verzendmethode';

  @override
  String get stockMethodCarrier => 'Vervoerder';

  @override
  String get stockMethodCourier => 'Koerier';

  @override
  String get stockFieldDriver => 'Naam stuurprogramma';

  @override
  String get stockFieldVehiclePlate => 'Voertuigkenteken';

  @override
  String get stockCreateDeliveryOut => 'Uitgaande pakbon maken';

  @override
  String get stockCreateDeliveryIn => 'Inkomende pakbon maken';

  @override
  String get stockFieldListName => 'Naam prijslijst';

  @override
  String get stockFieldScope => 'Korting is van toepassing op';

  @override
  String get stockScopeAll => 'Alle producten';

  @override
  String get stockScopeCategory => 'Een categorie';

  @override
  String get stockScopeSelected => 'Geselecteerde producten';

  @override
  String get stockFieldBulkDiscount => 'Korting %';

  @override
  String get stockColSelect => 'Selecteer';

  @override
  String get stockColDiscount => 'Korting %';

  @override
  String get stockColNewPrice => 'Nieuwe prijs';

  @override
  String get stockCreatePriceList => 'Prijslijst maken';

  @override
  String get stockColProduct => 'Product';

  @override
  String get stockColQuantity => 'Aantal';

  @override
  String get stockAddLine => 'Lijn toevoegen';

  @override
  String get stockColNumber => 'Nummer';

  @override
  String get stockColDate => 'Date';

  @override
  String get stockColFrom => 'Van';

  @override
  String get stockColTo => 'Aan';

  @override
  String get stockColMovement => 'Beweging';

  @override
  String get stockColWarehouse => 'Magazijn';

  @override
  String get stockColCounterparty => 'Klant / leverancier';

  @override
  String get stockColSku => 'SKU';

  @override
  String get stockColProductCode => 'Product';

  @override
  String get stockColOnHand => 'Bij de hand';

  @override
  String get stockColCostValue => 'Kostenwaarde';

  @override
  String get stockColSaleValue => 'Verkoopwaarde';

  @override
  String get stockColProfit => 'Potentiële winst';

  @override
  String get stockTotalSaleValue => 'Geschatte verkoopwaarde';

  @override
  String get stockTotalCostValue => 'Geschatte kostenwaarde';

  @override
  String get stockTotalProfit => 'Potentiële winst';

  @override
  String get stockUnitEach => 'Elk';

  @override
  String get stockUnitBox => 'Doos';

  @override
  String get stockUnitPair => 'Paar';

  @override
  String get stockUnitPound => 'Pond';

  @override
  String get stockUnitKilogram => 'Kilogram';

  @override
  String get stockUnitLiter => 'Liter';

  @override
  String get stockUnitHour => 'Uur';

  @override
  String get stockTypeOpening => 'Openingsvoorraad';

  @override
  String get stockTypeDeliveryOut => 'Uitgaande levering';

  @override
  String get stockTypeDeliveryIn => 'Inkomende levering';

  @override
  String get stockTypeTransferOut => 'Overdracht';

  @override
  String get stockTypeTransferIn => 'Overbrengen';

  @override
  String get navCash => 'Cash en banken';

  @override
  String get navTemplates => 'Sjablonen';

  @override
  String get cashTitle => 'Cash en banken';

  @override
  String get cashReportTitle => 'Cash/bankrapport';

  @override
  String get cashAccountsTitle => 'Rekeningen';

  @override
  String get cashPeriodDay => 'Dag';

  @override
  String get cashPeriodWeek => 'Week';

  @override
  String get cashPeriodMonth => 'Maand';

  @override
  String get cashPeriodYear => 'Jaar';

  @override
  String get cashTotalInflow => 'Totaal binnengekomen contant geld';

  @override
  String get cashTotalBalance => 'Totaal saldo';

  @override
  String get cashColName => 'Rekening';

  @override
  String get cashColType => 'Typ';

  @override
  String get cashColInflow => 'Verzilveren';

  @override
  String get cashColBalance => 'Balans';

  @override
  String get cashReportEmpty => 'Nog geen accounts.';

  @override
  String get cashTypeCash => 'Contant';

  @override
  String get cashTypeBank => 'Bank';

  @override
  String get cashFieldName => 'Accountnaam';

  @override
  String get cashFieldType => 'Typ';

  @override
  String get cashFieldCurrency => 'Valuta';

  @override
  String get cashFieldOpeningBalance => 'Beginsaldo';

  @override
  String get cashFieldOpeningDate => 'Openingsdatum';

  @override
  String get cashAdd => 'Account opslaan';

  @override
  String get cashColCurrency => 'Valuta';

  @override
  String get cashColOpening => 'Beginsaldo';

  @override
  String get cashColOpeningDate => 'Openingsdatum';

  @override
  String get cashColActive => 'Actief';

  @override
  String get cashDeactivate => 'Deactiveren';

  @override
  String get cashActivate => 'Activeren';

  @override
  String get cashEmpty => 'Nog geen accounts.';

  @override
  String get templatesTitle => 'Documentsjablonen';

  @override
  String get templatesTypeInvoice => 'Factuursjablonen';

  @override
  String get templatesTypeQuote => 'Offertesjablonen';

  @override
  String get templatesFieldName => 'Sjabloonnaam';

  @override
  String get templatesFieldTitle => 'Documenttitel';

  @override
  String get templatesFieldHeader => 'Koptekstnotitie';

  @override
  String get templatesFieldFooter => 'Voettekst';

  @override
  String get templatesFieldTaxBreakdown => 'Belastinguitsplitsing weergeven';

  @override
  String get templatesFieldDefault => 'Als standaard instellen';

  @override
  String get templatesAdd => 'Sjabloon opslaan';

  @override
  String get templatesColName => 'Sjabloon';

  @override
  String get templatesColTitle => 'Titel';

  @override
  String get templatesColFooter => 'Voettekst';

  @override
  String get templatesColTaxBreakdown => 'Belastingverdeling';

  @override
  String get templatesColDefault => 'Standaard';

  @override
  String get templatesDefaultBadge => 'Standaard';

  @override
  String get templatesMakeDefault => 'Standaard instellen';

  @override
  String get templatesEmpty => 'Nog geen sjablonen.';

  @override
  String get navQuotes => 'Citaten';

  @override
  String get quotesTitle => 'Citaten';

  @override
  String get quotesNew => 'Nieuwe offerte';

  @override
  String get quotesFormTitle => 'Nieuwe offerte';

  @override
  String get quotesEmpty => 'Nog geen offertes.';

  @override
  String get quotesColNumber => 'Citaat';

  @override
  String get quotesColCustomer => 'Klant';

  @override
  String get quotesColDate => 'Date';

  @override
  String get quotesColStatus => 'Status';

  @override
  String get quotesColTotal => 'Totaal';

  @override
  String get quotesColProduct => 'Product';

  @override
  String get quotesColDescription => 'Beschrijving';

  @override
  String get quotesColQty => 'Aantal';

  @override
  String get quotesColUnitPrice => 'Eenheidsprijs';

  @override
  String get quotesColTaxable => 'Belastbaar';

  @override
  String get quotesStatusDraft => 'Concept';

  @override
  String get quotesStatusSent => 'Verzonden';

  @override
  String get quotesStatusAccepted => 'Geaccepteerd';

  @override
  String get quotesStatusRejected => 'Afgewezen';

  @override
  String get quotesStatusConverted => 'Omgezet naar factuur';

  @override
  String get quotesSend => 'Verzenden';

  @override
  String get quotesAccept => 'Accepteren';

  @override
  String get quotesReject => 'Afwijzen';

  @override
  String get quotesConvert => 'Converteren naar factuur';

  @override
  String get quotesConvertedNote => 'Gefactureerd';

  @override
  String get quotesFieldCustomer => 'Klant';

  @override
  String get quotesFieldTitle => 'Citaattitel';

  @override
  String get quotesFieldIssueDate => 'Uitgiftedatum';

  @override
  String get quotesFieldValidUntil => 'Geldig tot';

  @override
  String get quotesFieldConditions => 'Voorwaarden';

  @override
  String get quotesAddLine => 'Lijn toevoegen';

  @override
  String get quotesTotalEstimate => 'Geschat totaal';

  @override
  String get quotesSave => 'Offerte opslaan';

  @override
  String get quotesConvertedMsg => 'Omgezet naar factuur';

  @override
  String get navSalesReport => 'Verkooprapport';

  @override
  String get navCollectionsReport => 'Collectiesrapport';

  @override
  String get navIncomeReport => 'Inkomsten en uitgaven';

  @override
  String get salesReportTitle => 'Verkooprapport';

  @override
  String get salesReportWithTax => 'Belastingen inbegrepen';

  @override
  String get salesReportWithoutTax => 'Belastingen uitgesloten';

  @override
  String get salesReportColAmount => 'Bedrag';

  @override
  String get salesReportEmpty => 'Geen facturen in deze periode.';

  @override
  String get salesReportTotal => 'Totaal';

  @override
  String get collectionsTitle => 'Collectiesrapport';

  @override
  String get collectionsUnplanned => 'Niet gepland';

  @override
  String get collectionsOverdue => 'Overdue';

  @override
  String get collectionsCollected => 'Verzameld in periode';

  @override
  String get collectionsAvgOverdue => 'Gem. te laat';

  @override
  String get collectionsDays => 'dagen';

  @override
  String get collectionsColBucket => 'Emmer';

  @override
  String get collectionsColCount => 'Facturen';

  @override
  String get collectionsColAmount => 'Openstaand saldo';

  @override
  String get collectionsBucketUnplanned => 'Ongepland (geen vervaldatum)';

  @override
  String get collectionsBucketCurrent => 'Huidig';

  @override
  String get collectionsBucketDays130 => '1–30 dagen te laat';

  @override
  String get collectionsBucketDays3160 => '31–60 dagen te laat';

  @override
  String get collectionsBucketDays6190 => '61–90 dagen te laat';

  @override
  String get collectionsBucketDays91120 => '91–120 dagen te laat';

  @override
  String get collectionsBucketDays120Plus => '120+ dagen te laat';

  @override
  String get incomeReportTitle => 'Inkomsten- en uitgavenrapport';

  @override
  String get incomeReportIncome => 'Inkomsten (gefactureerd)';

  @override
  String get incomeReportCollected => 'Verzameld';

  @override
  String get incomeReportExpenses => 'Uitgaven';

  @override
  String get incomeReportNoExpenseModule =>
      'Het bijhouden van uitgaven is nog niet beschikbaar, dus uitgaven zijn niet inbegrepen.';

  @override
  String get navReportsHub => 'Rapporten';

  @override
  String get navGroupSales => 'Verkoop';

  @override
  String get navGroupFinance => 'Financiën';

  @override
  String get navGroupStock => 'Voorraad';

  @override
  String get loginTitle => 'Log in';

  @override
  String get loginSubtitle => 'Gebruik uw Ayanlab-platformaccount.';

  @override
  String get loginEmail => 'E-mail';

  @override
  String get loginPassword => 'Wachtwoord';

  @override
  String get loginSubmit => 'Log in';

  @override
  String get loginSigningIn => 'Inloggen…';

  @override
  String get loginFailed => 'Ongeldig e-mailadres of wachtwoord.';

  @override
  String get loginLoadingPermissions => 'Je toegang laden…';

  @override
  String get navLogout => 'Meld u af';

  @override
  String get authCreateAccount => 'Account aanmaken';

  @override
  String get authHaveAccount => 'Heb je al een account? Log in';

  @override
  String get authForgotPassword => 'Wachtwoord vergeten?';

  @override
  String get authForgotUsername => 'Gebruikersnaam vergeten?';

  @override
  String get authSignupTitle => 'Maak uw account aan';

  @override
  String get authSignupSub =>
      'Uw beheerder wijst uw toegang toe nadat u lid bent geworden.';

  @override
  String get authFirstName => 'Voornaam';

  @override
  String get authLastName => 'Achternaam';

  @override
  String get authPhone => 'Mobiele telefoon (VS)';

  @override
  String get authConfirmPassword => 'Bevestig wachtwoord';

  @override
  String get authPasswordShort => 'Gebruik minimaal 8 tekens.';

  @override
  String get authPasswordMismatch => 'Wachtwoorden komen niet overeen.';

  @override
  String get authSignupDone =>
      'Account aangemaakt. Controleer uw e-mail om deze te bevestigen en log vervolgens in.';

  @override
  String get authForgotTitle => 'Stel uw wachtwoord opnieuw in';

  @override
  String get authForgotSub =>
      'Voer uw e-mailadres of mobiel in. Als er een account bestaat, sturen we een resetlink.';

  @override
  String get authSendLink => 'Resetlink verzenden';

  @override
  String get authSentGeneric =>
      'Als er een account bestaat, hebben we er instructies naartoe gestuurd. Open de link in uw e-mail of plak de code hieronder.';

  @override
  String get authEmailOrPhone => 'E-mail of mobiel';

  @override
  String get authBackToLogin => 'Terug naar inloggen';

  @override
  String get authResetTitle => 'Kies een nieuw wachtwoord';

  @override
  String get authResetSub =>
      'Plak de code uit uw e-mail en kies een nieuw wachtwoord.';

  @override
  String get authResetToken => 'Resetcode';

  @override
  String get authNewPassword => 'Nieuw wachtwoord';

  @override
  String get authResetSubmit => 'Nieuw wachtwoord instellen';

  @override
  String get authResetDone =>
      'Wachtwoord bijgewerkt. Meld u aan met uw nieuwe wachtwoord.';

  @override
  String get authUsernameTitle => 'Je gebruikersnaam vergeten?';

  @override
  String get authUsernameSub =>
      'Voer uw e-mailadres of mobiel in. We sturen uw aanmeldings-e-mail naar het adres dat in ons bestand staat.';

  @override
  String get authUsernameSubmit => 'Gebruikersnaam verzenden';

  @override
  String get authUsernameSent =>
      'Als er een account bestaat, hebben we de gebruikersnaam ernaar gestuurd.';

  @override
  String get authPendingAccess =>
      'Je account heeft nog geen toegang. Vraag uw organisatiebeheerder om een ​​rol toe te wijzen.';

  @override
  String get customersColCompany => 'Bedrijf';

  @override
  String get customersColTaxId => 'EIN / SSN';

  @override
  String get customersColCurrency => 'Valuta';

  @override
  String get quotesConvertUsdOnly =>
      'Voorlopig kunnen alleen USD-koersen worden geconverteerd';

  @override
  String get quoteFormNamePlaceholder => 'bijv. Jaarlijkse licentieofferte';

  @override
  String get quoteFormCustomer => 'Klant';

  @override
  String get quoteFormCustomerPlaceholder =>
      'Typ minimaal 3 letters om klanten te zoeken';

  @override
  String get quoteFormCustomerHint =>
      'Zoek op naam, bedrijf, e-mailadres of belastingnummer.';

  @override
  String get quoteFormTypeMore => 'Typ minimaal 3 letters om te zoeken.';

  @override
  String get quoteFormNoMatch =>
      'Geen overeenkomende klant gevonden. Voeg een nieuwe toe vanuit het paneel.';

  @override
  String get quoteFormAddNewCustomer => 'Nieuwe klant toevoegen';

  @override
  String get quoteFormChangeCustomer => 'Wijzigen';

  @override
  String get quoteFormTerms => 'Voorwaarden';

  @override
  String get quoteFormTermSameDay => 'Dezelfde dag';

  @override
  String quoteFormTermDays(String days) {
    return 'Netto $days';
  }

  @override
  String get quoteFormCurrency => 'Valuta';

  @override
  String get quoteFormChangeCurrency => 'Valuta wijzigen';

  @override
  String quoteFormExchangeRate(String code) {
    return 'Wisselkoers (USD per 1 $code)';
  }

  @override
  String get quoteFormNeedRate => 'Voer een wisselkoers in voor deze valuta.';

  @override
  String get quoteFormConditionsPlaceholder =>
      'Geldigheidstermijn, betalingsvoorwaarden en andere opmerkingen voor de klant.';

  @override
  String get quoteFormColAmount => 'Bedrag';

  @override
  String get quoteFormSubtotal => 'Subtotaal';

  @override
  String get quoteFormTaxNote => 'Omzetbelasting (berekend bij het opslaan)';

  @override
  String get quoteFormUsdEquivalent => 'USD-equivalent';

  @override
  String get customerDrawerTitle => 'Klantinformatie toevoegen';

  @override
  String get customerDrawerType => 'Typ';

  @override
  String get customerDrawerTypeBusiness => 'Business';

  @override
  String get customerDrawerTypeIndividual => 'Individueel';

  @override
  String get customerDrawerTypeBusinessNote =>
      'Omvat LLC\'\'s, bedrijven, partnerschappen en alle andere bedrijven.';

  @override
  String get customerDrawerTypeIndividualNote =>
      'Een persoon die in eigen naam handelt.';

  @override
  String get customerDrawerTaxIdEin => 'EIN';

  @override
  String get customerDrawerTaxIdSsn => 'SSN';

  @override
  String get customerDrawerTaxIdInvalid => 'Voer 9 cijfers in.';

  @override
  String get customerDrawerCompanyName => 'Bedrijfsnaam';

  @override
  String get customerDrawerShortName => 'Weergavenaam';

  @override
  String get customerDrawerFullName => 'Volledige naam';

  @override
  String get customerDrawerPhone => 'Telefoon';

  @override
  String get customerDrawerEmail => 'E-mail';

  @override
  String get customerDrawerAddress => 'Address';

  @override
  String get customerDrawerForeignAddress =>
      'Adres bevindt zich buiten de Verenigde Staten';

  @override
  String get customerDrawerZip => 'Postcode';

  @override
  String get customerDrawerCity => 'City';

  @override
  String get customerDrawerStateCounty => 'Staat, provincie';

  @override
  String get customerDrawerState => 'Staat';

  @override
  String get customerDrawerCounty => 'Provincie';

  @override
  String get customerDrawerExemption =>
      'Certificaat van vrijstelling van omzetbelasting';

  @override
  String get customerDrawerCurrency => 'Valuta';

  @override
  String get customerDrawerRateType => 'Wisselkoers';

  @override
  String get customerDrawerRateBuy => 'Kopen';

  @override
  String get customerDrawerRateSell => 'Verkopen';

  @override
  String get customerDrawerOk => 'OK';

  @override
  String get commonLoading => 'Laden...';

  @override
  String get navTransferApprovals => 'Goedkeuringen overdragen';

  @override
  String get whTitle => 'Magazijnen';

  @override
  String get whAdd => 'Magazijn toevoegen';

  @override
  String get whSearch => 'Zoek op naam of adres';

  @override
  String get whColName => 'Magazijn';

  @override
  String get whColAddress => 'Address';

  @override
  String get whColProducts => 'Producten';

  @override
  String get whColUnits => 'Eenheden op voorraad';

  @override
  String get whColValue => 'Verkoopwaarde (excl. BTW)';

  @override
  String get whEmpty => 'Nog geen magazijnen.';

  @override
  String get whNoMatch =>
      'Er komen geen magazijnen overeen met uw zoekopdracht.';

  @override
  String get whDefaultBadge => 'Standaard';

  @override
  String get whInactiveBadge => 'Inactief';

  @override
  String get whNewTitle => 'Nieuw magazijn';

  @override
  String get whEditTitle => 'Magazijn bewerken';

  @override
  String get whEdit => 'Bewerken';

  @override
  String get whBack => 'Back';

  @override
  String get whCancel => 'Annuleer';

  @override
  String get whSave => 'Opslaan';

  @override
  String get whSectionInfo => 'Magazijn';

  @override
  String get whFieldName => 'Officiële naam';

  @override
  String get whFieldDisplayName => 'Weergavenaam';

  @override
  String get whFieldDisplayHint =>
      'Getoond in lijsten. Laat leeg om de officiële naam te gebruiken.';

  @override
  String get whSectionAddress => 'Address';

  @override
  String get whSearchLabel => 'Zoekadres (Google)';

  @override
  String get whSearchPlaceholder => 'Begin met het typen van een adres…';

  @override
  String get whSearchHint =>
      'Typ minimaal 3 tekens. Kies een resultaat om de adresvelden in te vullen.';

  @override
  String get whFieldAddress1 => 'Adresregel 1';

  @override
  String get whFieldAddress2 => 'Adresregel 2';

  @override
  String get whFieldAddress2Hint => 'Kamer, verdieping, suite, etc.';

  @override
  String get whFieldCity => 'City';

  @override
  String get whFieldState => 'Staat';

  @override
  String get whFieldZip => 'Postcode';

  @override
  String get whSectionMore => 'Magazijngegevens';

  @override
  String get whFieldDescription => 'Beschrijving';

  @override
  String get whFieldDefault =>
      'Standaardmagazijn (gebruikt wanneer een transactie geen magazijn heeft)';

  @override
  String get whFieldActive => 'Actief';

  @override
  String get whAddressHeading => 'Address';

  @override
  String get whNoAddress => 'Geen adres geregistreerd.';

  @override
  String get whTabProducts => 'Producten';

  @override
  String get whTabHistory => 'Voorraadgeschiedenis';

  @override
  String get whColProduct => 'Productnaam';

  @override
  String get whColOnHand => 'Voorraadhoeveelheid';

  @override
  String get whColCost => 'Aankoop (excl. BTW)';

  @override
  String get whColSale => 'Uitverkoop (excl. BTW)';

  @override
  String get whProductsEmpty => 'Er zijn geen producten in dit magazijn.';

  @override
  String get whColDate => 'Date';

  @override
  String get whColMovement => 'Beweging';

  @override
  String get whColQuantity => 'Aantal';

  @override
  String get whColReference => 'Referentie';

  @override
  String get whHistoryEmpty => 'Nog geen voorraadbewegingen.';

  @override
  String get trNew => 'Nieuwe overdracht';

  @override
  String get trNewTitle => 'Nieuwe magazijnoverdracht';

  @override
  String get trEditTitle => 'Magazijnoverboeking bewerken';

  @override
  String get trBack => 'Back';

  @override
  String get trEdit => 'Bewerken';

  @override
  String get trPrint => 'Afdrukken';

  @override
  String get trSaveNew => 'Overdracht opslaan';

  @override
  String get trSaveEdit => 'Wijzigingen opslaan';

  @override
  String get trApprovalsTitle => 'Goedkeuringen overdragen';

  @override
  String get trFilterLabel => 'Filter overdrachten op status';

  @override
  String get trFilterAll => 'Alles';

  @override
  String get trEmpty => 'Geen enkele overdracht komt overeen met dit filter.';

  @override
  String get trColTitle => 'Titel';

  @override
  String get trColStatus => 'Status';

  @override
  String get trFieldTitle => 'Naam overdragen';

  @override
  String get trFieldIssueDate => 'Aangemaakt op';

  @override
  String get trFieldShipAt => 'Verzonden om';

  @override
  String get trStatusInProgress => 'In uitvoering';

  @override
  String get trStatusChangesRequested => 'Wijzigingen aangevraagd';

  @override
  String get trStatusApproved => 'Goedgekeurd';

  @override
  String get trStatusCompleted => 'Voltooid';

  @override
  String get trStatusRejected => 'Afgewezen';

  @override
  String get trApprove => 'Goedkeuren';

  @override
  String get trRequestChanges => 'Wijzigingen aanvragen';

  @override
  String get trReject => 'Afwijzen';

  @override
  String get trComplete => 'Markeren als verzonden (voltooid)';

  @override
  String get trCompleteHint =>
      'Goedgekeurd. Wanneer de goederen het bronmagazijn hebben verlaten, markeert u de overdracht als voltooid om de voorraad bij te werken.';

  @override
  String get trNoteLabel => 'Opmerking (vereist voor wijzigingen of afwijzing)';

  @override
  String get trNoteRequiredChanges =>
      'Beschrijf wat er gecorrigeerd moet worden.';

  @override
  String get trNoteRequiredReject =>
      'Geef een reden voor het afwijzen van de overdracht.';

  @override
  String get trLastNote => 'Laatste noot';

  @override
  String get trResubmitHint =>
      'Bewerk de overdracht en sla deze op om deze ter goedkeuring terug te sturen.';

  @override
  String get trEventsHeading => 'Geschiedenis';

  @override
  String get trEventCreated => 'Gemaakt';

  @override
  String get trEventUpdated => 'Bewerkt';

  @override
  String get trEventResubmitted => 'Opnieuw ter goedkeuring ingediend';

  @override
  String get trEventApproved => 'Goedgekeurd';

  @override
  String get trEventChangesRequested => 'Wijzigingen aangevraagd';

  @override
  String get trEventRejected => 'Afgewezen';

  @override
  String get trEventCompleted => 'Voltooid (voorraad verplaatst)';

  @override
  String get trSlipTitle => 'Magazijnoverboekingsbon';

  @override
  String get trApprovedBy => 'Goedgekeurd op';

  @override
  String get navDeliveryApprovals => 'Leveringsgoedkeuringen';

  @override
  String get whFieldCode => 'Magazijncode';

  @override
  String get whFieldCodeHint =>
      'Korte unieke code, bijvoorbeeld WH-001. Laat leeg om er een te genereren.';

  @override
  String get whFieldType => 'Magazijntype';

  @override
  String get whFieldContactName => 'Contactpersoon';

  @override
  String get whFieldContactPhone => 'Neem contact op met telefoon';

  @override
  String get whFieldNegative =>
      'Toestaan dat de voorraad negatief wordt (zendingen worden niet geblokkeerd)';

  @override
  String get whNegativeAllowed => 'Negatieve voorraad toegestaan';

  @override
  String get whTypeOwn => 'Eigen magazijn';

  @override
  String get whTypeWarehouseOnly => 'Alleen magazijn';

  @override
  String get whTypeThirdParty => 'Derden (3PL)';

  @override
  String get whTypeTransit => 'Doorvoer / verzending';

  @override
  String get dlApprovalsTitle => 'Goedkeuring van leveringsbonnen';

  @override
  String get dlNewOut => 'Nieuwe uitgaande pakbon';

  @override
  String get dlNewIn => 'Nieuwe binnenkomende pakbon';

  @override
  String get dlColDirection => 'Richting';

  @override
  String get dlDirOut => 'Uitgaand';

  @override
  String get dlDirIn => 'Inkomend';

  @override
  String get dlFormOut => 'Uitgaande pakbon';

  @override
  String get dlFormIn => 'Inkomende leveringsbon';

  @override
  String get dlSaveNew => 'Bewaar de leveringsbon';

  @override
  String get dlSaveEdit => 'Wijzigingen opslaan';

  @override
  String get dlCompletedHint =>
      'Voltooid. Er zijn voorraadbewegingen geregistreerd.';

  @override
  String get dlCompleteHintOut =>
      'Goedgekeurd. Wanneer de goederen het magazijn hebben verlaten, markeert u de notitie als voltooid om de voorraad te verminderen.';

  @override
  String get dlCompleteHintIn =>
      'Goedgekeurd. Wanneer de goederen zijn aangekomen, markeert u de notitie als voltooid om de voorraad toe te voegen.';

  @override
  String get dlCompleteOut => 'Markeren als verzonden (voltooid)';

  @override
  String get dlCompleteIn => 'Markeren als ontvangen (voltooid)';

  @override
  String get dlSlipTitle => 'Leveringsbon';

  @override
  String get dlSignSender => 'Verzonden door';

  @override
  String get dlSignReceiver => 'Ontvangen door';

  @override
  String get navGroupExpenses => 'Uitgaven';

  @override
  String get navGroupCash => 'Contant';

  @override
  String get navStockCount => 'Voorraadtelling';

  @override
  String get navExpenses => 'Uitgaven';

  @override
  String get navSuppliers => 'Leveranciers';

  @override
  String get navEmployees => 'Werknemers';

  @override
  String get navExpenseReport => 'Onkostenrapport';

  @override
  String get navPaymentReport => 'Betalingsrapport';

  @override
  String get navChecks => 'Controles';

  @override
  String get navCashBankReport => 'Cash- en bankrapport';

  @override
  String get navCashFlow => 'Cashflowrapport';

  @override
  String get commonEdit => 'Bewerken';

  @override
  String get supTitle => 'Leveranciers';

  @override
  String get supSearch => 'Zoek naam, bedrijf of EIN';

  @override
  String get supEdit => 'Leverancier bewerken';

  @override
  String get supNew => 'Nieuwe leverancier';

  @override
  String get supName => 'Naam';

  @override
  String get supCompanyName => 'Bedrijfsnaam';

  @override
  String get supType => 'Typ';

  @override
  String get supTypeBusiness => 'Business';

  @override
  String get supTypeIndividual => 'Individueel';

  @override
  String get supEin => 'EIN';

  @override
  String get supSsn => 'SSN';

  @override
  String get supEmail => 'E-mail';

  @override
  String get supPhone => 'Telefoon';

  @override
  String get supFax => 'Faxen';

  @override
  String get supAddress => 'Address';

  @override
  String get supCity => 'City';

  @override
  String get supState => 'Staat';

  @override
  String get supZip => 'ZIP';

  @override
  String get supRouting => 'Routenummer';

  @override
  String get supAccount => 'Rekeningnummer';

  @override
  String get supCurrency => 'Valuta';

  @override
  String get supPriceList => 'Prijslijst';

  @override
  String get supPriceListBuy => 'Aankoop (KOPEN)';

  @override
  String get supPriceListSell => 'Uitverkoop (VERKOPEN)';

  @override
  String get supOpeningBalance => 'Beginsaldo';

  @override
  String get supContacts => 'Contacten';

  @override
  String get supContactName => 'Contactnaam';

  @override
  String get supAddContact => 'Contactpersoon toevoegen';

  @override
  String get supEmpty => 'Nog geen leveranciers.';

  @override
  String get empTitle => 'Werknemers';

  @override
  String get empEdit => 'Werknemer bewerken';

  @override
  String get empNew => 'Nieuwe medewerker';

  @override
  String get empFullName => 'Volledige naam';

  @override
  String get empEmail => 'E-mail';

  @override
  String get empSsn => 'SSN';

  @override
  String get empSsnHint => 'Alleen de laatste 4 cijfers worden opgeslagen.';

  @override
  String get empRouting => 'Routenummer';

  @override
  String get empAccount => 'Rekeningnummer';

  @override
  String get empCategory => 'Categorie';

  @override
  String get empActive => 'Actief';

  @override
  String get empInactive => 'inactief';

  @override
  String get empEmpty => 'Nog geen medewerkers.';

  @override
  String get expTitle => 'Uitgaven';

  @override
  String get expNew => 'Nieuwe uitgave';

  @override
  String get expEdit => 'Onkosten bewerken';

  @override
  String get expFilter => 'Filteren op betalingsstatus';

  @override
  String get expFilterAll => 'Alles';

  @override
  String get expTitleField => 'Titel';

  @override
  String get expSupplier => 'Leverancier';

  @override
  String get expEmployee => 'Werknemer (betaald uit eigen zak)';

  @override
  String get expCategory => 'Categorie';

  @override
  String get expTags => 'Tags';

  @override
  String get expDate => 'Onkostendatum';

  @override
  String get expDueDate => 'Vervaldatum';

  @override
  String get expTotalWithTax => 'Totaal (incl. belasting)';

  @override
  String get expTaxRate => 'Btw-tarief %';

  @override
  String expPreview(String subtotal, String tax) {
    return 'Subtotaal $subtotal · Belasting $tax';
  }

  @override
  String get expPaymentStatus => 'Betalingsstatus';

  @override
  String get expPayAccount => 'Betaald vanaf rekening';

  @override
  String get expPayMethod => 'Methode';

  @override
  String get expPayDate => 'Betalingsdatum';

  @override
  String get expPayAmount => 'Bedrag';

  @override
  String get expRecordPayment => 'Registreer de betaling';

  @override
  String get expNumber => 'Nee.';

  @override
  String get expPayee => 'Leverancier / medewerker';

  @override
  String get expStatus => 'Status';

  @override
  String get expTotal => 'Totaal';

  @override
  String get expOpen => 'Openstaand bedrag';

  @override
  String get expSubtotal => 'Subtotaal';

  @override
  String get expTax => 'Omzetbelasting';

  @override
  String get expPayments => 'Betalingen';

  @override
  String get expNoPayments => 'Nog geen betalingen.';

  @override
  String get expEmpty => 'Geen uitgaven in deze weergave.';

  @override
  String get expStatusUnpaid => 'Om te betalen';

  @override
  String get expStatusPaid => 'Betaald';

  @override
  String get expStatusEmployeePaid => 'Betaald door medewerker';

  @override
  String get chkTitle => 'Controles';

  @override
  String get chkDirection => 'Richting';

  @override
  String get chkDirReceived => 'Ontvangen';

  @override
  String get chkDirIssued => 'Uitgegeven';

  @override
  String get chkNumber => 'Checknr.';

  @override
  String get chkBank => 'Bank';

  @override
  String get chkFrom => 'Ontvangen van';

  @override
  String get chkTo => 'Afgegeven aan';

  @override
  String get chkAmount => 'Bedrag';

  @override
  String get chkDueDate => 'Vervaldatum';

  @override
  String get chkAccount => 'Rekening';

  @override
  String get chkAdd => 'Cheque toevoegen';

  @override
  String get chkStatus => 'Status';

  @override
  String get chkActions => 'Acties';

  @override
  String get chkClear => 'Wissen';

  @override
  String get chkBounce => 'Stuiterde';

  @override
  String get chkChooseAccount =>
      'Kies de geldrekening waarop de cheque wordt verrekend.';

  @override
  String get chkEmpty => 'Geen controles in deze weergave.';

  @override
  String get chkStatusPending => 'In behandeling';

  @override
  String get chkStatusCleared => 'Gewist';

  @override
  String get chkStatusBounced => 'Stuiterde';

  @override
  String get cashMovementsTitle => 'Handmatige geldbewegingen';

  @override
  String get cashAccount => 'Rekening';

  @override
  String get cashDirection => 'Richting';

  @override
  String get cashDirIn => 'In';

  @override
  String get cashDirOut => 'Uit';

  @override
  String get cashAmount => 'Bedrag';

  @override
  String get cashDate => 'Date';

  @override
  String get cashDescription => 'Beschrijving';

  @override
  String get cashAddMovement => 'Voeg beweging toe';

  @override
  String get cashNoMovements => 'Geen bewegingen voor deze rekening.';

  @override
  String get rptExpenseTitle => 'Onkostenrapport';

  @override
  String get rptPaymentTitle => 'Betalingsrapport';

  @override
  String get rptCashBankTitle => 'Cash- en bankrapport';

  @override
  String get rptCashFlowTitle => 'Cashflowprognose';

  @override
  String get rptCashFlowMode => 'Prognoseperiode';

  @override
  String get rptCategory => 'Categorie';

  @override
  String get rptCount => 'Tellen';

  @override
  String get rptPaid => 'Betaald';

  @override
  String get rptOpen => 'Open';

  @override
  String get rptTotal => 'Totaal';

  @override
  String get rptTotalPaid => 'Totaal betaald';

  @override
  String get rptMethod => 'Methode';

  @override
  String get rptInflow => 'Instroom';

  @override
  String get rptOutflow => 'Uitstroom';

  @override
  String get rptNet => 'Netto';

  @override
  String get rptEmpty => 'Geen gegevens voor deze periode.';

  @override
  String get rptTodayBalance => 'Balans vandaag';

  @override
  String get rptOverdueReceipts => 'Achterstallige ontvangsten';

  @override
  String get rptOverduePayments => 'Achterstallige betalingen';

  @override
  String get rptTwelveWeeks => '12 weken';

  @override
  String get rptTwelveMonths => '12 maanden';

  @override
  String get rptPeriod => 'Periode';

  @override
  String get rptReceipts => 'Ontvangsten';

  @override
  String get rptPayments => 'Betalingen';

  @override
  String get rptClosing => 'Eindsaldo';

  @override
  String get scTitle => 'Voorraadtelling';

  @override
  String get scWarehouse => 'Magazijn';

  @override
  String get scNote => 'Telnotitie (optioneel)';

  @override
  String get scSave => 'Tel opslaan';

  @override
  String get scSystem => 'Systeemaantal';

  @override
  String get scCounted => 'Getelde aantal';

  @override
  String get scDifference => 'Verschil';

  @override
  String get scEmpty => 'Geen bijgehouden producten.';

  @override
  String scSaved(String lines, String net) {
    return 'Aantal opgeslagen: $lines aangepaste regel(s), nettowijziging $net.';
  }

  @override
  String get pdOpen => 'Details';

  @override
  String get pdTabStock => 'Voorraadgeschiedenis';

  @override
  String get pdTabPrices => 'Prijsgeschiedenis';

  @override
  String get pdTabSales => 'Verkoop';

  @override
  String get pdTabPurchases => 'Aankopen';

  @override
  String get pdWhen => 'Date';

  @override
  String get pdWarehouse => 'Magazijn';

  @override
  String get pdType => 'Typ';

  @override
  String get pdQuantity => 'Aantal';

  @override
  String get pdReference => 'Referentie';

  @override
  String get pdBy => 'Door';

  @override
  String get pdInvoice => 'Factuur';

  @override
  String get pdUnitPrice => 'Eenheidsprijs';

  @override
  String get pdAmount => 'Bedrag';

  @override
  String get pdDeliveryNote => 'Leveringsbon';

  @override
  String get pdCounterparty => 'Tegenpartij';

  @override
  String get pdEmpty => 'Nog geen geschiedenis.';

  @override
  String get quoteFormUsdPerUnit => 'USD per 1 eenheid';

  @override
  String get authEmailInvalid =>
      'Voer een geldig e-mailadres in, bijvoorbeeld naam@voorbeeld.com.';

  @override
  String get authNameShort => 'Gebruik minimaal 2 tekens.';

  @override
  String get authPhoneInvalid =>
      'Voer een geldig Amerikaans mobiel nummer van 10 cijfers in.';

  @override
  String get authPasswordRules =>
      'Het wachtwoord moet minimaal 8 tekens hebben, met een hoofdletter, een kleine letter en een cijfer.';

  @override
  String get authRuleLength => 'Minimaal 8 tekens';

  @override
  String get authRuleUpper => 'Eén hoofdletter';

  @override
  String get authRuleLower => 'Eén kleine letter';

  @override
  String get authRuleDigit => 'Eén cijfer';

  @override
  String get authVerifyTitle => 'Controleer je contactgegevens';

  @override
  String get authVerifySub =>
      'We sturen een code van 6 cijfers naar je e-mail en mobiele nummer. Voer elke code in om door te gaan.';

  @override
  String get authVerifyEmailLabel => 'E-mail';

  @override
  String get authVerifySmsLabel => 'Mobiel';

  @override
  String get authVerifySendEmail => 'E-mailcode versturen';

  @override
  String get authVerifySendSms => 'sms-code versturen';

  @override
  String get authVerifyResend => 'Nieuwe code versturen';

  @override
  String get authVerifyCode => 'Code van 6 cijfers';

  @override
  String get authVerifyConfirm => 'Verifiëren';

  @override
  String get authVerifySent => 'Code verstuurd. Hij verloopt over 10 minuten.';

  @override
  String get authVerifyNotDelivered =>
      'We konden de code nu niet versturen. Probeer het over een paar minuten opnieuw.';

  @override
  String get authVerifyWrongCode =>
      'De code is onjuist of verlopen. Vraag een nieuwe aan.';

  @override
  String get authVerifyDone => 'Geverifieerd';

  @override
  String get authVerifyContinue => 'Doorgaan';

  @override
  String get authVerifyNeedBoth =>
      'Verifieer je e-mail en mobiele nummer om door te gaan.';

  @override
  String get authEmailTaken =>
      'Voor dit e-mailadres bestaat al een account. Log in.';

  @override
  String get authMobileTaken =>
      'Voor dit nummer bestaat al een account. Log in.';

  @override
  String get authCheckFailed =>
      'Controleren lukt nu niet. Verlaat het veld en probeer het opnieuw.';

  @override
  String get authRuleMatch => 'Wachtwoorden komen overeen';

  @override
  String get gsAgreeAccuracyText =>
      'Ik verklaar dat de bedrijfsgegevens die ik heb ingevoerd juist zijn en dat ik bevoegd ben om namens deze organisatie te handelen.';

  @override
  String get gsAgreeCommLink => 'Toestemming elektronische communicatie';

  @override
  String get gsAgreeCommText =>
      'Ik stem ermee in om e-mails, sms-berichten en meldingen in de app van Ayanlab te ontvangen over mijn account en belastingaangiften.';

  @override
  String get gsAgreeEsignLink => 'Toestemming elektronische handtekening';

  @override
  String get gsAgreeEsignText =>
      'Ik stem ermee in om documenten elektronisch te ontvangen en te ondertekenen, zoals beschreven in de E-Sign-toestemming.';

  @override
  String get gsAgreementsSub =>
      'Lees elk document en vink het aan om door te gaan. De knop wordt actief als alle vijf zijn aangevinkt.';

  @override
  String get gsAgreementsTitle => 'Nog één stap';

  @override
  String get gsAgreePrivacyLink => 'Privacyverklaring';

  @override
  String get gsAgreePrivacyText =>
      'Ik heb de Privacyverklaring gelezen en stem in met de verwerking en het delen van mijn persoonsgegevens zoals daarin beschreven.';

  @override
  String get gsAgreeTermsLink => 'Algemene voorwaarden';

  @override
  String get gsAgreeTermsText =>
      'Ik heb de Algemene voorwaarden gelezen en ga ermee akkoord.';

  @override
  String get gsBack => 'Terug';

  @override
  String get gsCheckApproval => 'Organisatie goedgekeurd';

  @override
  String get gsCheckCompany => 'Bedrijfsprofiel opgeslagen';

  @override
  String get gsCheckDocuments => 'Vereiste documenten geüpload';

  @override
  String get gsCheckEmail => 'E-mail geverifieerd';

  @override
  String get gsCheckMobile => 'Mobiel geverifieerd';

  @override
  String get gsCompanySub =>
      'Vul je juridische bedrijfsgegevens in zoals ze staan in je IRS- en staatsdocumenten.';

  @override
  String get gsCompanyTitle => 'Bedrijfsgegevens';

  @override
  String get gsContinue => 'Doorgaan';

  @override
  String get gsDocOptional => 'Optioneel';

  @override
  String get gsDocRequired => 'Verplicht';

  @override
  String get gsDocsWebOnly =>
      'Documenten kunnen voorlopig alleen in de webapp worden geüpload.';

  @override
  String get gsDocumentsNeedCompany => 'Sla eerst je bedrijfsgegevens op.';

  @override
  String get gsDocumentsSub =>
      'Upload de vereiste documenten in de webapp en dien de organisatie daarna in voor beoordeling.';

  @override
  String get gsDocumentsTitle => 'Documenten en goedkeuring';

  @override
  String get gsEinLocked =>
      'Het EIN kan na goedkeuring niet meer worden gewijzigd.';

  @override
  String get gsEntityCCorporation => 'C-corporatie';

  @override
  String get gsEntityLLC => 'Besloten vennootschap (LLC)';

  @override
  String get gsEntityNonprofit => 'Organisatie zonder winstoogmerk';

  @override
  String get gsEntityPartnership => 'Vennootschap onder firma';

  @override
  String get gsEntitySCorporation => 'S-corporatie';

  @override
  String get gsEntitySoleProprietorship => 'Eenmanszaak';

  @override
  String get gsErrEin =>
      'Voer een EIN van 9 cijfers in, bijvoorbeeld 12-3456789.';

  @override
  String get gsErrEmail => 'Voer een geldig e-mailadres in.';

  @override
  String gsErrLength(int min, int max) {
    return 'Voer $min tot $max tekens in.';
  }

  @override
  String get gsErrPercent => 'Voer een geheel getal van 1 tot 100 in.';

  @override
  String get gsErrPhone =>
      'Voer een geldig Amerikaans telefoonnummer van 10 cijfers in.';

  @override
  String get gsErrRequired => 'Dit veld is verplicht.';

  @override
  String get gsErrUrl => 'Begin met http:// of https://';

  @override
  String get gsErrZip => 'Voer een postcode van 5 cijfers of ZIP+4 in.';

  @override
  String get gsFAddress1 => 'Straatadres';

  @override
  String get gsFAddress2 => 'Appartement / unit (optioneel)';

  @override
  String get gsFBusinessEmail => 'Zakelijk e-mailadres (optioneel)';

  @override
  String get gsFCity => 'Plaats';

  @override
  String get gsFDba => 'DBA / handelsnaam (optioneel)';

  @override
  String get gsFEin => 'EIN (werkgeversidentificatienummer)';

  @override
  String get gsFEntityType => 'Type entiteit';

  @override
  String get gsFIndustry => 'Branche (optioneel)';

  @override
  String get gsFLegalName => 'Juridische bedrijfsnaam';

  @override
  String get gsFOwnerName => 'Volledige naam';

  @override
  String get gsFOwnerPercent => 'Eigendomspercentage';

  @override
  String get gsFOwnerTitle =>
      'Functie (bijvoorbeeld Owner, CEO of Managing Member)';

  @override
  String get gsFPhone => 'Zakelijk telefoonnummer (VS)';

  @override
  String get gsFState => 'Staat';

  @override
  String get gsFStateFormed => 'Staat van oprichting';

  @override
  String get gsFWebsite => 'Website (optioneel)';

  @override
  String get gsFZip => 'Postcode';

  @override
  String get gsHomeOpening =>
      'Alles is goedgekeurd. De werkruimte opent bij de volgende keer dat je de app start.';

  @override
  String get gsHomeSub =>
      'Rond deze stappen af. De andere pagina\'s openen zodra alles klaar is.';

  @override
  String gsHomeTitle(String name) {
    return 'Welkom, $name';
  }

  @override
  String get gsHomeWaiting =>
      'Je organisatie wacht op goedkeuring. Je krijgt toegang zodra die is goedgekeurd.';

  @override
  String get gsLockedHint =>
      'Wordt geopend zodra e-mail, mobiel en bedrijf zijn geverifieerd en goedgekeurd';

  @override
  String get gsNavCompany => 'Bedrijf';

  @override
  String get gsNavDocuments => 'Documenten en goedkeuring';

  @override
  String get gsNavHome => 'Aan de slag';

  @override
  String get gsNavProfile => 'Profiel';

  @override
  String get gsNavVerifyEmail => 'E-mail verifiëren';

  @override
  String get gsNavVerifyMobile => 'Mobiel verifiëren';

  @override
  String get gsNo => 'Nee';

  @override
  String get gsOpen => 'Openen';

  @override
  String get gsProfileName => 'Naam';

  @override
  String get gsProfileOrg => 'Organisatie';

  @override
  String get gsProfileSub => 'Je accountgegevens en de verificatiestatus.';

  @override
  String get gsProfileTitle => 'Profiel';

  @override
  String gsReviewStatus(String status) {
    return 'Beoordelingsstatus: $status';
  }

  @override
  String get gsSaveContinue => 'Opslaan en doorgaan';

  @override
  String get gsSectionAddress => 'Bedrijfsadres';

  @override
  String get gsSectionContact => 'Contact';

  @override
  String get gsSectionOwner => 'Eigenaar of ondertekenaar';

  @override
  String get gsStepAgreements => '3. Overeenkomsten';

  @override
  String get gsStepCompany => '2. Bedrijf';

  @override
  String get gsSubmitReview => 'Indienen voor beoordeling';

  @override
  String get gsVerifyEmailLabel => 'E-mail';

  @override
  String get gsVerifyEmailSub =>
      'Voer de 6-cijferige code in die we naar je e-mailadres hebben gestuurd.';

  @override
  String get gsVerifyMobileLabel => 'Mobiel';

  @override
  String get gsVerifyMobileSub =>
      'Voer de 6-cijferige code in die we naar je mobiele nummer hebben gestuurd.';

  @override
  String get gsYes => 'Ja';

  @override
  String get authEmailLabel => 'E-mail';

  @override
  String get gsStepOrg => '1. Organisatie';

  @override
  String get gsOrgTitle => 'Kies je organisatie';

  @override
  String get gsOrgSub =>
      'Word lid van een bedrijf dat Ayanlab al gebruikt, of maak een nieuwe organisatie aan. Lid worden vereist goedkeuring van de beheerder.';

  @override
  String get gsOrgJoinTitle => 'Lid worden van een bestaande organisatie';

  @override
  String get gsOrgSearchHint => 'Naam of code van de organisatie';

  @override
  String get gsOrgSearch => 'Zoeken';

  @override
  String get gsOrgNone =>
      'Geen goedgekeurde organisatie komt overeen met je zoekopdracht.';

  @override
  String get gsOrgRequest => 'Verzoek om lid te worden';

  @override
  String get gsOrgCreateTitle => 'Nieuwe organisatie aanmaken';

  @override
  String get gsOrgCreateSub =>
      'Je wordt beheerder van de organisatie. Daarna vul je de bedrijfsgegevens in.';

  @override
  String get gsOrgCreateButton => 'Organisatie aanmaken';

  @override
  String gsJoinedPending(String name) {
    return 'Je verzoek om lid te worden van $name is verzonden. Toegang wordt geopend zodra een beheerder het goedkeurt.';
  }

  @override
  String get gsCompanyJoinedNote =>
      'Alleen de beheerder van je organisatie kan de bedrijfsgegevens wijzigen.';

  @override
  String get gsCompanyEditSub =>
      'Werk je juridische bedrijfsgegevens bij. Wijzigingen worden gecontroleerd volgens de platformregels.';

  @override
  String get gsSaveChanges => 'Wijzigingen opslaan';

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
