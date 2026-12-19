// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'Ayanlab Buchhaltung';

  @override
  String get appTagline => 'Umsatzsteuer für kleine US-Unternehmen';

  @override
  String get commonLanguage => 'Sprache';

  @override
  String get commonUnexpectedError =>
      'Etwas ist schief gelaufen. Bitte versuchen Sie es erneut.';

  @override
  String get commonSave => 'Speichern';

  @override
  String get commonCancel => 'Stornieren';

  @override
  String get commonRemove => 'Entfernen';

  @override
  String get commonAdd => 'Hinzufügen';

  @override
  String get commonSelect => 'Auswählen';

  @override
  String get commonYes => 'Ja';

  @override
  String get commonNo => 'Nein';

  @override
  String get commonNone => '—';

  @override
  String get commonOnFile => 'In den Akten';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navInvoices => 'Rechnungen';

  @override
  String get navCustomers => 'Kunden';

  @override
  String get navProducts => 'Produkte';

  @override
  String get navReports => 'Umsatzsteuer';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get dashboardTitle => 'Dashboard';

  @override
  String get dashboardOpenReceivable => 'Offene Forderungen';

  @override
  String get dashboardOpenInvoices => 'Unbezahlte Rechnungen';

  @override
  String get dashboardTaxCollected => 'Erhobene Steuern (alle Rechnungen)';

  @override
  String get statusDraft => 'Entwurf';

  @override
  String get statusSent => 'Gesendet';

  @override
  String get statusPartiallyPaid => 'Teilweise bezahlt';

  @override
  String get statusPaid => 'Bezahlt';

  @override
  String get statusVoid => 'Nichtig';

  @override
  String get invoicesTitle => 'Rechnungen';

  @override
  String get invoicesNew => 'Neue Rechnung';

  @override
  String get invoicesColNumber => 'Nein.';

  @override
  String get invoicesColDate => 'Datum';

  @override
  String get invoicesColState => 'Staat';

  @override
  String get invoicesColStatus => 'Status';

  @override
  String get invoicesColTax => 'Steuer';

  @override
  String get invoicesColTotal => 'Gesamt';

  @override
  String get invoicesColBalance => 'Balance';

  @override
  String get invoicesEmpty => 'Noch keine Rechnungen.';

  @override
  String get invoicesSend => 'Senden';

  @override
  String get invoicesRecordPayment => 'Zahlung aufzeichnen';

  @override
  String get invoicesPaymentAmountPrompt => 'Zahlungsbetrag';

  @override
  String get invoiceFormTitle => 'Neue Rechnung';

  @override
  String get invoiceFormCustomer => 'Kunde';

  @override
  String get invoiceFormIssueDate => 'Rechnungsdatum';

  @override
  String get invoiceFormColProduct => 'Produkt';

  @override
  String get invoiceFormColDescription => 'Beschreibung';

  @override
  String get invoiceFormColQty => 'Menge';

  @override
  String get invoiceFormColUnitPrice => 'Stückpreis';

  @override
  String get invoiceFormColTaxable => 'Steuerpflichtig';

  @override
  String get invoiceFormAddLine => 'Zeile hinzufügen';

  @override
  String get invoiceFormRemoveLine => 'Entfernen';

  @override
  String get invoiceFormSubtotal => 'Zwischensumme';

  @override
  String get invoiceFormStateTax => 'Staatliche Steuer';

  @override
  String get invoiceFormLocalTax => 'Ortstaxe';

  @override
  String get invoiceFormTotal => 'Gesamt';

  @override
  String get invoiceFormTaxHint =>
      'Wählen Sie einen Kunden aus, um die Steuer zu berechnen.';

  @override
  String get invoiceFormSaveDraft => 'Als Entwurf speichern';

  @override
  String get invoiceFormDiscard => 'Verwerfen';

  @override
  String get customersTitle => 'Kunden';

  @override
  String get customersAdd => 'Kunde hinzufügen';

  @override
  String get customersFieldName => 'Name';

  @override
  String get customersFieldEmail => 'E-Mail';

  @override
  String get customersFieldShipState => 'Versandstatus';

  @override
  String get customersFieldShipCity => 'Versandstadt';

  @override
  String get customersFieldShipZip => 'Postleitzahl';

  @override
  String get customersFieldExemption => 'Freistellungsbescheinigung';

  @override
  String get customersColName => 'Name';

  @override
  String get customersColEmail => 'E-Mail';

  @override
  String get customersColShipState => 'Versandstatus';

  @override
  String get customersColExempt => 'Befreit';

  @override
  String get productsTitle => 'Produkte';

  @override
  String get productsAdd => 'Produkt hinzufügen';

  @override
  String get productsFieldName => 'Name';

  @override
  String get productsFieldUnitPrice => 'Stückpreis';

  @override
  String get productsFieldTaxable => 'Steuerpflichtig';

  @override
  String get productsColName => 'Name';

  @override
  String get productsColUnitPrice => 'Stückpreis';

  @override
  String get productsColTaxable => 'Steuerpflichtig';

  @override
  String get reportsTitle => 'Umsatzsteuerbericht';

  @override
  String get reportsFrom => 'Von';

  @override
  String get reportsTo => 'An';

  @override
  String get reportsRun => 'Bericht abrufen';

  @override
  String get reportsColState => 'Staat';

  @override
  String get reportsColInvoices => 'Rechnungen';

  @override
  String get reportsColSales => 'Verkauf';

  @override
  String get reportsColStateTax => 'Staatliche Steuer';

  @override
  String get reportsColLocalTax => 'Ortstaxe';

  @override
  String get reportsColTotalTax => 'Gesamtsteuer';

  @override
  String get reportsEmpty => 'Keine Daten für diesen Zeitraum.';

  @override
  String get settingsTitle => 'Geschäftseinstellungen';

  @override
  String get settingsNote =>
      'Wählen Sie die Staaten aus, in denen Sie Umsatzsteuer erheben müssen.';

  @override
  String get settingsFieldName => 'Firmenname';

  @override
  String get settingsFieldState => 'Heimatstaat (2 Buchstaben)';

  @override
  String get settingsFieldNexus =>
      'Umsatzsteuerstaaten (durch Kommas getrennt)';

  @override
  String settingsSaved(String name, String nexus, String state) {
    return 'Gespeichert: $name · $state · Umsatzsteuer-Staaten: $nexus';
  }

  @override
  String get invoiceFormProductOptional => 'Produkt (optional)';

  @override
  String get invoiceFormSaving => 'Speichern…';

  @override
  String mobilePaymentRecorded(String amount, String number) {
    return '$number: $amount gesammelt';
  }

  @override
  String mobileLoadFailed(String error) {
    return 'Konnte nicht geladen werden: $error';
  }

  @override
  String mobileInvoiceSubtitle(String date, String state, String tax) {
    return '$date · $state · Steuer $tax';
  }

  @override
  String get dashboardPanelReceivables => 'Forderungen';

  @override
  String get dashboardPanelTax => 'Umsatzsteuer';

  @override
  String get dashboardGaugeCollected => 'Gesammelt';

  @override
  String get dashboardGaugeOverdue => 'Überfällig';

  @override
  String get dashboardStatUnpaid => 'Unbezahlter Restbetrag';

  @override
  String get dashboardStatOverdue => 'Überfälliger Restbetrag';

  @override
  String get dashboardStatInvoices => 'Rechnungen ausgestellt';

  @override
  String get dashboardStatTax => 'Steuer auf ausgestellte Rechnungen';

  @override
  String get dashboardPanelCollections => 'Erwartete Sammlungen';

  @override
  String get dashboardPanelMonthly => 'In Rechnung gestellt vs. eingezogen';

  @override
  String get dashboardPanelTaxStates => 'Umsatzsteuer nach Bundesstaat';

  @override
  String get dashboardKpiOverdue => 'Überfällig';

  @override
  String get dashboardKpiCollected => 'Gesammelt';

  @override
  String get dashboardKpiUnpaid => 'Unbezahlt';

  @override
  String get dashboardChartWeekTitle =>
      'Nächste 12 Wochen, bis zum Fälligkeitsdatum';

  @override
  String get dashboardChartOverdueBucket => 'Überfällig';

  @override
  String get dashboardLegendInvoiced => 'In Rechnung gestellt';

  @override
  String get dashboardLegendCollected => 'Gesammelt';

  @override
  String get dashboardLegendExpected => 'Erwartet';

  @override
  String get dashboardNoData => 'Noch keine Daten.';

  @override
  String get dashboardStateUnknown => 'Kein Staat';

  @override
  String get settingsAccountTitle => 'Konto';

  @override
  String get settingsAccountNote =>
      'Workspace-Profil für dieses Konto. Die Anmeldung ist noch nicht verbunden.';

  @override
  String get settingsBusinessTitle => 'Geschäftsdaten';

  @override
  String get notificationsTitle => 'Benachrichtigungen';

  @override
  String get notificationsOpen => 'Öffnen Sie Benachrichtigungen';

  @override
  String get notificationsEmpty => 'Keine überfälligen Rechnungen.';

  @override
  String notificationsOverdue(String amount, String number) {
    return '$number ist überfällig: $amount fällig';
  }

  @override
  String get navStockGroup => 'Lager';

  @override
  String get navWarehouses => 'Lager';

  @override
  String get navTransfers => 'Übertragungen';

  @override
  String get navDeliveriesOut => 'Ausgehende Lieferungen';

  @override
  String get navDeliveriesIn => 'Eingehende Lieferungen';

  @override
  String get navPriceLists => 'Preislisten';

  @override
  String get navMovements => 'Bestandshistorie';

  @override
  String get navStockReport => 'Bestandsbericht';

  @override
  String get stockProductsTitle => 'Produkte und Dienstleistungen';

  @override
  String get stockWarehousesTitle => 'Lager';

  @override
  String get stockTransfersTitle => 'Lagerübertragungen';

  @override
  String get stockDeliveriesOutTitle => 'Ausgehende Lieferscheine';

  @override
  String get stockDeliveriesInTitle => 'Eingehende Lieferscheine';

  @override
  String get stockPriceListsTitle => 'Preislisten';

  @override
  String get stockHistoryTitle => 'Bestandshistorie';

  @override
  String get stockReportTitle => 'Lagerbestand vorhanden';

  @override
  String get stockHistoryEmpty => 'Noch keine Lagerbewegungen.';

  @override
  String get stockFieldSku => 'SKU';

  @override
  String get stockFieldBarcode => 'Barcode';

  @override
  String get stockFieldCategory => 'Kategorie';

  @override
  String get stockFieldUnit => 'Maßeinheit';

  @override
  String get stockFieldPurchasePrice => 'Kaufpreis';

  @override
  String get stockFieldTrack => 'Verfolgen Sie den Lagerbestand';

  @override
  String get stockFieldOpeningStock => 'Eröffnungsbestand';

  @override
  String get stockFieldOpeningWarehouse => 'Eröffnung des Lagers';

  @override
  String get stockFieldCritical => 'Kritischer Lagerbestand';

  @override
  String get stockFieldCriticalAlert =>
      'Benachrichtigung, wenn der Lagerbestand niedrig ist';

  @override
  String get stockChooseWarehouse => 'Lager auswählen';

  @override
  String get stockChooseCustomer => 'Kunde auswählen';

  @override
  String get stockChooseProduct => 'Produkt auswählen';

  @override
  String get stockAddWarehouse => 'Lager hinzufügen';

  @override
  String get stockFieldWarehouseName => 'Lagername';

  @override
  String get stockFieldAddress => 'Adresse';

  @override
  String get stockFieldState => 'Staat';

  @override
  String get stockFieldFromWarehouse => 'Ab Lager';

  @override
  String get stockFieldToWarehouse => 'Zum Lager';

  @override
  String get stockFieldDeliveredBy => 'Geliefert von';

  @override
  String get stockFieldReceivedBy => 'Empfangen von';

  @override
  String get stockFieldIssueDate => 'Datum';

  @override
  String get stockCreateTransfer => 'Übertragung erstellen';

  @override
  String get stockFieldShipFrom => 'Versand ab Lager';

  @override
  String get stockFieldReceiveInto => 'Eingang im Lager';

  @override
  String get stockFieldCustomer => 'Kunde';

  @override
  String get stockFieldCounterpartyOut => 'Kundenname';

  @override
  String get stockFieldCounterpartyIn => 'Lieferantenname';

  @override
  String get stockFieldTitle => 'Titel';

  @override
  String get stockFieldShipAddress => 'Lieferadresse';

  @override
  String get stockFieldCity => 'Stadt';

  @override
  String get stockFieldZip => 'Postleitzahl';

  @override
  String get stockFieldDeliveryMethod => 'Versandart';

  @override
  String get stockMethodCarrier => 'Träger';

  @override
  String get stockMethodCourier => 'Kurier';

  @override
  String get stockFieldDriver => 'Fahrername';

  @override
  String get stockFieldVehiclePlate => 'Fahrzeugschild';

  @override
  String get stockCreateDeliveryOut => 'Ausgehenden Lieferschein erstellen';

  @override
  String get stockCreateDeliveryIn => 'Eingangslieferschein erstellen';

  @override
  String get stockFieldListName => 'Preislistenname';

  @override
  String get stockFieldScope => 'Rabatt gilt für';

  @override
  String get stockScopeAll => 'Alle Produkte';

  @override
  String get stockScopeCategory => 'Eine Kategorie';

  @override
  String get stockScopeSelected => 'Ausgewählte Produkte';

  @override
  String get stockFieldBulkDiscount => 'Rabatt %';

  @override
  String get stockColSelect => 'Auswählen';

  @override
  String get stockColDiscount => 'Rabatt %';

  @override
  String get stockColNewPrice => 'Neuer Preis';

  @override
  String get stockCreatePriceList => 'Preisliste erstellen';

  @override
  String get stockColProduct => 'Produkt';

  @override
  String get stockColQuantity => 'Menge';

  @override
  String get stockAddLine => 'Zeile hinzufügen';

  @override
  String get stockColNumber => 'Nummer';

  @override
  String get stockColDate => 'Datum';

  @override
  String get stockColFrom => 'Von';

  @override
  String get stockColTo => 'An';

  @override
  String get stockColMovement => 'Bewegung';

  @override
  String get stockColWarehouse => 'Lager';

  @override
  String get stockColCounterparty => 'Kunde / Lieferant';

  @override
  String get stockColSku => 'SKU';

  @override
  String get stockColProductCode => 'Produkt';

  @override
  String get stockColOnHand => 'Vorhanden';

  @override
  String get stockColCostValue => 'Kostenwert';

  @override
  String get stockColSaleValue => 'Verkaufswert';

  @override
  String get stockColProfit => 'Potenzieller Gewinn';

  @override
  String get stockTotalSaleValue => 'Geschätzter Verkaufswert';

  @override
  String get stockTotalCostValue => 'Geschätzter Kostenwert';

  @override
  String get stockTotalProfit => 'Potenzieller Gewinn';

  @override
  String get stockUnitEach => 'Jeder';

  @override
  String get stockUnitBox => 'Box';

  @override
  String get stockUnitPair => 'Paar';

  @override
  String get stockUnitPound => 'Pfund';

  @override
  String get stockUnitKilogram => 'Kilogramm';

  @override
  String get stockUnitLiter => 'Liter';

  @override
  String get stockUnitHour => 'Stunde';

  @override
  String get stockTypeOpening => 'Eröffnungsbestand';

  @override
  String get stockTypeDeliveryOut => 'Ausgehende Lieferung';

  @override
  String get stockTypeDeliveryIn => 'Eingehende Lieferung';

  @override
  String get stockTypeTransferOut => 'Aussteigen';

  @override
  String get stockTypeTransferIn => 'Transfer in';

  @override
  String get navCash => 'Bargeld und Banken';

  @override
  String get navTemplates => 'Vorlagen';

  @override
  String get cashTitle => 'Bargeld und Banken';

  @override
  String get cashReportTitle => 'Bargeld-/Bankbericht';

  @override
  String get cashAccountsTitle => 'Konten';

  @override
  String get cashPeriodDay => 'Tag';

  @override
  String get cashPeriodWeek => 'Woche';

  @override
  String get cashPeriodMonth => 'Monat';

  @override
  String get cashPeriodYear => 'Jahr';

  @override
  String get cashTotalInflow => 'Gesamteinzahlung';

  @override
  String get cashTotalBalance => 'Gesamtsaldo';

  @override
  String get cashColName => 'Konto';

  @override
  String get cashColType => 'Typ';

  @override
  String get cashColInflow => 'Einzahlung';

  @override
  String get cashColBalance => 'Balance';

  @override
  String get cashReportEmpty => 'Noch keine Konten.';

  @override
  String get cashTypeCash => 'Bargeld';

  @override
  String get cashTypeBank => 'Bank';

  @override
  String get cashFieldName => 'Kontoname';

  @override
  String get cashFieldType => 'Typ';

  @override
  String get cashFieldCurrency => 'Währung';

  @override
  String get cashFieldOpeningBalance => 'Eröffnungsbilanz';

  @override
  String get cashFieldOpeningDate => 'Eröffnungsdatum';

  @override
  String get cashAdd => 'Konto speichern';

  @override
  String get cashColCurrency => 'Währung';

  @override
  String get cashColOpening => 'Eröffnungsbilanz';

  @override
  String get cashColOpeningDate => 'Eröffnungsdatum';

  @override
  String get cashColActive => 'Aktiv';

  @override
  String get cashDeactivate => 'Deaktivieren';

  @override
  String get cashActivate => 'Aktivieren';

  @override
  String get cashEmpty => 'Noch keine Konten.';

  @override
  String get templatesTitle => 'Dokumentvorlagen';

  @override
  String get templatesTypeInvoice => 'Rechnungsvorlagen';

  @override
  String get templatesTypeQuote => 'Angebotsvorlagen';

  @override
  String get templatesFieldName => 'Vorlagenname';

  @override
  String get templatesFieldTitle => 'Dokumenttitel';

  @override
  String get templatesFieldHeader => 'Kopfzeile';

  @override
  String get templatesFieldFooter => 'Fußnote';

  @override
  String get templatesFieldTaxBreakdown => 'Steueraufschlüsselung anzeigen';

  @override
  String get templatesFieldDefault => 'Als Standard festlegen';

  @override
  String get templatesAdd => 'Vorlage speichern';

  @override
  String get templatesColName => 'Vorlage';

  @override
  String get templatesColTitle => 'Titel';

  @override
  String get templatesColFooter => 'Fußnote';

  @override
  String get templatesColTaxBreakdown => 'Steuerliche Aufschlüsselung';

  @override
  String get templatesColDefault => 'Standard';

  @override
  String get templatesDefaultBadge => 'Standard';

  @override
  String get templatesMakeDefault => 'Als Standard festlegen';

  @override
  String get templatesEmpty => 'Noch keine Vorlagen.';

  @override
  String get navQuotes => 'Zitate';

  @override
  String get quotesTitle => 'Zitate';

  @override
  String get quotesNew => 'Neues Angebot';

  @override
  String get quotesFormTitle => 'Neues Angebot';

  @override
  String get quotesEmpty => 'Noch keine Angebote.';

  @override
  String get quotesColNumber => 'Zitat';

  @override
  String get quotesColCustomer => 'Kunde';

  @override
  String get quotesColDate => 'Datum';

  @override
  String get quotesColStatus => 'Status';

  @override
  String get quotesColTotal => 'Gesamt';

  @override
  String get quotesColProduct => 'Produkt';

  @override
  String get quotesColDescription => 'Beschreibung';

  @override
  String get quotesColQty => 'Menge';

  @override
  String get quotesColUnitPrice => 'Stückpreis';

  @override
  String get quotesColTaxable => 'Steuerpflichtig';

  @override
  String get quotesStatusDraft => 'Entwurf';

  @override
  String get quotesStatusSent => 'Gesendet';

  @override
  String get quotesStatusAccepted => 'Akzeptiert';

  @override
  String get quotesStatusRejected => 'Abgelehnt';

  @override
  String get quotesStatusConverted => 'In Rechnung umgewandelt';

  @override
  String get quotesSend => 'Senden';

  @override
  String get quotesAccept => 'Akzeptieren';

  @override
  String get quotesReject => 'Ablehnen';

  @override
  String get quotesConvert => 'In Rechnung umwandeln';

  @override
  String get quotesConvertedNote => 'In Rechnung gestellt';

  @override
  String get quotesFieldCustomer => 'Kunde';

  @override
  String get quotesFieldTitle => 'Zitattitel';

  @override
  String get quotesFieldIssueDate => 'Ausgabedatum';

  @override
  String get quotesFieldValidUntil => 'Gültig bis';

  @override
  String get quotesFieldConditions => 'Bedingungen';

  @override
  String get quotesAddLine => 'Zeile hinzufügen';

  @override
  String get quotesTotalEstimate => 'Geschätzte Gesamtsumme';

  @override
  String get quotesSave => 'Angebot speichern';

  @override
  String get quotesConvertedMsg => 'In Rechnung umgewandelt';

  @override
  String get navSalesReport => 'Verkaufsbericht';

  @override
  String get navCollectionsReport => 'Sammlungsbericht';

  @override
  String get navIncomeReport => 'Einnahmen und Ausgaben';

  @override
  String get salesReportTitle => 'Verkaufsbericht';

  @override
  String get salesReportWithTax => 'Inklusive Steuern';

  @override
  String get salesReportWithoutTax => 'Steuern ausgeschlossen';

  @override
  String get salesReportColAmount => 'Betrag';

  @override
  String get salesReportEmpty => 'Keine Rechnungen in diesem Zeitraum.';

  @override
  String get salesReportTotal => 'Gesamt';

  @override
  String get collectionsTitle => 'Sammlungsbericht';

  @override
  String get collectionsUnplanned => 'Ungeplant';

  @override
  String get collectionsOverdue => 'Überfällig';

  @override
  String get collectionsCollected => 'Im Zeitraum gesammelt';

  @override
  String get collectionsAvgOverdue => 'Durchschn. überfällig';

  @override
  String get collectionsDays => 'Tage';

  @override
  String get collectionsColBucket => 'Eimer';

  @override
  String get collectionsColCount => 'Rechnungen';

  @override
  String get collectionsColAmount => 'Kontostand öffnen';

  @override
  String get collectionsBucketUnplanned => 'Ungeplant (kein Fälligkeitsdatum)';

  @override
  String get collectionsBucketCurrent => 'Aktuell';

  @override
  String get collectionsBucketDays130 => '1–30 Tage überfällig';

  @override
  String get collectionsBucketDays3160 => '31–60 Tage überfällig';

  @override
  String get collectionsBucketDays6190 => '61–90 Tage überfällig';

  @override
  String get collectionsBucketDays91120 => '91–120 Tage überfällig';

  @override
  String get collectionsBucketDays120Plus => '120+ Tage überfällig';

  @override
  String get incomeReportTitle => 'Einnahmen- und Ausgabenbericht';

  @override
  String get incomeReportIncome => 'Einkommen (in Rechnung gestellt)';

  @override
  String get incomeReportCollected => 'Gesammelt';

  @override
  String get incomeReportExpenses => 'Kosten';

  @override
  String get incomeReportNoExpenseModule =>
      'Die Kostenverfolgung ist noch nicht verfügbar, daher sind die Ausgaben nicht enthalten.';

  @override
  String get navReportsHub => 'Berichte';

  @override
  String get navGroupSales => 'Verkauf';

  @override
  String get navGroupFinance => 'Finanzen';

  @override
  String get navGroupStock => 'Lager';

  @override
  String get loginTitle => 'anmelden';

  @override
  String get loginSubtitle => 'Verwenden Sie Ihr Ayanlab-Plattformkonto.';

  @override
  String get loginEmail => 'E-Mail';

  @override
  String get loginPassword => 'Passwort';

  @override
  String get loginSubmit => 'anmelden';

  @override
  String get loginSigningIn => 'Anmelden…';

  @override
  String get loginFailed =>
      'Ungültige E-Mail-Adresse oder ungültiges Passwort.';

  @override
  String get loginLoadingPermissions => 'Ihr Zugang wird geladen…';

  @override
  String get navLogout => 'Abmelden';

  @override
  String get authCreateAccount => 'Benutzerkonto erstellen';

  @override
  String get authHaveAccount =>
      'Haben Sie bereits ein Konto? Melden Sie sich an';

  @override
  String get authForgotPassword => 'Passwort vergessen?';

  @override
  String get authForgotUsername => 'Benutzernamen vergessen?';

  @override
  String get authSignupTitle => 'Erstellen Sie Ihr Konto';

  @override
  String get authSignupSub =>
      'Ihr Administrator weist Ihren Zugriff zu, nachdem Sie beigetreten sind.';

  @override
  String get authFirstName => 'Vorname';

  @override
  String get authLastName => 'Nachname';

  @override
  String get authPhone => 'Mobiltelefon (USA)';

  @override
  String get authConfirmPassword => 'Passwort bestätigen';

  @override
  String get authPasswordShort => 'Verwenden Sie mindestens 8 Zeichen.';

  @override
  String get authPasswordMismatch => 'Passwörter stimmen nicht überein.';

  @override
  String get authSignupDone =>
      'Konto erstellt. Überprüfen Sie Ihre E-Mails, um dies zu bestätigen, und melden Sie sich dann an.';

  @override
  String get authForgotTitle => 'Setzen Sie Ihr Passwort zurück';

  @override
  String get authForgotSub =>
      'Geben Sie Ihre E-Mail-Adresse oder Ihr Mobiltelefon ein. Wenn ein Konto vorhanden ist, senden wir einen Link zum Zurücksetzen.';

  @override
  String get authSendLink => 'Link zum Zurücksetzen senden';

  @override
  String get authSentGeneric =>
      'Wenn ein Konto vorhanden ist, haben wir ihm Anweisungen gesendet. Öffnen Sie den Link in Ihrer E-Mail oder fügen Sie den Code unten ein.';

  @override
  String get authEmailOrPhone => 'E-Mail oder Handy';

  @override
  String get authBackToLogin => 'Zurück zur Anmeldung';

  @override
  String get authResetTitle => 'Wählen Sie ein neues Passwort';

  @override
  String get authResetSub =>
      'Fügen Sie den Code aus Ihrer E-Mail ein und wählen Sie ein neues Passwort.';

  @override
  String get authResetToken => 'Code zurücksetzen';

  @override
  String get authNewPassword => 'Neues Passwort';

  @override
  String get authResetSubmit => 'Neues Passwort festlegen';

  @override
  String get authResetDone =>
      'Passwort aktualisiert. Melden Sie sich mit Ihrem neuen Passwort an.';

  @override
  String get authUsernameTitle => 'Benutzernamen vergessen?';

  @override
  String get authUsernameSub =>
      'Geben Sie Ihre E-Mail-Adresse oder Ihr Mobiltelefon ein. Wir senden Ihre Anmelde-E-Mail an die hinterlegte Adresse.';

  @override
  String get authUsernameSubmit => 'Benutzernamen senden';

  @override
  String get authUsernameSent =>
      'Wenn ein Konto vorhanden ist, haben wir ihm den Benutzernamen gesendet.';

  @override
  String get authPendingAccess =>
      'Ihr Konto hat noch keinen Zugriff. Bitten Sie Ihren Organisationsadministrator, eine Rolle zuzuweisen.';
}
