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

  @override
  String get customersColCompany => 'Azienda';

  @override
  String get customersColTaxId => 'EIN/SSN';

  @override
  String get customersColCurrency => 'Valuta';

  @override
  String get quotesConvertUsdOnly =>
      'Per ora è possibile convertire solo le quotazioni in USD';

  @override
  String get quoteFormNamePlaceholder => 'ad es. Preventivo licenza annuale';

  @override
  String get quoteFormCustomer => 'Cliente';

  @override
  String get quoteFormCustomerPlaceholder =>
      'Digita almeno 3 lettere per cercare i clienti';

  @override
  String get quoteFormCustomerHint =>
      'Cerca per nome, azienda, email o codice fiscale.';

  @override
  String get quoteFormTypeMore => 'Digita almeno 3 lettere da cercare.';

  @override
  String get quoteFormNoMatch =>
      'Nessun cliente corrispondente trovato. Aggiungine uno nuovo dal pannello.';

  @override
  String get quoteFormAddNewCustomer => 'Aggiungi nuovo cliente';

  @override
  String get quoteFormChangeCustomer => 'Cambia';

  @override
  String get quoteFormTerms => 'Termini';

  @override
  String get quoteFormTermSameDay => 'Stesso giorno';

  @override
  String quoteFormTermDays(String days) {
    return 'Netto $days';
  }

  @override
  String get quoteFormCurrency => 'Valuta';

  @override
  String get quoteFormChangeCurrency => 'Cambia valuta';

  @override
  String quoteFormExchangeRate(String code) {
    return 'Tasso di cambio (USD per 1 $code)';
  }

  @override
  String get quoteFormNeedRate =>
      'Inserisci un tasso di cambio per questa valuta.';

  @override
  String get quoteFormConditionsPlaceholder =>
      'Periodo di validità, termini di pagamento e altre note per il cliente.';

  @override
  String get quoteFormColAmount => 'Importo';

  @override
  String get quoteFormSubtotal => 'Subtotale';

  @override
  String get quoteFormTaxNote =>
      'Imposta sulle vendite (calcolata sul risparmio)';

  @override
  String get quoteFormUsdEquivalent => 'equivalente in USD';

  @override
  String get customerDrawerTitle => 'Aggiungi informazioni sul cliente';

  @override
  String get customerDrawerType => 'Digita';

  @override
  String get customerDrawerTypeBusiness => 'Business';

  @override
  String get customerDrawerTypeIndividual => 'Individuale';

  @override
  String get customerDrawerTypeBusinessNote =>
      'Include LLC, società, partnership e tutte le altre società.';

  @override
  String get customerDrawerTypeIndividualNote =>
      'Una persona che agisce in nome proprio.';

  @override
  String get customerDrawerTaxIdEin => 'EIN';

  @override
  String get customerDrawerTaxIdSsn => 'SSN';

  @override
  String get customerDrawerTaxIdInvalid => 'Inserisci 9 cifre.';

  @override
  String get customerDrawerCompanyName => 'Nome dell\'\'azienda';

  @override
  String get customerDrawerShortName => 'Nome visualizzato';

  @override
  String get customerDrawerFullName => 'Nome completo';

  @override
  String get customerDrawerPhone => 'Telefono';

  @override
  String get customerDrawerEmail => 'E-mail';

  @override
  String get customerDrawerAddress => 'Address';

  @override
  String get customerDrawerForeignAddress =>
      'L\'\'indirizzo è fuori dagli Stati Uniti';

  @override
  String get customerDrawerZip => 'CAP';

  @override
  String get customerDrawerCity => 'City';

  @override
  String get customerDrawerStateCounty => 'Stato, contea';

  @override
  String get customerDrawerState => 'Stato';

  @override
  String get customerDrawerCounty => 'Contea';

  @override
  String get customerDrawerExemption =>
      'Certificato di esenzione dall\'\'imposta sulle vendite';

  @override
  String get customerDrawerCurrency => 'Valuta';

  @override
  String get customerDrawerRateType => 'Tasso di cambio';

  @override
  String get customerDrawerRateBuy => 'Acquista';

  @override
  String get customerDrawerRateSell => 'Vendi';

  @override
  String get customerDrawerOk => 'OK';

  @override
  String get commonLoading => 'Caricamento…';

  @override
  String get navTransferApprovals => 'Trasferisci approvazioni';

  @override
  String get whTitle => 'Magazzini';

  @override
  String get whAdd => 'Aggiungi magazzino';

  @override
  String get whSearch => 'Cerca per nome o indirizzo';

  @override
  String get whColName => 'Magazzino';

  @override
  String get whColAddress => 'Address';

  @override
  String get whColProducts => 'Prodotti';

  @override
  String get whColUnits => 'Unità in magazzino';

  @override
  String get whColValue => 'Valore di vendita (IVA esclusa)';

  @override
  String get whEmpty => 'Ancora nessun magazzino.';

  @override
  String get whNoMatch => 'Nessun magazzino corrisponde alla tua ricerca.';

  @override
  String get whDefaultBadge => 'Predefinito';

  @override
  String get whInactiveBadge => 'Inattivo';

  @override
  String get whNewTitle => 'Nuovo magazzino';

  @override
  String get whEditTitle => 'Modifica magazzino';

  @override
  String get whEdit => 'Modifica';

  @override
  String get whBack => 'Back';

  @override
  String get whCancel => 'Annulla';

  @override
  String get whSave => 'Salva';

  @override
  String get whSectionInfo => 'Magazzino';

  @override
  String get whFieldName => 'Nome ufficiale';

  @override
  String get whFieldDisplayName => 'Nome visualizzato';

  @override
  String get whFieldDisplayHint =>
      'Mostrato negli elenchi. Lascia vuoto per utilizzare il nome ufficiale.';

  @override
  String get whSectionAddress => 'Address';

  @override
  String get whSearchLabel => 'Indirizzo di ricerca (Google)';

  @override
  String get whSearchPlaceholder =>
      'Inizia a digitare un indirizzo stradale...';

  @override
  String get whSearchHint =>
      'Digita almeno 3 caratteri. Scegli un risultato per riempire i campi dell\'\'indirizzo.';

  @override
  String get whFieldAddress1 => 'Riga indirizzo 1';

  @override
  String get whFieldAddress2 => 'Riga indirizzo 2';

  @override
  String get whFieldAddress2Hint => 'Camera, piano, suite, ecc.';

  @override
  String get whFieldCity => 'City';

  @override
  String get whFieldState => 'Stato';

  @override
  String get whFieldZip => 'CAP';

  @override
  String get whSectionMore => 'Dettagli magazzino';

  @override
  String get whFieldDescription => 'Descrizione';

  @override
  String get whFieldDefault =>
      'Magazzino predefinito (utilizzato quando una transazione non ha magazzino)';

  @override
  String get whFieldActive => 'Attivo';

  @override
  String get whAddressHeading => 'Address';

  @override
  String get whNoAddress => 'Nessun indirizzo in archivio.';

  @override
  String get whTabProducts => 'Prodotti';

  @override
  String get whTabHistory => 'Cronologia delle azioni';

  @override
  String get whColProduct => 'Nome del prodotto';

  @override
  String get whColOnHand => 'Quantità in stock';

  @override
  String get whColCost => 'Acquisto (IVA esclusa)';

  @override
  String get whColSale => 'Vendita (IVA esclusa)';

  @override
  String get whProductsEmpty => 'Non ci sono prodotti in questo magazzino.';

  @override
  String get whColDate => 'Date';

  @override
  String get whColMovement => 'Movimento';

  @override
  String get whColQuantity => 'Quantità';

  @override
  String get whColReference => 'Riferimento';

  @override
  String get whHistoryEmpty => 'Ancora nessun movimento di borsa.';

  @override
  String get trNew => 'Nuovo trasferimento';

  @override
  String get trNewTitle => 'Nuovo trasferimento magazzino';

  @override
  String get trEditTitle => 'Modifica trasferimento magazzino';

  @override
  String get trBack => 'Back';

  @override
  String get trEdit => 'Modifica';

  @override
  String get trPrint => 'Stampa';

  @override
  String get trSaveNew => 'Salva trasferimento';

  @override
  String get trSaveEdit => 'Salva modifiche';

  @override
  String get trApprovalsTitle => 'Trasferisci approvazioni';

  @override
  String get trFilterLabel => 'Filtra trasferimenti in base allo stato';

  @override
  String get trFilterAll => 'Tutti';

  @override
  String get trEmpty => 'Nessun trasferimento corrisponde a questo filtro.';

  @override
  String get trColTitle => 'Titolo';

  @override
  String get trColStatus => 'Stato';

  @override
  String get trFieldTitle => 'Trasferisci nome';

  @override
  String get trFieldIssueDate => 'Creato il';

  @override
  String get trFieldShipAt => 'Spedito alle';

  @override
  String get trStatusInProgress => 'In corso';

  @override
  String get trStatusChangesRequested => 'Modifiche richieste';

  @override
  String get trStatusApproved => 'Approvato';

  @override
  String get trStatusCompleted => 'Completato';

  @override
  String get trStatusRejected => 'Rifiutato';

  @override
  String get trApprove => 'Approva';

  @override
  String get trRequestChanges => 'Richiedi modifiche';

  @override
  String get trReject => 'Rifiuta';

  @override
  String get trComplete => 'Segna come spedito (completato)';

  @override
  String get trCompleteHint =>
      'Approvato. Quando le merci hanno lasciato il magazzino di origine, contrassegnare il trasferimento come completato per aggiornare lo stock.';

  @override
  String get trNoteLabel => 'Nota (richiesto per modifiche o rifiuto)';

  @override
  String get trNoteRequiredChanges => 'Descrivi cosa deve essere corretto.';

  @override
  String get trNoteRequiredReject => 'Motivare il rifiuto del trasferimento.';

  @override
  String get trLastNote => 'Ultima nota';

  @override
  String get trResubmitHint =>
      'Modifica e salva il trasferimento per inviarlo nuovamente per l\'\'approvazione.';

  @override
  String get trEventsHeading => 'Storia';

  @override
  String get trEventCreated => 'Creato';

  @override
  String get trEventUpdated => 'Modificato';

  @override
  String get trEventResubmitted => 'Riavviato per l\'\'approvazione';

  @override
  String get trEventApproved => 'Approvato';

  @override
  String get trEventChangesRequested => 'Modifiche richieste';

  @override
  String get trEventRejected => 'Rifiutato';

  @override
  String get trEventCompleted => 'Completato (stock spostato)';

  @override
  String get trSlipTitle => 'Distinta di trasferimento magazzino';

  @override
  String get trApprovedBy => 'Approvato il';

  @override
  String get navDeliveryApprovals => 'Approvazioni di consegna';

  @override
  String get whFieldCode => 'Codice magazzino';

  @override
  String get whFieldCodeHint =>
      'Codice univoco breve, ad esempio WH-001. Lascia vuoto per generarne uno.';

  @override
  String get whFieldType => 'Tipo di magazzino';

  @override
  String get whFieldContactName => 'Persona da contattare';

  @override
  String get whFieldContactPhone => 'Contatta il telefono';

  @override
  String get whFieldNegative =>
      'Consenti allo stock di diventare negativo (le spedizioni non vengono bloccate)';

  @override
  String get whNegativeAllowed => 'Azione negativa consentita';

  @override
  String get whTypeOwn => 'Magazzino proprio';

  @override
  String get whTypeWarehouseOnly => 'Solo magazzino';

  @override
  String get whTypeThirdParty => 'Di terze parti (3PL)';

  @override
  String get whTypeTransit => 'Transito/spedizione';

  @override
  String get dlApprovalsTitle => 'Approvazioni delle bolle di consegna';

  @override
  String get dlNewOut => 'Nuova bolla di consegna in uscita';

  @override
  String get dlNewIn => 'Nuova bolla di consegna in arrivo';

  @override
  String get dlColDirection => 'Direzione';

  @override
  String get dlDirOut => 'In uscita';

  @override
  String get dlDirIn => 'In arrivo';

  @override
  String get dlFormOut => 'Bolla di consegna in uscita';

  @override
  String get dlFormIn => 'Bolla di consegna in arrivo';

  @override
  String get dlSaveNew => 'Salva bolla di consegna';

  @override
  String get dlSaveEdit => 'Salva modifiche';

  @override
  String get dlCompletedHint =>
      'Completato. Sono stati registrati i movimenti delle scorte.';

  @override
  String get dlCompleteHintOut =>
      'Approvato. Quando la merce ha lasciato il magazzino, contrassegnare la nota completata per ridurre le scorte.';

  @override
  String get dlCompleteHintIn =>
      'Approvato. Quando la merce è arrivata, contrassegna la nota completata per aggiungere stock.';

  @override
  String get dlCompleteOut => 'Segna come spedito (completato)';

  @override
  String get dlCompleteIn => 'Segna come ricevuto (completato)';

  @override
  String get dlSlipTitle => 'Bolla di consegna';

  @override
  String get dlSignSender => 'Inviato da';

  @override
  String get dlSignReceiver => 'Ricevuto da';

  @override
  String get navGroupExpenses => 'Spese';

  @override
  String get navGroupCash => 'Contanti';

  @override
  String get navStockCount => 'Conteggio delle scorte';

  @override
  String get navExpenses => 'Spese';

  @override
  String get navSuppliers => 'Fornitori';

  @override
  String get navEmployees => 'Dipendenti';

  @override
  String get navExpenseReport => 'Resoconto spese';

  @override
  String get navPaymentReport => 'Rapporto sui pagamenti';

  @override
  String get navChecks => 'Controlli';

  @override
  String get navCashBankReport => 'Contanti e resoconto bancario';

  @override
  String get navCashFlow => 'Rapporto sul flusso di cassa';

  @override
  String get commonEdit => 'Modifica';

  @override
  String get supTitle => 'Fornitori';

  @override
  String get supSearch => 'Cerca nome, azienda o EIN';

  @override
  String get supEdit => 'Modifica fornitore';

  @override
  String get supNew => 'Nuovo fornitore';

  @override
  String get supName => 'Nome';

  @override
  String get supCompanyName => 'Nome dell\'\'azienda';

  @override
  String get supType => 'Digita';

  @override
  String get supTypeBusiness => 'Business';

  @override
  String get supTypeIndividual => 'Individuale';

  @override
  String get supEin => 'EIN';

  @override
  String get supSsn => 'SSN';

  @override
  String get supEmail => 'E-mail';

  @override
  String get supPhone => 'Telefono';

  @override
  String get supFax => 'Fax';

  @override
  String get supAddress => 'Address';

  @override
  String get supCity => 'City';

  @override
  String get supState => 'Stato';

  @override
  String get supZip => 'ZIP';

  @override
  String get supRouting => 'Numero di instradamento';

  @override
  String get supAccount => 'Numero di conto';

  @override
  String get supCurrency => 'Valuta';

  @override
  String get supPriceList => 'Listino prezzi';

  @override
  String get supPriceListBuy => 'Acquisto (ACQUISTA)';

  @override
  String get supPriceListSell => 'Vendita (VENDI)';

  @override
  String get supOpeningBalance => 'Saldo iniziale';

  @override
  String get supContacts => 'Contatti';

  @override
  String get supContactName => 'Nome del contatto';

  @override
  String get supAddContact => 'Aggiungi contatto';

  @override
  String get supEmpty => 'Ancora nessun fornitore.';

  @override
  String get empTitle => 'Dipendenti';

  @override
  String get empEdit => 'Modifica dipendente';

  @override
  String get empNew => 'Nuovo dipendente';

  @override
  String get empFullName => 'Nome completo';

  @override
  String get empEmail => 'E-mail';

  @override
  String get empSsn => 'SSN';

  @override
  String get empSsnHint => 'Vengono memorizzate solo le ultime 4 cifre.';

  @override
  String get empRouting => 'Numero di instradamento';

  @override
  String get empAccount => 'Numero di conto';

  @override
  String get empCategory => 'Categoria';

  @override
  String get empActive => 'Attivo';

  @override
  String get empInactive => 'inattivo';

  @override
  String get empEmpty => 'Ancora nessun dipendente.';

  @override
  String get expTitle => 'Spese';

  @override
  String get expNew => 'Nuova spesa';

  @override
  String get expEdit => 'Modifica spesa';

  @override
  String get expFilter => 'Filtra per stato del pagamento';

  @override
  String get expFilterAll => 'Tutti';

  @override
  String get expTitleField => 'Titolo';

  @override
  String get expSupplier => 'Fornitore';

  @override
  String get expEmployee => 'Dipendente (pagato di tasca propria)';

  @override
  String get expCategory => 'Categoria';

  @override
  String get expTags => 'Tag';

  @override
  String get expDate => 'Data di spesa';

  @override
  String get expDueDate => 'Data di scadenza';

  @override
  String get expTotalWithTax => 'Totale (tasse incluse)';

  @override
  String get expTaxRate => 'Aliquota imposta sulle vendite%';

  @override
  String expPreview(String subtotal, String tax) {
    return 'Subtotale $subtotal · Tasse $tax';
  }

  @override
  String get expPaymentStatus => 'Stato del pagamento';

  @override
  String get expPayAccount => 'Pagato dal conto';

  @override
  String get expPayMethod => 'Metodo';

  @override
  String get expPayDate => 'Data del pagamento';

  @override
  String get expPayAmount => 'Importo';

  @override
  String get expRecordPayment => 'Registra il pagamento';

  @override
  String get expNumber => 'No.';

  @override
  String get expPayee => 'Fornitore/dipendente';

  @override
  String get expStatus => 'Stato';

  @override
  String get expTotal => 'Totale';

  @override
  String get expOpen => 'Importo aperto';

  @override
  String get expSubtotal => 'Subtotale';

  @override
  String get expTax => 'Imposta sulle vendite';

  @override
  String get expPayments => 'Pagamenti';

  @override
  String get expNoPayments => 'Ancora nessun pagamento.';

  @override
  String get expEmpty => 'Nessuna spesa in questa visione.';

  @override
  String get expStatusUnpaid => 'Da pagare';

  @override
  String get expStatusPaid => 'Pagato';

  @override
  String get expStatusEmployeePaid => 'Pagato dal dipendente';

  @override
  String get chkTitle => 'Controlli';

  @override
  String get chkDirection => 'Direzione';

  @override
  String get chkDirReceived => 'Ricevuto';

  @override
  String get chkDirIssued => 'Rilasciato';

  @override
  String get chkNumber => 'Controlla n.';

  @override
  String get chkBank => 'Banca';

  @override
  String get chkFrom => 'Ricevuto da';

  @override
  String get chkTo => 'Rilasciato a';

  @override
  String get chkAmount => 'Importo';

  @override
  String get chkDueDate => 'Data di scadenza';

  @override
  String get chkAccount => 'Conto';

  @override
  String get chkAdd => 'Aggiungi controllo';

  @override
  String get chkStatus => 'Stato';

  @override
  String get chkActions => 'Azioni';

  @override
  String get chkClear => 'Cancella';

  @override
  String get chkBounce => 'Rimbalzato';

  @override
  String get chkChooseAccount =>
      'Scegli il conto in contanti su cui accreditare l\'\'assegno.';

  @override
  String get chkEmpty => 'Nessun controllo in questa visualizzazione.';

  @override
  String get chkStatusPending => 'In sospeso';

  @override
  String get chkStatusCleared => 'Cancellato';

  @override
  String get chkStatusBounced => 'Rimbalzato';

  @override
  String get cashMovementsTitle => 'Movimenti di contante manuali';

  @override
  String get cashAccount => 'Conto';

  @override
  String get cashDirection => 'Direzione';

  @override
  String get cashDirIn => 'In';

  @override
  String get cashDirOut => 'Fuori';

  @override
  String get cashAmount => 'Importo';

  @override
  String get cashDate => 'Date';

  @override
  String get cashDescription => 'Descrizione';

  @override
  String get cashAddMovement => 'Aggiungi movimento';

  @override
  String get cashNoMovements => 'Nessun movimento per questo conto.';

  @override
  String get rptExpenseTitle => 'Resoconto spese';

  @override
  String get rptPaymentTitle => 'Rapporto sui pagamenti';

  @override
  String get rptCashBankTitle => 'Contanti e resoconto bancario';

  @override
  String get rptCashFlowTitle => 'Previsione del flusso di cassa';

  @override
  String get rptCashFlowMode => 'Periodo di previsione';

  @override
  String get rptCategory => 'Categoria';

  @override
  String get rptCount => 'Conta';

  @override
  String get rptPaid => 'Pagato';

  @override
  String get rptOpen => 'Open';

  @override
  String get rptTotal => 'Totale';

  @override
  String get rptTotalPaid => 'Totale pagato';

  @override
  String get rptMethod => 'Metodo';

  @override
  String get rptInflow => 'Afflusso';

  @override
  String get rptOutflow => 'Deflusso';

  @override
  String get rptNet => 'Netto';

  @override
  String get rptEmpty => 'Nessun dato per questo periodo.';

  @override
  String get rptTodayBalance => 'Saldo oggi';

  @override
  String get rptOverdueReceipts => 'Ricevute scadute';

  @override
  String get rptOverduePayments => 'Pagamenti scaduti';

  @override
  String get rptTwelveWeeks => '12 settimane';

  @override
  String get rptTwelveMonths => '12 mesi';

  @override
  String get rptPeriod => 'Punto';

  @override
  String get rptReceipts => 'Ricevute';

  @override
  String get rptPayments => 'Pagamenti';

  @override
  String get rptClosing => 'Saldo finale';

  @override
  String get scTitle => 'Conteggio delle scorte';

  @override
  String get scWarehouse => 'Magazzino';

  @override
  String get scNote => 'Conta nota (facoltativo)';

  @override
  String get scSave => 'Conteggio salvato';

  @override
  String get scSystem => 'Qtà del sistema';

  @override
  String get scCounted => 'Qtà conteggiata';

  @override
  String get scDifference => 'Differenza';

  @override
  String get scEmpty => 'Nessun prodotto tracciabile.';

  @override
  String scSaved(String lines, String net) {
    return 'Conteggio salvato: $lines riga(e) rettificata, variazione netta $net.';
  }

  @override
  String get pdOpen => 'Dettagli';

  @override
  String get pdTabStock => 'Cronologia delle azioni';

  @override
  String get pdTabPrices => 'Cronologia dei prezzi';

  @override
  String get pdTabSales => 'Vendite';

  @override
  String get pdTabPurchases => 'Acquisti';

  @override
  String get pdWhen => 'Date';

  @override
  String get pdWarehouse => 'Magazzino';

  @override
  String get pdType => 'Digita';

  @override
  String get pdQuantity => 'Quantità';

  @override
  String get pdReference => 'Riferimento';

  @override
  String get pdBy => 'Di';

  @override
  String get pdInvoice => 'Fattura';

  @override
  String get pdUnitPrice => 'Prezzo unitario';

  @override
  String get pdAmount => 'Importo';

  @override
  String get pdDeliveryNote => 'Bolla di consegna';

  @override
  String get pdCounterparty => 'Controparte';

  @override
  String get pdEmpty => 'Ancora nessuna cronologia.';

  @override
  String get quoteFormUsdPerUnit => 'USD per 1 unità';

  @override
  String get authEmailInvalid =>
      'Inserisci un indirizzo e-mail valido, ad esempio nome@esempio.com.';

  @override
  String get authNameShort => 'Usa almeno 2 caratteri.';

  @override
  String get authPhoneInvalid =>
      'Inserisci un numero di cellulare statunitense valido di 10 cifre.';

  @override
  String get authPasswordRules =>
      'La password deve avere almeno 8 caratteri, con una lettera maiuscola, una minuscola e un numero.';

  @override
  String get authRuleLength => 'Almeno 8 caratteri';

  @override
  String get authRuleUpper => 'Una lettera maiuscola';

  @override
  String get authRuleLower => 'Una lettera minuscola';

  @override
  String get authRuleDigit => 'Un numero';

  @override
  String get authVerifyTitle => 'Verifica i tuoi dati di contatto';

  @override
  String get authVerifySub =>
      'Inviamo un codice a 6 cifre alla tua e-mail e al tuo cellulare. Inserisci ogni codice per continuare.';

  @override
  String get authVerifyEmailLabel => 'E-mail';

  @override
  String get authVerifySmsLabel => 'Cellulare';

  @override
  String get authVerifySendEmail => 'Invia codice via e-mail';

  @override
  String get authVerifySendSms => 'Invia codice via SMS';

  @override
  String get authVerifyResend => 'Invia un nuovo codice';

  @override
  String get authVerifyCode => 'Codice a 6 cifre';

  @override
  String get authVerifyConfirm => 'Verifica';

  @override
  String get authVerifySent => 'Codice inviato. Scade tra 10 minuti.';

  @override
  String get authVerifyNotDelivered =>
      'Al momento non è possibile inviare il codice. Riprova tra qualche minuto.';

  @override
  String get authVerifyWrongCode =>
      'Il codice è errato o scaduto. Richiedine uno nuovo.';

  @override
  String get authVerifyDone => 'Verificato';

  @override
  String get authVerifyContinue => 'Continua';

  @override
  String get authVerifyNeedBoth =>
      'Verifica e-mail e cellulare per continuare.';

  @override
  String get authEmailTaken =>
      'Questa e-mail ha già un account. Accedi invece.';

  @override
  String get authMobileTaken =>
      'Questo numero ha già un account. Accedi invece.';

  @override
  String get authCheckFailed =>
      'Impossibile verificare ora. Esci dal campo e riprova.';

  @override
  String get authRuleMatch => 'Le password coincidono';

  @override
  String get gsAgreeAccuracyText =>
      'Certifico che le informazioni aziendali che ho inserito sono accurate e che sono autorizzato ad agire per conto di questa organizzazione.';

  @override
  String get gsAgreeCommLink => 'Consenso alle comunicazioni elettroniche';

  @override
  String get gsAgreeCommText =>
      'Acconsento a ricevere email, messaggi di testo e avvisi in app da Ayanlab riguardo al mio account e alle mie dichiarazioni fiscali.';

  @override
  String get gsAgreeEsignLink => 'Consenso alla firma elettronica';

  @override
  String get gsAgreeEsignText =>
      'Acconsento a ricevere e firmare documenti in formato elettronico, come descritto nel Consenso E-Sign.';

  @override
  String get gsAgreementsSub =>
      'Leggi ogni documento e spuntalo per continuare. Il pulsante si attiva quando sono spuntati tutti e cinque.';

  @override
  String get gsAgreementsTitle => 'Ultimo passaggio';

  @override
  String get gsAgreePrivacyLink => 'Informativa sulla privacy';

  @override
  String get gsAgreePrivacyText =>
      'Ho letto l\'Informativa sulla privacy e acconsento al trattamento e alla condivisione dei miei dati personali come descritto.';

  @override
  String get gsAgreeTermsLink => 'Termini di servizio';

  @override
  String get gsAgreeTermsText => 'Ho letto e accetto i Termini di servizio.';

  @override
  String get gsBack => 'Indietro';

  @override
  String get gsCheckApproval => 'Organizzazione approvata';

  @override
  String get gsCheckCompany => 'Profilo aziendale salvato';

  @override
  String get gsCheckDocuments => 'Documenti obbligatori caricati';

  @override
  String get gsCheckEmail => 'Email verificata';

  @override
  String get gsCheckMobile => 'Cellulare verificato';

  @override
  String get gsCompanySub =>
      'Inserisci i dati legali dell\'attività così come appaiono nelle pratiche con IRS e stato.';

  @override
  String get gsCompanyTitle => 'Informazioni sull\'azienda';

  @override
  String get gsContinue => 'Continua';

  @override
  String get gsDocOptional => 'Facoltativo';

  @override
  String get gsDocRequired => 'Obbligatorio';

  @override
  String get gsDocsWebOnly =>
      'Per ora i documenti si caricano solo nell\'app web.';

  @override
  String get gsDocumentsNeedCompany => 'Salva prima i dati della tua azienda.';

  @override
  String get gsDocumentsSub =>
      'Carica i documenti obbligatori nell\'app web, poi invia l\'organizzazione per la revisione.';

  @override
  String get gsDocumentsTitle => 'Documenti e approvazione';

  @override
  String get gsEinLocked =>
      'L\'EIN non può essere modificato dopo l\'approvazione.';

  @override
  String get gsEntityCCorporation => 'Società C';

  @override
  String get gsEntityLLC => 'Società a responsabilità limitata (LLC)';

  @override
  String get gsEntityNonprofit => 'Organizzazione senza scopo di lucro';

  @override
  String get gsEntityPartnership => 'Società di persone';

  @override
  String get gsEntitySCorporation => 'Società S';

  @override
  String get gsEntitySoleProprietorship => 'Ditta individuale';

  @override
  String get gsErrEin => 'Inserisci un EIN di 9 cifre, ad esempio 12-3456789.';

  @override
  String get gsErrEmail => 'Inserisci un indirizzo email valido.';

  @override
  String gsErrLength(int min, int max) {
    return 'Inserisci da $min a $max caratteri.';
  }

  @override
  String get gsErrPercent => 'Inserisci un numero intero da 1 a 100.';

  @override
  String get gsErrPhone =>
      'Inserisci un numero di telefono USA valido a 10 cifre.';

  @override
  String get gsErrRequired => 'Questo campo è obbligatorio.';

  @override
  String get gsErrUrl => 'Inizia con http:// o https://';

  @override
  String get gsErrZip => 'Inserisci un CAP a 5 cifre o ZIP+4.';

  @override
  String get gsFAddress1 => 'Indirizzo';

  @override
  String get gsFAddress2 => 'Interno / unità (facoltativo)';

  @override
  String get gsFBusinessEmail => 'Email aziendale (facoltativa)';

  @override
  String get gsFCity => 'Città';

  @override
  String get gsFDba => 'Nome commerciale DBA (facoltativo)';

  @override
  String get gsFEin => 'EIN (numero di identificazione del datore di lavoro)';

  @override
  String get gsFEntityType => 'Tipo di entità';

  @override
  String get gsFIndustry => 'Settore (facoltativo)';

  @override
  String get gsFLegalName => 'Ragione sociale';

  @override
  String get gsFOwnerName => 'Nome completo';

  @override
  String get gsFOwnerPercent => 'Percentuale di proprietà';

  @override
  String get gsFOwnerTitle =>
      'Carica (ad esempio Owner, CEO o Managing Member)';

  @override
  String get gsFPhone => 'Telefono aziendale (USA)';

  @override
  String get gsFState => 'Stato';

  @override
  String get gsFStateFormed => 'Stato di costituzione';

  @override
  String get gsFWebsite => 'Sito web (facoltativo)';

  @override
  String get gsFZip => 'CAP';

  @override
  String get gsHomeOpening =>
      'Tutto è approvato. L\'area di lavoro si apre al prossimo avvio dell\'app.';

  @override
  String get gsHomeSub =>
      'Completa questi passaggi. Le altre pagine si apriranno quando saranno tutti completati.';

  @override
  String gsHomeTitle(String name) {
    return 'Benvenuto, $name';
  }

  @override
  String get gsHomeWaiting =>
      'La tua organizzazione è in attesa di approvazione. Avrai accesso appena verrà approvata.';

  @override
  String get gsLockedHint =>
      'Si apre quando email, cellulare e azienda sono verificati e approvati';

  @override
  String get gsNavCompany => 'Azienda';

  @override
  String get gsNavDocuments => 'Documenti e approvazione';

  @override
  String get gsNavHome => 'Operazioni iniziali';

  @override
  String get gsNavProfile => 'Profilo';

  @override
  String get gsNavVerifyEmail => 'Verifica email';

  @override
  String get gsNavVerifyMobile => 'Verifica cellulare';

  @override
  String get gsNo => 'No';

  @override
  String get gsOpen => 'Apri';

  @override
  String get gsProfileName => 'Nome';

  @override
  String get gsProfileOrg => 'Organizzazione';

  @override
  String get gsProfileSub => 'I dati del tuo account e lo stato di verifica.';

  @override
  String get gsProfileTitle => 'Profilo';

  @override
  String gsReviewStatus(String status) {
    return 'Stato della revisione: $status';
  }

  @override
  String get gsSaveContinue => 'Salva e continua';

  @override
  String get gsSectionAddress => 'Indirizzo dell\'attività';

  @override
  String get gsSectionContact => 'Contatto';

  @override
  String get gsSectionOwner => 'Titolare o firmatario';

  @override
  String get gsStepAgreements => '3. Accordi';

  @override
  String get gsStepCompany => '2. Azienda';

  @override
  String get gsSubmitReview => 'Invia per la revisione';

  @override
  String get gsVerifyEmailLabel => 'Email';

  @override
  String get gsVerifyEmailSub =>
      'Inserisci il codice a 6 cifre inviato alla tua email.';

  @override
  String get gsVerifyMobileLabel => 'Cellulare';

  @override
  String get gsVerifyMobileSub =>
      'Inserisci il codice a 6 cifre inviato al tuo cellulare.';

  @override
  String get gsYes => 'Sì';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get gsStepOrg => '1. Organizzazione';

  @override
  String get gsOrgTitle => 'Scegli la tua organizzazione';

  @override
  String get gsOrgSub =>
      'Unisciti a un\'azienda che usa già Ayanlab oppure crea una nuova organizzazione. Per unirsi serve l\'approvazione dell\'amministratore.';

  @override
  String get gsOrgJoinTitle => 'Unisciti a un\'organizzazione esistente';

  @override
  String get gsOrgSearchHint => 'Nome o codice dell\'organizzazione';

  @override
  String get gsOrgSearch => 'Cerca';

  @override
  String get gsOrgNone =>
      'Nessuna organizzazione approvata corrisponde alla ricerca.';

  @override
  String get gsOrgRequest => 'Richiedi di unirti';

  @override
  String get gsOrgCreateTitle => 'Crea una nuova organizzazione';

  @override
  String get gsOrgCreateSub =>
      'Diventerai amministratore dell\'organizzazione. Poi inserirai i dati dell\'azienda.';

  @override
  String get gsOrgCreateButton => 'Crea organizzazione';

  @override
  String gsJoinedPending(String name) {
    return 'La tua richiesta di unirti a $name è stata inviata. L\'accesso si apre quando un amministratore la approva.';
  }

  @override
  String get gsCompanyJoinedNote =>
      'Solo l\'amministratore della tua organizzazione può modificarne i dati aziendali.';

  @override
  String get gsCompanyEditSub =>
      'Aggiorna i dati legali della tua attività. Le modifiche vengono verificate secondo le regole della piattaforma.';

  @override
  String get gsSaveChanges => 'Salva modifiche';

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
