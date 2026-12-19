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
}
