// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'Contabilità Ayanlab';

  @override
  String get appTagline =>
      'Imposta sulle vendite per le piccole imprese statunitensi';

  @override
  String get commonLanguage => 'Lingua';

  @override
  String get commonUnexpectedError =>
      'Qualcosa è andato storto. Per favore riprova.';

  @override
  String get commonSave => 'Salva';

  @override
  String get commonCancel => 'Annulla';

  @override
  String get commonRemove => 'Rimuovi';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonSelect => 'Seleziona';

  @override
  String get commonYes => 'Sì';

  @override
  String get commonNo => 'No';

  @override
  String get commonNone => '—';

  @override
  String get commonOnFile => 'In archivio';

  @override
  String get navDashboard => 'Cruscotto';

  @override
  String get navInvoices => 'Fatture';

  @override
  String get navCustomers => 'Clienti';

  @override
  String get navProducts => 'Prodotti';

  @override
  String get navReports => 'Imposta sulle vendite';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get dashboardTitle => 'Cruscotto';

  @override
  String get dashboardOpenReceivable => 'Crediti aperti';

  @override
  String get dashboardOpenInvoices => 'Fatture non pagate';

  @override
  String get dashboardTaxCollected => 'Imposte riscosse (tutte le fatture)';

  @override
  String get statusDraft => 'Bozza';

  @override
  String get statusSent => 'Inviato';

  @override
  String get statusPartiallyPaid => 'Pagato parzialmente';

  @override
  String get statusPaid => 'Pagato';

  @override
  String get statusVoid => 'Vuoto';

  @override
  String get invoicesTitle => 'Fatture';

  @override
  String get invoicesNew => 'Nuova fattura';

  @override
  String get invoicesColNumber => 'No.';

  @override
  String get invoicesColDate => 'Date';

  @override
  String get invoicesColState => 'Stato';

  @override
  String get invoicesColStatus => 'Stato';

  @override
  String get invoicesColTax => 'Tasse';

  @override
  String get invoicesColTotal => 'Totale';

  @override
  String get invoicesColBalance => 'Equilibrio';

  @override
  String get invoicesEmpty => 'Ancora nessuna fattura.';

  @override
  String get invoicesSend => 'Invia';

  @override
  String get invoicesRecordPayment => 'Registra il pagamento';

  @override
  String get invoicesPaymentAmountPrompt => 'Importo del pagamento';

  @override
  String get invoiceFormTitle => 'Nuova fattura';

  @override
  String get invoiceFormCustomer => 'Cliente';

  @override
  String get invoiceFormIssueDate => 'Data della fattura';

  @override
  String get invoiceFormColProduct => 'Prodotto';

  @override
  String get invoiceFormColDescription => 'Descrizione';

  @override
  String get invoiceFormColQty => 'Qtà';

  @override
  String get invoiceFormColUnitPrice => 'Prezzo unitario';

  @override
  String get invoiceFormColTaxable => 'Imponibile';

  @override
  String get invoiceFormAddLine => 'Aggiungi riga';

  @override
  String get invoiceFormRemoveLine => 'Rimuovi';

  @override
  String get invoiceFormSubtotal => 'Subtotale';

  @override
  String get invoiceFormStateTax => 'Imposta statale';

  @override
  String get invoiceFormLocalTax => 'Tassa di soggiorno';

  @override
  String get invoiceFormTotal => 'Totale';

  @override
  String get invoiceFormTaxHint =>
      'Seleziona un cliente per calcolare le tasse.';

  @override
  String get invoiceFormSaveDraft => 'Salva come bozza';

  @override
  String get invoiceFormDiscard => 'Scarta';

  @override
  String get customersTitle => 'Clienti';

  @override
  String get customersAdd => 'Aggiungi cliente';

  @override
  String get customersFieldName => 'Nome';

  @override
  String get customersFieldEmail => 'E-mail';

  @override
  String get customersFieldShipState => 'Stato di spedizione';

  @override
  String get customersFieldShipCity => 'Città di spedizione';

  @override
  String get customersFieldShipZip => 'CAP';

  @override
  String get customersFieldExemption => 'Certificato di esenzione';

  @override
  String get customersColName => 'Nome';

  @override
  String get customersColEmail => 'E-mail';

  @override
  String get customersColShipState => 'Stato di spedizione';

  @override
  String get customersColExempt => 'Esente';

  @override
  String get productsTitle => 'Prodotti';

  @override
  String get productsAdd => 'Aggiungi prodotto';

  @override
  String get productsFieldName => 'Nome';

  @override
  String get productsFieldUnitPrice => 'Prezzo unitario';

  @override
  String get productsFieldTaxable => 'Imponibile';

  @override
  String get productsColName => 'Nome';

  @override
  String get productsColUnitPrice => 'Prezzo unitario';

  @override
  String get productsColTaxable => 'Imponibile';

  @override
  String get reportsTitle => 'Dichiarazione fiscale sulle vendite';

  @override
  String get reportsFrom => 'Da';

  @override
  String get reportsTo => 'A';

  @override
  String get reportsRun => 'Ricevi rapporto';

  @override
  String get reportsColState => 'Stato';

  @override
  String get reportsColInvoices => 'Fatture';

  @override
  String get reportsColSales => 'Vendite';

  @override
  String get reportsColStateTax => 'Imposta statale';

  @override
  String get reportsColLocalTax => 'Tassa di soggiorno';

  @override
  String get reportsColTotalTax => 'Imposta totale';

  @override
  String get reportsEmpty => 'Nessun dato per questo periodo.';

  @override
  String get settingsTitle => 'Impostazioni aziendali';

  @override
  String get settingsNote =>
      'Scegli gli stati in cui devi riscuotere l\'\'imposta sulle vendite.';

  @override
  String get settingsFieldName => 'Ragione sociale';

  @override
  String get settingsFieldState => 'Stato di origine (2 lettere)';

  @override
  String get settingsFieldNexus =>
      'Stati fiscali sulle vendite (separati da virgole)';

  @override
  String settingsSaved(String name, String nexus, String state) {
    return 'Salvato: $name · $state · stati IVA: $nexus';
  }

  @override
  String get invoiceFormProductOptional => 'Prodotto (facoltativo)';

  @override
  String get invoiceFormSaving => 'Salvataggio…';

  @override
  String mobilePaymentRecorded(String amount, String number) {
    return '$number: $amount raccolti';
  }

  @override
  String mobileLoadFailed(String error) {
    return 'Impossibile caricare: $error';
  }

  @override
  String mobileInvoiceSubtitle(String date, String state, String tax) {
    return '$date · $state · imposta $tax';
  }

  @override
  String get dashboardPanelReceivables => 'Crediti';

  @override
  String get dashboardPanelTax => 'Imposta sulle vendite';

  @override
  String get dashboardGaugeCollected => 'Raccolti';

  @override
  String get dashboardGaugeOverdue => 'Overdue';

  @override
  String get dashboardStatUnpaid => 'Saldo non pagato';

  @override
  String get dashboardStatOverdue => 'Saldo scaduto';

  @override
  String get dashboardStatInvoices => 'Fatture emesse';

  @override
  String get dashboardStatTax => 'Imposta sulle fatture emesse';

  @override
  String get dashboardPanelCollections => 'Incassi previsti';

  @override
  String get dashboardPanelMonthly => 'Fatturato vs incassato';

  @override
  String get dashboardPanelTaxStates => 'Imposta sulle vendite per stato';

  @override
  String get dashboardKpiOverdue => 'Overdue';

  @override
  String get dashboardKpiCollected => 'Raccolti';

  @override
  String get dashboardKpiUnpaid => 'Non pagato';

  @override
  String get dashboardChartWeekTitle =>
      'Le prossime 12 settimane, entro la data di scadenza';

  @override
  String get dashboardChartOverdueBucket => 'Overdue';

  @override
  String get dashboardLegendInvoiced => 'Fatturato';

  @override
  String get dashboardLegendCollected => 'Raccolti';

  @override
  String get dashboardLegendExpected => 'Previsto';

  @override
  String get dashboardNoData => 'Ancora nessun dato.';

  @override
  String get dashboardStateUnknown => 'Nessuno stato';

  @override
  String get settingsAccountTitle => 'Conto';

  @override
  String get settingsAccountNote =>
      'Profilo dell\'\'area di lavoro per questo account. L\'\'accesso non è ancora connesso.';

  @override
  String get settingsBusinessTitle => 'Dettagli aziendali';

  @override
  String get notificationsTitle => 'Notifiche';

  @override
  String get notificationsOpen => 'Apri notifiche';

  @override
  String get notificationsEmpty => 'Nessuna fattura scaduta.';

  @override
  String notificationsOverdue(String amount, String number) {
    return '$number è in ritardo: $amount scaduto';
  }

  @override
  String get navStockGroup => 'Azione';

  @override
  String get navWarehouses => 'Magazzini';

  @override
  String get navTransfers => 'Trasferimenti';

  @override
  String get navDeliveriesOut => 'Consegne in uscita';

  @override
  String get navDeliveriesIn => 'Consegne in arrivo';

  @override
  String get navPriceLists => 'Listini prezzi';

  @override
  String get navMovements => 'Cronologia delle azioni';

  @override
  String get navStockReport => 'Rapporto di borsa';

  @override
  String get stockProductsTitle => 'Prodotti e servizi';

  @override
  String get stockWarehousesTitle => 'Magazzini';

  @override
  String get stockTransfersTitle => 'Trasferimenti di magazzino';

  @override
  String get stockDeliveriesOutTitle => 'Bolle di consegna in uscita';

  @override
  String get stockDeliveriesInTitle => 'Bolle di consegna in arrivo';

  @override
  String get stockPriceListsTitle => 'Listini prezzi';

  @override
  String get stockHistoryTitle => 'Cronologia delle azioni';

  @override
  String get stockReportTitle => 'Stock disponibile';

  @override
  String get stockHistoryEmpty => 'Ancora nessun movimento di borsa.';

  @override
  String get stockFieldSku => 'SKU';

  @override
  String get stockFieldBarcode => 'Codice a barre';

  @override
  String get stockFieldCategory => 'Categoria';

  @override
  String get stockFieldUnit => 'Unità di misura';

  @override
  String get stockFieldPurchasePrice => 'Prezzo di acquisto';

  @override
  String get stockFieldTrack => 'Traccia le scorte';

  @override
  String get stockFieldOpeningStock => 'Apertura azioni';

  @override
  String get stockFieldOpeningWarehouse => 'Apertura magazzino scorte';

  @override
  String get stockFieldCritical => 'Livello critico delle scorte';

  @override
  String get stockFieldCriticalAlert =>
      'Avvisa quando le scorte sono in esaurimento';

  @override
  String get stockChooseWarehouse => 'Scegli magazzino';

  @override
  String get stockChooseCustomer => 'Scegli cliente';

  @override
  String get stockChooseProduct => 'Scegli il prodotto';

  @override
  String get stockAddWarehouse => 'Aggiungi magazzino';

  @override
  String get stockFieldWarehouseName => 'Nome del magazzino';

  @override
  String get stockFieldAddress => 'Address';

  @override
  String get stockFieldState => 'Stato';

  @override
  String get stockFieldFromWarehouse => 'Dal magazzino';

  @override
  String get stockFieldToWarehouse => 'Al magazzino';

  @override
  String get stockFieldDeliveredBy => 'Consegnato da';

  @override
  String get stockFieldReceivedBy => 'Ricevuto da';

  @override
  String get stockFieldIssueDate => 'Date';

  @override
  String get stockCreateTransfer => 'Crea trasferimento';

  @override
  String get stockFieldShipFrom => 'Spedizione dal magazzino';

  @override
  String get stockFieldReceiveInto => 'Ricevi in magazzino';

  @override
  String get stockFieldCustomer => 'Cliente';

  @override
  String get stockFieldCounterpartyOut => 'Nome cliente';

  @override
  String get stockFieldCounterpartyIn => 'Nome del fornitore';

  @override
  String get stockFieldTitle => 'Titolo';

  @override
  String get stockFieldShipAddress => 'Indirizzo di spedizione';

  @override
  String get stockFieldCity => 'City';

  @override
  String get stockFieldZip => 'CAP';

  @override
  String get stockFieldDeliveryMethod => 'Metodo di spedizione';

  @override
  String get stockMethodCarrier => 'Portatore';

  @override
  String get stockMethodCourier => 'Corriere';

  @override
  String get stockFieldDriver => 'Nome del conducente';

  @override
  String get stockFieldVehiclePlate => 'Targa del veicolo';

  @override
  String get stockCreateDeliveryOut => 'Crea nota di consegna in uscita';

  @override
  String get stockCreateDeliveryIn => 'Crea una bolla di consegna in entrata';

  @override
  String get stockFieldListName => 'Nome listino prezzi';

  @override
  String get stockFieldScope => 'Lo sconto si applica a';

  @override
  String get stockScopeAll => 'Tutti i prodotti';

  @override
  String get stockScopeCategory => 'Una categoria';

  @override
  String get stockScopeSelected => 'Prodotti selezionati';

  @override
  String get stockFieldBulkDiscount => 'Sconto %';

  @override
  String get stockColSelect => 'Seleziona';

  @override
  String get stockColDiscount => 'Sconto %';

  @override
  String get stockColNewPrice => 'Nuovo prezzo';

  @override
  String get stockCreatePriceList => 'Crea listino prezzi';

  @override
  String get stockColProduct => 'Prodotto';

  @override
  String get stockColQuantity => 'Quantità';

  @override
  String get stockAddLine => 'Aggiungi riga';

  @override
  String get stockColNumber => 'Numero';

  @override
  String get stockColDate => 'Date';

  @override
  String get stockColFrom => 'Da';

  @override
  String get stockColTo => 'A';

  @override
  String get stockColMovement => 'Movimento';

  @override
  String get stockColWarehouse => 'Magazzino';

  @override
  String get stockColCounterparty => 'Cliente/fornitore';

  @override
  String get stockColSku => 'SKU';

  @override
  String get stockColProductCode => 'Prodotto';

  @override
  String get stockColOnHand => 'A portata di mano';

  @override
  String get stockColCostValue => 'Valore di costo';

  @override
  String get stockColSaleValue => 'Valore di vendita';

  @override
  String get stockColProfit => 'Profitto potenziale';

  @override
  String get stockTotalSaleValue => 'Valore di vendita stimato';

  @override
  String get stockTotalCostValue => 'Valore di costo stimato';

  @override
  String get stockTotalProfit => 'Profitto potenziale';

  @override
  String get stockUnitEach => 'Ciascuno';

  @override
  String get stockUnitBox => 'Riquadro';

  @override
  String get stockUnitPair => 'Accoppiamento';

  @override
  String get stockUnitPound => 'Sterlina';

  @override
  String get stockUnitKilogram => 'Chilogrammo';

  @override
  String get stockUnitLiter => 'Litri';

  @override
  String get stockUnitHour => 'Ora';

  @override
  String get stockTypeOpening => 'Apertura azioni';

  @override
  String get stockTypeDeliveryOut => 'Consegna in uscita';

  @override
  String get stockTypeDeliveryIn => 'Consegna in arrivo';

  @override
  String get stockTypeTransferOut => 'Trasferimento in uscita';

  @override
  String get stockTypeTransferIn => 'Trasferimento';

  @override
  String get navCash => 'Contanti e banche';

  @override
  String get navTemplates => 'Modelli';

  @override
  String get cashTitle => 'Contanti e banche';

  @override
  String get cashReportTitle => 'Contanti/rapporto bancario';

  @override
  String get cashAccountsTitle => 'Conti';

  @override
  String get cashPeriodDay => 'Giorno';

  @override
  String get cashPeriodWeek => 'Settimana';

  @override
  String get cashPeriodMonth => 'Mese';

  @override
  String get cashPeriodYear => 'Anno';

  @override
  String get cashTotalInflow => 'Incassi totali';

  @override
  String get cashTotalBalance => 'Saldo totale';

  @override
  String get cashColName => 'Conto';

  @override
  String get cashColType => 'Digita';

  @override
  String get cashColInflow => 'Incassa';

  @override
  String get cashColBalance => 'Equilibrio';

  @override
  String get cashReportEmpty => 'Ancora nessun account.';

  @override
  String get cashTypeCash => 'Contanti';

  @override
  String get cashTypeBank => 'Banca';

  @override
  String get cashFieldName => 'Nome account';

  @override
  String get cashFieldType => 'Digita';

  @override
  String get cashFieldCurrency => 'Valuta';

  @override
  String get cashFieldOpeningBalance => 'Saldo iniziale';

  @override
  String get cashFieldOpeningDate => 'Data di apertura';

  @override
  String get cashAdd => 'Salva account';

  @override
  String get cashColCurrency => 'Valuta';

  @override
  String get cashColOpening => 'Saldo iniziale';

  @override
  String get cashColOpeningDate => 'Data di apertura';

  @override
  String get cashColActive => 'Attivo';

  @override
  String get cashDeactivate => 'Disattiva';

  @override
  String get cashActivate => 'Attiva';

  @override
  String get cashEmpty => 'Ancora nessun account.';

  @override
  String get templatesTitle => 'Modelli di documenti';

  @override
  String get templatesTypeInvoice => 'Modelli di fattura';

  @override
  String get templatesTypeQuote => 'Modelli di preventivo';

  @override
  String get templatesFieldName => 'Nome del modello';

  @override
  String get templatesFieldTitle => 'Titolo del documento';

  @override
  String get templatesFieldHeader => 'Nota di intestazione';

  @override
  String get templatesFieldFooter => 'Nota a piè di pagina';

  @override
  String get templatesFieldTaxBreakdown => 'Mostra la ripartizione fiscale';

  @override
  String get templatesFieldDefault => 'Imposta come predefinito';

  @override
  String get templatesAdd => 'Salva modello';

  @override
  String get templatesColName => 'Modello';

  @override
  String get templatesColTitle => 'Titolo';

  @override
  String get templatesColFooter => 'Nota a piè di pagina';

  @override
  String get templatesColTaxBreakdown => 'Ripartizione fiscale';

  @override
  String get templatesColDefault => 'Predefinito';

  @override
  String get templatesDefaultBadge => 'Predefinito';

  @override
  String get templatesMakeDefault => 'Rendi predefinito';

  @override
  String get templatesEmpty => 'Ancora nessun modello.';

  @override
  String get navQuotes => 'Citazioni';

  @override
  String get quotesTitle => 'Citazioni';

  @override
  String get quotesNew => 'Nuova citazione';

  @override
  String get quotesFormTitle => 'Nuova citazione';

  @override
  String get quotesEmpty => 'Ancora nessuna virgoletta.';

  @override
  String get quotesColNumber => 'Citazione';

  @override
  String get quotesColCustomer => 'Cliente';

  @override
  String get quotesColDate => 'Date';

  @override
  String get quotesColStatus => 'Stato';

  @override
  String get quotesColTotal => 'Totale';

  @override
  String get quotesColProduct => 'Prodotto';

  @override
  String get quotesColDescription => 'Descrizione';

  @override
  String get quotesColQty => 'Qtà';

  @override
  String get quotesColUnitPrice => 'Prezzo unitario';

  @override
  String get quotesColTaxable => 'Imponibile';

  @override
  String get quotesStatusDraft => 'Bozza';

  @override
  String get quotesStatusSent => 'Inviato';

  @override
  String get quotesStatusAccepted => 'Accettato';

  @override
  String get quotesStatusRejected => 'Rifiutato';

  @override
  String get quotesStatusConverted => 'Convertito in fattura';

  @override
  String get quotesSend => 'Invia';

  @override
  String get quotesAccept => 'Accetta';

  @override
  String get quotesReject => 'Rifiuta';

  @override
  String get quotesConvert => 'Converti in fattura';

  @override
  String get quotesConvertedNote => 'Fatturato';

  @override
  String get quotesFieldCustomer => 'Cliente';

  @override
  String get quotesFieldTitle => 'Citare il titolo';

  @override
  String get quotesFieldIssueDate => 'Data di emissione';

  @override
  String get quotesFieldValidUntil => 'Valido fino al';

  @override
  String get quotesFieldConditions => 'Condizioni';

  @override
  String get quotesAddLine => 'Aggiungi riga';

  @override
  String get quotesTotalEstimate => 'Totale stimato';

  @override
  String get quotesSave => 'Salva preventivo';

  @override
  String get quotesConvertedMsg => 'Convertito in fattura';

  @override
  String get navSalesReport => 'Rapporto sulle vendite';

  @override
  String get navCollectionsReport => 'Rapporto sulle collezioni';

  @override
  String get navIncomeReport => 'Entrate e uscite';

  @override
  String get salesReportTitle => 'Rapporto sulle vendite';

  @override
  String get salesReportWithTax => 'Tasse incluse';

  @override
  String get salesReportWithoutTax => 'Tasse escluse';

  @override
  String get salesReportColAmount => 'Importo';

  @override
  String get salesReportEmpty => 'Nessuna fattura in questo periodo.';

  @override
  String get salesReportTotal => 'Totale';

  @override
  String get collectionsTitle => 'Rapporto sulle collezioni';

  @override
  String get collectionsUnplanned => 'Non pianificato';

  @override
  String get collectionsOverdue => 'Overdue';

  @override
  String get collectionsCollected => 'Raccolti nel periodo';

  @override
  String get collectionsAvgOverdue => 'Media in ritardo';

  @override
  String get collectionsDays => 'giorni';

  @override
  String get collectionsColBucket => 'Secchio';

  @override
  String get collectionsColCount => 'Fatture';

  @override
  String get collectionsColAmount => 'Saldo aperto';

  @override
  String get collectionsBucketUnplanned =>
      'Non pianificato (nessuna data di scadenza)';

  @override
  String get collectionsBucketCurrent => 'Corrente';

  @override
  String get collectionsBucketDays130 => '1–30 giorni di ritardo';

  @override
  String get collectionsBucketDays3160 => '31–60 giorni di ritardo';

  @override
  String get collectionsBucketDays6190 => '61–90 giorni di ritardo';

  @override
  String get collectionsBucketDays91120 => '91–120 giorni di ritardo';

  @override
  String get collectionsBucketDays120Plus => '120+ giorni di ritardo';

  @override
  String get incomeReportTitle => 'Resoconto entrate e uscite';

  @override
  String get incomeReportIncome => 'Reddito (fatturato)';

  @override
  String get incomeReportCollected => 'Raccolti';

  @override
  String get incomeReportExpenses => 'Spese';

  @override
  String get incomeReportNoExpenseModule =>
      'Il monitoraggio delle spese non è ancora disponibile, quindi le spese non sono incluse.';

  @override
  String get navReportsHub => 'Rapporti';

  @override
  String get navGroupSales => 'Vendite';

  @override
  String get navGroupFinance => 'Finanza';

  @override
  String get navGroupStock => 'Azione';

  @override
  String get loginTitle => 'Accedi';

  @override
  String get loginSubtitle =>
      'Utilizza il tuo account della piattaforma Ayanlab.';

  @override
  String get loginEmail => 'E-mail';

  @override
  String get loginPassword => 'Parola d\'\'ordine';

  @override
  String get loginSubmit => 'Accedi';

  @override
  String get loginSigningIn => 'Accesso…';

  @override
  String get loginFailed => 'E-mail o password non valide.';

  @override
  String get loginLoadingPermissions => 'Caricamento del tuo accesso…';

  @override
  String get navLogout => 'Esci';

  @override
  String get authCreateAccount => 'Crea un account';

  @override
  String get authHaveAccount => 'Hai già un account? Accedi';

  @override
  String get authForgotPassword => 'Password dimenticata?';

  @override
  String get authForgotUsername => 'Hai dimenticato il nome utente?';

  @override
  String get authSignupTitle => 'Crea il tuo account';

  @override
  String get authSignupSub =>
      'L\'\'amministratore assegna il tuo accesso dopo l\'\'iscrizione.';

  @override
  String get authFirstName => 'Nome';

  @override
  String get authLastName => 'Cognome';

  @override
  String get authPhone => 'Telefono cellulare (Stati Uniti)';

  @override
  String get authConfirmPassword => 'Conferma password';

  @override
  String get authPasswordShort => 'Utilizza almeno 8 caratteri.';

  @override
  String get authPasswordMismatch => 'Le password non corrispondono.';

  @override
  String get authSignupDone =>
      'Account creato. Controlla la tua email per confermarla, quindi accedi.';

  @override
  String get authForgotTitle => 'Reimposta la tua password';

  @override
  String get authForgotSub =>
      'Inserisci la tua email o il tuo cellulare. Se esiste un account, inviamo un collegamento di reimpostazione.';

  @override
  String get authSendLink => 'Invia link di ripristino';

  @override
  String get authSentGeneric =>
      'Se esiste un account, gli abbiamo inviato istruzioni. Apri il collegamento nella tua email o incolla il codice qui sotto.';

  @override
  String get authEmailOrPhone => 'E-mail o cellulare';

  @override
  String get authBackToLogin => 'Torna per accedere';

  @override
  String get authResetTitle => 'Scegli una nuova password';

  @override
  String get authResetSub =>
      'Incolla il codice dalla tua email e scegli una nuova password.';

  @override
  String get authResetToken => 'Reimposta codice';

  @override
  String get authNewPassword => 'Nuova password';

  @override
  String get authResetSubmit => 'Imposta nuova password';

  @override
  String get authResetDone =>
      'Password aggiornata. Accedi con la tua nuova password.';

  @override
  String get authUsernameTitle => 'Hai dimenticato il tuo nome utente?';

  @override
  String get authUsernameSub =>
      'Inserisci la tua email o il tuo cellulare. Inviamo la tua email di accesso all\'\'indirizzo registrato.';

  @override
  String get authUsernameSubmit => 'Invia nome utente';

  @override
  String get authUsernameSent =>
      'Se esiste un account, gli abbiamo inviato il nome utente.';

  @override
  String get authPendingAccess =>
      'Il tuo account non ha ancora accesso. Chiedi all\'\'amministratore della tua organizzazione di assegnare un ruolo.';
}
