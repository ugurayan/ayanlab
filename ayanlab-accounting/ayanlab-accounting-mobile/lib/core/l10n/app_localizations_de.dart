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

  @override
  String get customersColCompany => 'Unternehmen';

  @override
  String get customersColTaxId => 'EIN / SSN';

  @override
  String get customersColCurrency => 'Währung';

  @override
  String get quotesConvertUsdOnly =>
      'Derzeit können nur USD-Kurse umgerechnet werden';

  @override
  String get quoteFormNamePlaceholder => 'z.B. Jährliches Lizenzangebot';

  @override
  String get quoteFormCustomer => 'Kunde';

  @override
  String get quoteFormCustomerPlaceholder =>
      'Geben Sie mindestens 3 Buchstaben ein, um nach Kunden zu suchen';

  @override
  String get quoteFormCustomerHint =>
      'Suchen Sie nach Name, Firma, E-Mail oder Steuernummer.';

  @override
  String get quoteFormTypeMore =>
      'Geben Sie mindestens 3 Buchstaben für die Suche ein.';

  @override
  String get quoteFormNoMatch =>
      'Kein passender Kunde gefunden. Fügen Sie im Panel ein neues hinzu.';

  @override
  String get quoteFormAddNewCustomer => 'Neuen Kunden hinzufügen';

  @override
  String get quoteFormChangeCustomer => 'Ändern';

  @override
  String get quoteFormTerms => 'Bedingungen';

  @override
  String get quoteFormTermSameDay => 'Am selben Tag';

  @override
  String quoteFormTermDays(String days) {
    return 'Netto $days';
  }

  @override
  String get quoteFormCurrency => 'Währung';

  @override
  String get quoteFormChangeCurrency => 'Währung ändern';

  @override
  String quoteFormExchangeRate(String code) {
    return 'Wechselkurs (USD pro 1 $code)';
  }

  @override
  String get quoteFormNeedRate =>
      'Geben Sie einen Wechselkurs für diese Währung ein.';

  @override
  String get quoteFormConditionsPlaceholder =>
      'Gültigkeitsdauer, Zahlungsbedingungen und sonstige Hinweise für den Kunden.';

  @override
  String get quoteFormColAmount => 'Betrag';

  @override
  String get quoteFormSubtotal => 'Zwischensumme';

  @override
  String get quoteFormTaxNote => 'Umsatzsteuer (berechnet beim Speichern)';

  @override
  String get quoteFormUsdEquivalent => 'USD-Gegenwert';

  @override
  String get customerDrawerTitle => 'Kundeninformationen hinzufügen';

  @override
  String get customerDrawerType => 'Typ';

  @override
  String get customerDrawerTypeBusiness => 'Geschäft';

  @override
  String get customerDrawerTypeIndividual => 'Individuell';

  @override
  String get customerDrawerTypeBusinessNote =>
      'Umfasst LLCs, Kapitalgesellschaften, Personengesellschaften und alle anderen Unternehmen.';

  @override
  String get customerDrawerTypeIndividualNote =>
      'Eine Person, die im eigenen Namen handelt.';

  @override
  String get customerDrawerTaxIdEin => 'EIN';

  @override
  String get customerDrawerTaxIdSsn => 'SSN';

  @override
  String get customerDrawerTaxIdInvalid => 'Geben Sie 9 Ziffern ein.';

  @override
  String get customerDrawerCompanyName => 'Firmenname';

  @override
  String get customerDrawerShortName => 'Anzeigename';

  @override
  String get customerDrawerFullName => 'Vollständiger Name';

  @override
  String get customerDrawerPhone => 'Telefon';

  @override
  String get customerDrawerEmail => 'E-Mail';

  @override
  String get customerDrawerAddress => 'Adresse';

  @override
  String get customerDrawerForeignAddress =>
      'Adresse liegt außerhalb der Vereinigten Staaten';

  @override
  String get customerDrawerZip => 'Postleitzahl';

  @override
  String get customerDrawerCity => 'Stadt';

  @override
  String get customerDrawerStateCounty => 'Bundesstaat, Landkreis';

  @override
  String get customerDrawerState => 'Staat';

  @override
  String get customerDrawerCounty => 'Landkreis';

  @override
  String get customerDrawerExemption =>
      'Bescheinigung über die Befreiung von der Umsatzsteuer';

  @override
  String get customerDrawerCurrency => 'Währung';

  @override
  String get customerDrawerRateType => 'Wechselkurs';

  @override
  String get customerDrawerRateBuy => 'Kaufen';

  @override
  String get customerDrawerRateSell => 'Verkaufen';

  @override
  String get customerDrawerOk => 'OK';

  @override
  String get commonLoading => 'Laden…';

  @override
  String get navTransferApprovals => 'Übertragungsgenehmigungen';

  @override
  String get whTitle => 'Lager';

  @override
  String get whAdd => 'Lager hinzufügen';

  @override
  String get whSearch => 'Suche nach Name oder Adresse';

  @override
  String get whColName => 'Lager';

  @override
  String get whColAddress => 'Adresse';

  @override
  String get whColProducts => 'Produkte';

  @override
  String get whColUnits => 'Einheiten auf Lager';

  @override
  String get whColValue => 'Verkaufswert (exkl. MwSt.)';

  @override
  String get whEmpty => 'Noch keine Lager.';

  @override
  String get whNoMatch => 'Keine Lagerhäuser entsprechen Ihrer Suche.';

  @override
  String get whDefaultBadge => 'Standard';

  @override
  String get whInactiveBadge => 'Inaktiv';

  @override
  String get whNewTitle => 'Neues Lager';

  @override
  String get whEditTitle => 'Lager bearbeiten';

  @override
  String get whEdit => 'Bearbeiten';

  @override
  String get whBack => 'Zurück';

  @override
  String get whCancel => 'Stornieren';

  @override
  String get whSave => 'Speichern';

  @override
  String get whSectionInfo => 'Lager';

  @override
  String get whFieldName => 'Offizieller Name';

  @override
  String get whFieldDisplayName => 'Anzeigename';

  @override
  String get whFieldDisplayHint =>
      'Wird in Listen angezeigt. Lassen Sie das Feld leer, um den offiziellen Namen zu verwenden.';

  @override
  String get whSectionAddress => 'Adresse';

  @override
  String get whSearchLabel => 'Adresse suchen (Google)';

  @override
  String get whSearchPlaceholder =>
      'Beginnen Sie mit der Eingabe einer Straßenadresse…';

  @override
  String get whSearchHint =>
      'Geben Sie mindestens 3 Zeichen ein. Wählen Sie ein Ergebnis aus, um die Adressfelder auszufüllen.';

  @override
  String get whFieldAddress1 => 'Adresszeile 1';

  @override
  String get whFieldAddress2 => 'Adresszeile 2';

  @override
  String get whFieldAddress2Hint => 'Zimmer, Etage, Suite usw.';

  @override
  String get whFieldCity => 'Stadt';

  @override
  String get whFieldState => 'Staat';

  @override
  String get whFieldZip => 'Postleitzahl';

  @override
  String get whSectionMore => 'Lagerdetails';

  @override
  String get whFieldDescription => 'Beschreibung';

  @override
  String get whFieldDefault =>
      'Standardlager (wird verwendet, wenn eine Transaktion kein Lager hat)';

  @override
  String get whFieldActive => 'Aktiv';

  @override
  String get whAddressHeading => 'Adresse';

  @override
  String get whNoAddress => 'Keine Adresse hinterlegt.';

  @override
  String get whTabProducts => 'Produkte';

  @override
  String get whTabHistory => 'Bestandshistorie';

  @override
  String get whColProduct => 'Produktname';

  @override
  String get whColOnHand => 'Lagermenge';

  @override
  String get whColCost => 'Kauf (exkl. MwSt.)';

  @override
  String get whColSale => 'Ausverkauf (exkl. MwSt.)';

  @override
  String get whProductsEmpty => 'In diesem Lager befinden sich keine Produkte.';

  @override
  String get whColDate => 'Datum';

  @override
  String get whColMovement => 'Bewegung';

  @override
  String get whColQuantity => 'Menge';

  @override
  String get whColReference => 'Referenz';

  @override
  String get whHistoryEmpty => 'Noch keine Lagerbewegungen.';

  @override
  String get trNew => 'Neuer Transfer';

  @override
  String get trNewTitle => 'Neue Lagerübertragung';

  @override
  String get trEditTitle => 'Lagerübertragung bearbeiten';

  @override
  String get trBack => 'Zurück';

  @override
  String get trEdit => 'Bearbeiten';

  @override
  String get trPrint => 'Drucken';

  @override
  String get trSaveNew => 'Übertragung speichern';

  @override
  String get trSaveEdit => 'Änderungen speichern';

  @override
  String get trApprovalsTitle => 'Übertragungsgenehmigungen';

  @override
  String get trFilterLabel => 'Übertragungen nach Status filtern';

  @override
  String get trFilterAll => 'Alle';

  @override
  String get trEmpty => 'Keine Übertragungen entsprechen diesem Filter.';

  @override
  String get trColTitle => 'Titel';

  @override
  String get trColStatus => 'Status';

  @override
  String get trFieldTitle => 'Name übertragen';

  @override
  String get trFieldIssueDate => 'Erstellt am';

  @override
  String get trFieldShipAt => 'Versand am';

  @override
  String get trStatusInProgress => 'In Bearbeitung';

  @override
  String get trStatusChangesRequested => 'Änderungen erbeten';

  @override
  String get trStatusApproved => 'Genehmigt';

  @override
  String get trStatusCompleted => 'Abgeschlossen';

  @override
  String get trStatusRejected => 'Abgelehnt';

  @override
  String get trApprove => 'Genehmigen';

  @override
  String get trRequestChanges => 'Änderungen anfordern';

  @override
  String get trReject => 'Ablehnen';

  @override
  String get trComplete => 'Als versendet markieren (abgeschlossen)';

  @override
  String get trCompleteHint =>
      'Genehmigt. Wenn die Waren das Quelllager verlassen haben, markieren Sie die Übertragung als abgeschlossen, um den Bestand zu aktualisieren.';

  @override
  String get trNoteLabel =>
      'Hinweis (erforderlich bei Änderungen oder Ablehnung)';

  @override
  String get trNoteRequiredChanges =>
      'Beschreiben Sie, was korrigiert werden muss.';

  @override
  String get trNoteRequiredReject =>
      'Geben Sie einen Grund für die Ablehnung der Übertragung an.';

  @override
  String get trLastNote => 'Letzte Anmerkung';

  @override
  String get trResubmitHint =>
      'Bearbeiten und speichern Sie die Übertragung, um sie zur Genehmigung zurückzusenden.';

  @override
  String get trEventsHeading => 'Geschichte';

  @override
  String get trEventCreated => 'Erstellt';

  @override
  String get trEventUpdated => 'Bearbeitet';

  @override
  String get trEventResubmitted => 'Erneut zur Genehmigung eingereicht';

  @override
  String get trEventApproved => 'Genehmigt';

  @override
  String get trEventChangesRequested => 'Änderungen erbeten';

  @override
  String get trEventRejected => 'Abgelehnt';

  @override
  String get trEventCompleted => 'Abgeschlossen (Lagerbestand verschoben)';

  @override
  String get trSlipTitle => 'Lagerübergabeschein';

  @override
  String get trApprovedBy => 'Genehmigt am';

  @override
  String get navDeliveryApprovals => 'Liefergenehmigungen';

  @override
  String get whFieldCode => 'Lagercode';

  @override
  String get whFieldCodeHint =>
      'Kurzer eindeutiger Code, zum Beispiel WH-001. Lassen Sie das Feld leer, um eines zu generieren.';

  @override
  String get whFieldType => 'Lagertyp';

  @override
  String get whFieldContactName => 'Kontaktperson';

  @override
  String get whFieldContactPhone => 'Telefon kontaktieren';

  @override
  String get whFieldNegative =>
      'Lassen Sie zu, dass der Lagerbestand negativ wird (Sendungen werden nicht blockiert)';

  @override
  String get whNegativeAllowed => 'Negativer Bestand erlaubt';

  @override
  String get whTypeOwn => 'Eigenes Lager';

  @override
  String get whTypeWarehouseOnly => 'Nur Lager';

  @override
  String get whTypeThirdParty => 'Drittanbieter (3PL)';

  @override
  String get whTypeTransit => 'Transit / Sendung';

  @override
  String get dlApprovalsTitle => 'Lieferscheingenehmigungen';

  @override
  String get dlNewOut => 'Neuer Ausgangslieferschein';

  @override
  String get dlNewIn => 'Neuer Eingangslieferschein';

  @override
  String get dlColDirection => 'Richtung';

  @override
  String get dlDirOut => 'Ausgehend';

  @override
  String get dlDirIn => 'Eingehend';

  @override
  String get dlFormOut => 'Ausgehender Lieferschein';

  @override
  String get dlFormIn => 'Eingehender Lieferschein';

  @override
  String get dlSaveNew => 'Lieferschein speichern';

  @override
  String get dlSaveEdit => 'Änderungen speichern';

  @override
  String get dlCompletedHint =>
      'Abgeschlossen. Lagerbewegungen wurden erfasst.';

  @override
  String get dlCompleteHintOut =>
      'Genehmigt. Wenn die Ware das Lager verlassen hat, markieren Sie die Notiz als erledigt, um den Lagerbestand zu reduzieren.';

  @override
  String get dlCompleteHintIn =>
      'Genehmigt. Wenn die Ware eingetroffen ist, markieren Sie die Notiz als erledigt, um den Lagerbestand hinzuzufügen.';

  @override
  String get dlCompleteOut => 'Als versendet markieren (abgeschlossen)';

  @override
  String get dlCompleteIn => 'Als erhalten markieren (abgeschlossen)';

  @override
  String get dlSlipTitle => 'Lieferschein';

  @override
  String get dlSignSender => 'Gesendet von';

  @override
  String get dlSignReceiver => 'Empfangen von';

  @override
  String get navGroupExpenses => 'Kosten';

  @override
  String get navGroupCash => 'Bargeld';

  @override
  String get navStockCount => 'Bestandszählung';

  @override
  String get navExpenses => 'Kosten';

  @override
  String get navSuppliers => 'Lieferanten';

  @override
  String get navEmployees => 'Mitarbeiter';

  @override
  String get navExpenseReport => 'Spesenabrechnung';

  @override
  String get navPaymentReport => 'Zahlungsbericht';

  @override
  String get navChecks => 'Schecks';

  @override
  String get navCashBankReport => 'Kassen- und Bankbericht';

  @override
  String get navCashFlow => 'Cashflow-Bericht';

  @override
  String get commonEdit => 'Bearbeiten';

  @override
  String get supTitle => 'Lieferanten';

  @override
  String get supSearch => 'Suchen Sie nach Name, Firma oder EIN';

  @override
  String get supEdit => 'Lieferanten bearbeiten';

  @override
  String get supNew => 'Neuer Lieferant';

  @override
  String get supName => 'Name';

  @override
  String get supCompanyName => 'Firmenname';

  @override
  String get supType => 'Typ';

  @override
  String get supTypeBusiness => 'Geschäft';

  @override
  String get supTypeIndividual => 'Individuell';

  @override
  String get supEin => 'EIN';

  @override
  String get supSsn => 'SSN';

  @override
  String get supEmail => 'E-Mail';

  @override
  String get supPhone => 'Telefon';

  @override
  String get supFax => 'Fax';

  @override
  String get supAddress => 'Adresse';

  @override
  String get supCity => 'Stadt';

  @override
  String get supState => 'Staat';

  @override
  String get supZip => 'ZIP';

  @override
  String get supRouting => 'Routing-Nummer';

  @override
  String get supAccount => 'Kontonummer';

  @override
  String get supCurrency => 'Währung';

  @override
  String get supPriceList => 'Preisliste';

  @override
  String get supPriceListBuy => 'Kauf (KAUFEN)';

  @override
  String get supPriceListSell => 'Verkauf (VERKAUF)';

  @override
  String get supOpeningBalance => 'Eröffnungsbilanz';

  @override
  String get supContacts => 'Kontakte';

  @override
  String get supContactName => 'Kontaktname';

  @override
  String get supAddContact => 'Kontakt hinzufügen';

  @override
  String get supEmpty => 'Noch keine Lieferanten.';

  @override
  String get empTitle => 'Mitarbeiter';

  @override
  String get empEdit => 'Mitarbeiter bearbeiten';

  @override
  String get empNew => 'Neuer Mitarbeiter';

  @override
  String get empFullName => 'Vollständiger Name';

  @override
  String get empEmail => 'E-Mail';

  @override
  String get empSsn => 'SSN';

  @override
  String get empSsnHint => 'Nur die letzten 4 Ziffern werden gespeichert.';

  @override
  String get empRouting => 'Routing-Nummer';

  @override
  String get empAccount => 'Kontonummer';

  @override
  String get empCategory => 'Kategorie';

  @override
  String get empActive => 'Aktiv';

  @override
  String get empInactive => 'inaktiv';

  @override
  String get empEmpty => 'Noch keine Mitarbeiter.';

  @override
  String get expTitle => 'Kosten';

  @override
  String get expNew => 'Neue Ausgabe';

  @override
  String get expEdit => 'Ausgabe bearbeiten';

  @override
  String get expFilter => 'Nach Zahlungsstatus filtern';

  @override
  String get expFilterAll => 'Alle';

  @override
  String get expTitleField => 'Titel';

  @override
  String get expSupplier => 'Lieferant';

  @override
  String get expEmployee => 'Angestellter (aus eigener Tasche bezahlt)';

  @override
  String get expCategory => 'Kategorie';

  @override
  String get expTags => 'Tags';

  @override
  String get expDate => 'Ausgabedatum';

  @override
  String get expDueDate => 'Fälligkeitsdatum';

  @override
  String get expTotalWithTax => 'Gesamt (inkl. Steuern)';

  @override
  String get expTaxRate => 'Umsatzsteuersatz %';

  @override
  String expPreview(String subtotal, String tax) {
    return 'Zwischensumme $subtotal · Steuer $tax';
  }

  @override
  String get expPaymentStatus => 'Zahlungsstatus';

  @override
  String get expPayAccount => 'Bezahlt vom Konto';

  @override
  String get expPayMethod => 'Methode';

  @override
  String get expPayDate => 'Zahlungsdatum';

  @override
  String get expPayAmount => 'Betrag';

  @override
  String get expRecordPayment => 'Zahlung aufzeichnen';

  @override
  String get expNumber => 'Nein.';

  @override
  String get expPayee => 'Lieferant / Mitarbeiter';

  @override
  String get expStatus => 'Status';

  @override
  String get expTotal => 'Gesamt';

  @override
  String get expOpen => 'Offener Betrag';

  @override
  String get expSubtotal => 'Zwischensumme';

  @override
  String get expTax => 'Umsatzsteuer';

  @override
  String get expPayments => 'Zahlungen';

  @override
  String get expNoPayments => 'Noch keine Zahlungen.';

  @override
  String get expEmpty => 'Keine Ausgaben in dieser Ansicht.';

  @override
  String get expStatusUnpaid => 'Zum Bezahlen';

  @override
  String get expStatusPaid => 'Bezahlt';

  @override
  String get expStatusEmployeePaid => 'Vom Mitarbeiter bezahlt';

  @override
  String get chkTitle => 'Schecks';

  @override
  String get chkDirection => 'Richtung';

  @override
  String get chkDirReceived => 'Erhalten';

  @override
  String get chkDirIssued => 'Ausgestellt';

  @override
  String get chkNumber => 'Prüfen Sie Nr.';

  @override
  String get chkBank => 'Bank';

  @override
  String get chkFrom => 'Erhalten von';

  @override
  String get chkTo => 'Ausgestellt für';

  @override
  String get chkAmount => 'Betrag';

  @override
  String get chkDueDate => 'Fälligkeitsdatum';

  @override
  String get chkAccount => 'Konto';

  @override
  String get chkAdd => 'Scheck hinzufügen';

  @override
  String get chkStatus => 'Status';

  @override
  String get chkActions => 'Aktionen';

  @override
  String get chkClear => 'Klar';

  @override
  String get chkBounce => 'Abgeprallt';

  @override
  String get chkChooseAccount =>
      'Wählen Sie das Geldkonto aus, auf das der Scheck eingelöst wird.';

  @override
  String get chkEmpty => 'Keine Prüfungen in dieser Ansicht.';

  @override
  String get chkStatusPending => 'Ausstehend';

  @override
  String get chkStatusCleared => 'Gelöscht';

  @override
  String get chkStatusBounced => 'Abgeprallt';

  @override
  String get cashMovementsTitle => 'Manuelle Bargeldbewegungen';

  @override
  String get cashAccount => 'Konto';

  @override
  String get cashDirection => 'Richtung';

  @override
  String get cashDirIn => 'In';

  @override
  String get cashDirOut => 'Aus';

  @override
  String get cashAmount => 'Betrag';

  @override
  String get cashDate => 'Datum';

  @override
  String get cashDescription => 'Beschreibung';

  @override
  String get cashAddMovement => 'Bewegung hinzufügen';

  @override
  String get cashNoMovements => 'Keine Bewegungen für dieses Konto.';

  @override
  String get rptExpenseTitle => 'Spesenabrechnung';

  @override
  String get rptPaymentTitle => 'Zahlungsbericht';

  @override
  String get rptCashBankTitle => 'Kassen- und Bankbericht';

  @override
  String get rptCashFlowTitle => 'Cashflow-Prognose';

  @override
  String get rptCashFlowMode => 'Prognosezeitraum';

  @override
  String get rptCategory => 'Kategorie';

  @override
  String get rptCount => 'Anzahl';

  @override
  String get rptPaid => 'Bezahlt';

  @override
  String get rptOpen => 'Öffnen';

  @override
  String get rptTotal => 'Gesamt';

  @override
  String get rptTotalPaid => 'Gesamtbetrag bezahlt';

  @override
  String get rptMethod => 'Methode';

  @override
  String get rptInflow => 'Zufluss';

  @override
  String get rptOutflow => 'Abfluss';

  @override
  String get rptNet => 'Netto';

  @override
  String get rptEmpty => 'Keine Daten für diesen Zeitraum.';

  @override
  String get rptTodayBalance => 'Balance heute';

  @override
  String get rptOverdueReceipts => 'Überfällige Belege';

  @override
  String get rptOverduePayments => 'Überfällige Zahlungen';

  @override
  String get rptTwelveWeeks => '12 Wochen';

  @override
  String get rptTwelveMonths => '12 Monate';

  @override
  String get rptPeriod => 'Zeitraum';

  @override
  String get rptReceipts => 'Quittungen';

  @override
  String get rptPayments => 'Zahlungen';

  @override
  String get rptClosing => 'Schlussbilanz';

  @override
  String get scTitle => 'Bestandszählung';

  @override
  String get scWarehouse => 'Lager';

  @override
  String get scNote => 'Notiz zählen (optional)';

  @override
  String get scSave => 'Zählung speichern';

  @override
  String get scSystem => 'Systemmenge';

  @override
  String get scCounted => 'Gezählte Menge';

  @override
  String get scDifference => 'Unterschied';

  @override
  String get scEmpty => 'Keine verfolgten Produkte.';

  @override
  String scSaved(String lines, String net) {
    return 'Anzahl gespeichert: $lines angepasste Zeile(n), Nettoveränderung $net.';
  }

  @override
  String get pdOpen => 'Einzelheiten';

  @override
  String get pdTabStock => 'Bestandshistorie';

  @override
  String get pdTabPrices => 'Preisverlauf';

  @override
  String get pdTabSales => 'Verkauf';

  @override
  String get pdTabPurchases => 'Einkäufe';

  @override
  String get pdWhen => 'Datum';

  @override
  String get pdWarehouse => 'Lager';

  @override
  String get pdType => 'Typ';

  @override
  String get pdQuantity => 'Menge';

  @override
  String get pdReference => 'Referenz';

  @override
  String get pdBy => 'Von';

  @override
  String get pdInvoice => 'Rechnung';

  @override
  String get pdUnitPrice => 'Stückpreis';

  @override
  String get pdAmount => 'Betrag';

  @override
  String get pdDeliveryNote => 'Lieferschein';

  @override
  String get pdCounterparty => 'Gegenpartei';

  @override
  String get pdEmpty => 'Noch keine Geschichte.';

  @override
  String get quoteFormUsdPerUnit => 'USD pro 1 Einheit';

  @override
  String get authEmailInvalid =>
      'Gib eine gültige E-Mail-Adresse ein, z. B. name@example.com.';

  @override
  String get authNameShort => 'Mindestens 2 Zeichen verwenden.';

  @override
  String get authPhoneInvalid =>
      'Gib eine gültige 10-stellige US-Handynummer ein.';

  @override
  String get authPasswordRules =>
      'Das Passwort muss mindestens 8 Zeichen haben, einen Großbuchstaben, einen Kleinbuchstaben und eine Zahl enthalten.';

  @override
  String get authRuleLength => 'Mindestens 8 Zeichen';

  @override
  String get authRuleUpper => 'Ein Großbuchstabe';

  @override
  String get authRuleLower => 'Ein Kleinbuchstabe';

  @override
  String get authRuleDigit => 'Eine Zahl';

  @override
  String get authVerifyTitle => 'Bestätige deine Kontaktdaten';

  @override
  String get authVerifySub =>
      'Wir senden einen 6-stelligen Code an deine E-Mail-Adresse und dein Handy. Gib jeden Code ein, um fortzufahren.';

  @override
  String get authVerifyEmailLabel => 'E-Mail';

  @override
  String get authVerifySmsLabel => 'Handy';

  @override
  String get authVerifySendEmail => 'E-Mail-Code senden';

  @override
  String get authVerifySendSms => 'SMS-Code senden';

  @override
  String get authVerifyResend => 'Neuen Code senden';

  @override
  String get authVerifyCode => '6-stelliger Code';

  @override
  String get authVerifyConfirm => 'Bestätigen';

  @override
  String get authVerifySent => 'Code gesendet. Er ist 10 Minuten gültig.';

  @override
  String get authVerifyNotDelivered =>
      'Der Code konnte gerade nicht zugestellt werden. Versuche es in wenigen Minuten erneut.';

  @override
  String get authVerifyWrongCode =>
      'Der Code ist falsch oder abgelaufen. Fordere einen neuen an.';

  @override
  String get authVerifyDone => 'Bestätigt';

  @override
  String get authVerifyContinue => 'Weiter';

  @override
  String get authVerifyNeedBoth =>
      'Bestätige E-Mail und Handy, um fortzufahren.';

  @override
  String get authEmailTaken =>
      'Zu dieser E-Mail-Adresse gibt es bereits ein Konto. Melde dich stattdessen an.';

  @override
  String get authMobileTaken =>
      'Zu dieser Handynummer gibt es bereits ein Konto. Melde dich stattdessen an.';

  @override
  String get authCheckFailed =>
      'Die Prüfung ist gerade nicht möglich. Verlasse das Feld erneut, um es noch einmal zu versuchen.';

  @override
  String get authRuleMatch => 'Passwörter stimmen überein';

  @override
  String get gsAgreeAccuracyText =>
      'Ich bestätige, dass die von mir eingegebenen Unternehmensdaten korrekt sind und ich berechtigt bin, für diese Organisation zu handeln.';

  @override
  String get gsAgreeCommLink => 'Zustimmung zur elektronischen Kommunikation';

  @override
  String get gsAgreeCommText =>
      'Ich stimme zu, von Ayanlab E-Mails, Textnachrichten und In-App-Hinweise zu meinem Konto und meinen Steuererklärungen zu erhalten.';

  @override
  String get gsAgreeEsignLink => 'E-Sign-Zustimmung';

  @override
  String get gsAgreeEsignText =>
      'Ich stimme zu, Unterlagen elektronisch zu erhalten und zu signieren, wie in der E-Sign-Zustimmung beschrieben.';

  @override
  String get gsAgreementsSub =>
      'Lies jedes Dokument und hake es ab, um fortzufahren. Die Schaltfläche öffnet sich, wenn alle fünf abgehakt sind.';

  @override
  String get gsAgreementsTitle => 'Ein letzter Schritt';

  @override
  String get gsAgreePrivacyLink => 'Datenschutzhinweis';

  @override
  String get gsAgreePrivacyText =>
      'Ich habe den Datenschutzhinweis gelesen und stimme der Verarbeitung und Weitergabe meiner personenbezogenen Daten wie dort beschrieben zu.';

  @override
  String get gsAgreeTermsLink => 'Nutzungsbedingungen';

  @override
  String get gsAgreeTermsText =>
      'Ich habe die Nutzungsbedingungen gelesen und akzeptiere sie.';

  @override
  String get gsBack => 'Zurück';

  @override
  String get gsCheckApproval => 'Organisation freigegeben';

  @override
  String get gsCheckCompany => 'Unternehmensprofil gespeichert';

  @override
  String get gsCheckDocuments => 'Erforderliche Dokumente hochgeladen';

  @override
  String get gsCheckEmail => 'E-Mail bestätigt';

  @override
  String get gsCheckMobile => 'Handy bestätigt';

  @override
  String get gsCompanySub =>
      'Gib die rechtlichen Angaben deines Unternehmens so ein, wie sie in den IRS- und Landesunterlagen stehen.';

  @override
  String get gsCompanyTitle => 'Unternehmensdaten';

  @override
  String get gsContinue => 'Weiter';

  @override
  String get gsDocOptional => 'Optional';

  @override
  String get gsDocRequired => 'Erforderlich';

  @override
  String get gsDocsWebOnly =>
      'Dokumente werden vorerst nur in der Web-App hochgeladen.';

  @override
  String get gsDocumentsNeedCompany =>
      'Speichere zuerst deine Unternehmensdaten.';

  @override
  String get gsDocumentsSub =>
      'Lade die erforderlichen Dokumente in der Web-App hoch und reiche die Organisation dann zur Prüfung ein.';

  @override
  String get gsDocumentsTitle => 'Dokumente & Freigabe';

  @override
  String get gsEinLocked =>
      'Die EIN kann nach der Freigabe nicht mehr geändert werden.';

  @override
  String get gsEntityCCorporation => 'C-Corporation';

  @override
  String get gsEntityLLC => 'Limited Liability Company (LLC)';

  @override
  String get gsEntityNonprofit => 'Gemeinnützige Organisation';

  @override
  String get gsEntityPartnership => 'Personengesellschaft';

  @override
  String get gsEntitySCorporation => 'S-Corporation';

  @override
  String get gsEntitySoleProprietorship => 'Einzelunternehmen';

  @override
  String get gsErrEin => 'Gib eine 9-stellige EIN ein, z. B. 12-3456789.';

  @override
  String get gsErrEmail => 'Gib eine gültige E-Mail-Adresse ein.';

  @override
  String gsErrLength(int min, int max) {
    return 'Gib $min bis $max Zeichen ein.';
  }

  @override
  String get gsErrPercent => 'Gib eine ganze Zahl von 1 bis 100 ein.';

  @override
  String get gsErrPhone => 'Gib eine gültige 10-stellige US-Telefonnummer ein.';

  @override
  String get gsErrRequired => 'Dieses Feld ist erforderlich.';

  @override
  String get gsErrUrl => 'Beginne mit http:// oder https://';

  @override
  String get gsErrZip => 'Gib eine 5-stellige PLZ oder ZIP+4 ein.';

  @override
  String get gsFAddress1 => 'Straße';

  @override
  String get gsFAddress2 => 'Suite / Einheit (optional)';

  @override
  String get gsFBusinessEmail => 'Geschäftliche E-Mail (optional)';

  @override
  String get gsFCity => 'Stadt';

  @override
  String get gsFDba => 'DBA / Handelsname (optional)';

  @override
  String get gsFEin => 'EIN (Employer Identification Number)';

  @override
  String get gsFEntityType => 'Unternehmensform';

  @override
  String get gsFIndustry => 'Branche (optional)';

  @override
  String get gsFLegalName => 'Rechtlicher Firmenname';

  @override
  String get gsFOwnerName => 'Vollständiger Name';

  @override
  String get gsFOwnerPercent => 'Anteil am Eigentum';

  @override
  String get gsFOwnerTitle =>
      'Funktion (z. B. Inhaber, CEO oder Managing Member)';

  @override
  String get gsFPhone => 'Geschäftliche Telefonnummer (USA)';

  @override
  String get gsFState => 'Bundesstaat';

  @override
  String get gsFStateFormed => 'Gründungsstaat';

  @override
  String get gsFWebsite => 'Website (optional)';

  @override
  String get gsFZip => 'PLZ';

  @override
  String get gsHomeOpening =>
      'Alles ist freigegeben. Der Arbeitsbereich öffnet sich beim nächsten App-Start.';

  @override
  String get gsHomeSub =>
      'Schließe diese Schritte ab. Die anderen Seiten öffnen sich, wenn alle erledigt sind.';

  @override
  String gsHomeTitle(String name) {
    return 'Willkommen, $name';
  }

  @override
  String get gsHomeWaiting =>
      'Deine Organisation wartet auf die Freigabe. Du erhältst Zugang, sobald sie freigegeben ist.';

  @override
  String get gsLockedHint =>
      'Öffnet sich, wenn E-Mail, Handy und Unternehmen bestätigt und freigegeben sind';

  @override
  String get gsNavCompany => 'Unternehmen';

  @override
  String get gsNavDocuments => 'Dokumente & Freigabe';

  @override
  String get gsNavHome => 'Erste Schritte';

  @override
  String get gsNavProfile => 'Profil';

  @override
  String get gsNavVerifyEmail => 'E-Mail bestätigen';

  @override
  String get gsNavVerifyMobile => 'Handy bestätigen';

  @override
  String get gsNo => 'Nein';

  @override
  String get gsOpen => 'Öffnen';

  @override
  String get gsProfileName => 'Name';

  @override
  String get gsProfileOrg => 'Organisation';

  @override
  String get gsProfileSub => 'Deine Kontodaten und der Bestätigungsstatus.';

  @override
  String get gsProfileTitle => 'Profil';

  @override
  String gsReviewStatus(String status) {
    return 'Prüfstatus: $status';
  }

  @override
  String get gsSaveContinue => 'Speichern und weiter';

  @override
  String get gsSectionAddress => 'Geschäftsadresse';

  @override
  String get gsSectionContact => 'Kontakt';

  @override
  String get gsSectionOwner => 'Inhaber oder Unterzeichner';

  @override
  String get gsStepAgreements => '3. Vereinbarungen';

  @override
  String get gsStepCompany => '2. Unternehmen';

  @override
  String get gsSubmitReview => 'Zur Prüfung einreichen';

  @override
  String get gsVerifyEmailLabel => 'E-Mail';

  @override
  String get gsVerifyEmailSub =>
      'Gib den 6-stelligen Code ein, den wir an deine E-Mail-Adresse gesendet haben.';

  @override
  String get gsVerifyMobileLabel => 'Handy';

  @override
  String get gsVerifyMobileSub =>
      'Gib den 6-stelligen Code ein, den wir an dein Handy gesendet haben.';

  @override
  String get gsYes => 'Ja';

  @override
  String get authEmailLabel => 'E-Mail';

  @override
  String get gsStepOrg => '1. Organisation';

  @override
  String get gsOrgTitle => 'Wähle deine Organisation';

  @override
  String get gsOrgSub =>
      'Tritt einem Unternehmen bei, das Ayanlab bereits nutzt, oder erstelle eine neue Organisation. Für den Beitritt ist die Freigabe durch den Admin nötig.';

  @override
  String get gsOrgJoinTitle => 'Einer bestehenden Organisation beitreten';

  @override
  String get gsOrgSearchHint => 'Name oder Code der Organisation';

  @override
  String get gsOrgSearch => 'Suchen';

  @override
  String get gsOrgNone =>
      'Keine freigegebene Organisation passt zu deiner Suche.';

  @override
  String get gsOrgRequest => 'Beitritt anfragen';

  @override
  String get gsOrgCreateTitle => 'Neue Organisation erstellen';

  @override
  String get gsOrgCreateSub =>
      'Du wirst Admin der Organisation. Als Nächstes gibst du die Unternehmensdaten ein.';

  @override
  String get gsOrgCreateButton => 'Organisation erstellen';

  @override
  String gsJoinedPending(String name) {
    return 'Deine Beitrittsanfrage an $name wurde gesendet. Der Zugang öffnet sich, sobald ein Admin sie freigibt.';
  }

  @override
  String get gsCompanyJoinedNote =>
      'Nur der Admin deiner Organisation kann deren Unternehmensdaten bearbeiten.';

  @override
  String get gsCompanyEditSub =>
      'Aktualisiere deine rechtlichen Geschäftsdaten. Änderungen werden anhand der Plattformregeln geprüft.';

  @override
  String get gsSaveChanges => 'Änderungen speichern';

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
