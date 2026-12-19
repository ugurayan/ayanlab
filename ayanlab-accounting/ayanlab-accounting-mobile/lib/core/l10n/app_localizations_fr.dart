// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Ayanlab Comptabilité';

  @override
  String get appTagline =>
      'Taxe de vente pour les petites entreprises américaines';

  @override
  String get commonLanguage => 'Language';

  @override
  String get commonUnexpectedError =>
      'Quelque chose s\'\'est mal passé. Veuillez réessayer.';

  @override
  String get commonSave => 'Sauvegarder';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonRemove => 'Remove';

  @override
  String get commonAdd => 'Ajouter';

  @override
  String get commonSelect => 'Select';

  @override
  String get commonYes => 'Oui';

  @override
  String get commonNo => 'Non';

  @override
  String get commonNone => '—';

  @override
  String get commonOnFile => 'Au dossier';

  @override
  String get navDashboard => 'Tableau de bord';

  @override
  String get navInvoices => 'Factures';

  @override
  String get navCustomers => 'Clients';

  @override
  String get navProducts => 'Produits';

  @override
  String get navReports => 'Taxe de vente';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get dashboardTitle => 'Tableau de bord';

  @override
  String get dashboardOpenReceivable => 'Créances ouvertes';

  @override
  String get dashboardOpenInvoices => 'Factures impayées';

  @override
  String get dashboardTaxCollected => 'Taxe collectée (toutes les factures)';

  @override
  String get statusDraft => 'Brouillon';

  @override
  String get statusSent => 'Sent';

  @override
  String get statusPartiallyPaid => 'Partiellement payé';

  @override
  String get statusPaid => 'Payé';

  @override
  String get statusVoid => 'Vide';

  @override
  String get invoicesTitle => 'Factures';

  @override
  String get invoicesNew => 'Nouvelle facture';

  @override
  String get invoicesColNumber => 'Non.';

  @override
  String get invoicesColDate => 'Date';

  @override
  String get invoicesColState => 'État';

  @override
  String get invoicesColStatus => 'Statut';

  @override
  String get invoicesColTax => 'Taxe';

  @override
  String get invoicesColTotal => 'Total';

  @override
  String get invoicesColBalance => 'Solde';

  @override
  String get invoicesEmpty => 'Pas encore de factures.';

  @override
  String get invoicesSend => 'Send';

  @override
  String get invoicesRecordPayment => 'Enregistrer le paiement';

  @override
  String get invoicesPaymentAmountPrompt => 'Montant du paiement';

  @override
  String get invoiceFormTitle => 'Nouvelle facture';

  @override
  String get invoiceFormCustomer => 'Client';

  @override
  String get invoiceFormIssueDate => 'Date de facture';

  @override
  String get invoiceFormColProduct => 'Produit';

  @override
  String get invoiceFormColDescription => 'Descriptif';

  @override
  String get invoiceFormColQty => 'Qté';

  @override
  String get invoiceFormColUnitPrice => 'Prix unitaire';

  @override
  String get invoiceFormColTaxable => 'Taxable';

  @override
  String get invoiceFormAddLine => 'Ajouter une ligne';

  @override
  String get invoiceFormRemoveLine => 'Remove';

  @override
  String get invoiceFormSubtotal => 'Sous-total';

  @override
  String get invoiceFormStateTax => 'Taxe d\'\'État';

  @override
  String get invoiceFormLocalTax => 'Taxe locale';

  @override
  String get invoiceFormTotal => 'Total';

  @override
  String get invoiceFormTaxHint =>
      'Sélectionnez un client pour calculer la taxe.';

  @override
  String get invoiceFormSaveDraft => 'Enregistrer comme brouillon';

  @override
  String get invoiceFormDiscard => 'Rejeter';

  @override
  String get customersTitle => 'Clients';

  @override
  String get customersAdd => 'Ajouter un client';

  @override
  String get customersFieldName => 'Nom';

  @override
  String get customersFieldEmail => 'E-mail';

  @override
  String get customersFieldShipState => 'État d\'\'expédition';

  @override
  String get customersFieldShipCity => 'Ville d\'\'expédition';

  @override
  String get customersFieldShipZip => 'Code postal';

  @override
  String get customersFieldExemption => 'Attestation d\'\'exonération';

  @override
  String get customersColName => 'Nom';

  @override
  String get customersColEmail => 'E-mail';

  @override
  String get customersColShipState => 'État d\'\'expédition';

  @override
  String get customersColExempt => 'Exempté';

  @override
  String get productsTitle => 'Produits';

  @override
  String get productsAdd => 'Ajouter un produit';

  @override
  String get productsFieldName => 'Nom';

  @override
  String get productsFieldUnitPrice => 'Prix unitaire';

  @override
  String get productsFieldTaxable => 'Taxable';

  @override
  String get productsColName => 'Nom';

  @override
  String get productsColUnitPrice => 'Prix unitaire';

  @override
  String get productsColTaxable => 'Taxable';

  @override
  String get reportsTitle => 'Rapport de taxe de vente';

  @override
  String get reportsFrom => 'From';

  @override
  String get reportsTo => 'To';

  @override
  String get reportsRun => 'Obtenir le rapport';

  @override
  String get reportsColState => 'État';

  @override
  String get reportsColInvoices => 'Factures';

  @override
  String get reportsColSales => 'Sales';

  @override
  String get reportsColStateTax => 'Taxe d\'\'État';

  @override
  String get reportsColLocalTax => 'Taxe locale';

  @override
  String get reportsColTotalTax => 'Taxe totale';

  @override
  String get reportsEmpty => 'Aucune donnée pour cette période.';

  @override
  String get settingsTitle => 'Paramètres professionnels';

  @override
  String get settingsNote =>
      'Choisissez les États dans lesquels vous devez percevoir la taxe de vente.';

  @override
  String get settingsFieldName => 'Nom de l\'\'entreprise';

  @override
  String get settingsFieldState => 'État d\'\'origine (2 lettres)';

  @override
  String get settingsFieldNexus =>
      'États de taxe de vente (séparés par des virgules)';

  @override
  String settingsSaved(String name, String nexus, String state) {
    return 'Enregistré : $name · $state · États de taxe de vente : $nexus';
  }

  @override
  String get invoiceFormProductOptional => 'Produit (facultatif)';

  @override
  String get invoiceFormSaving => 'Enregistrement…';

  @override
  String mobilePaymentRecorded(String amount, String number) {
    return '$number : $amount collecté';
  }

  @override
  String mobileLoadFailed(String error) {
    return 'Impossible de charger : $error';
  }

  @override
  String mobileInvoiceSubtitle(String date, String state, String tax) {
    return '$date · $state · taxe $tax';
  }

  @override
  String get dashboardPanelReceivables => 'Créances';

  @override
  String get dashboardPanelTax => 'Taxe de vente';

  @override
  String get dashboardGaugeCollected => 'Collecté';

  @override
  String get dashboardGaugeOverdue => 'Overdue';

  @override
  String get dashboardStatUnpaid => 'Solde impayé';

  @override
  String get dashboardStatOverdue => 'Solde en souffrance';

  @override
  String get dashboardStatInvoices => 'Factures émises';

  @override
  String get dashboardStatTax => 'Taxe sur les factures émises';

  @override
  String get dashboardPanelCollections => 'Collections attendues';

  @override
  String get dashboardPanelMonthly => 'Facturé vs encaissé';

  @override
  String get dashboardPanelTaxStates => 'Taxe de vente par état';

  @override
  String get dashboardKpiOverdue => 'Overdue';

  @override
  String get dashboardKpiCollected => 'Collecté';

  @override
  String get dashboardKpiUnpaid => 'Non payé';

  @override
  String get dashboardChartWeekTitle =>
      '12 prochaines semaines, par date d\'\'échéance';

  @override
  String get dashboardChartOverdueBucket => 'Overdue';

  @override
  String get dashboardLegendInvoiced => 'Facturé';

  @override
  String get dashboardLegendCollected => 'Collecté';

  @override
  String get dashboardLegendExpected => 'Attendu';

  @override
  String get dashboardNoData => 'Aucune donnée pour l\'\'instant.';

  @override
  String get dashboardStateUnknown => 'Aucun état';

  @override
  String get settingsAccountTitle => 'Compte';

  @override
  String get settingsAccountNote =>
      'Profil d\'\'espace de travail pour ce compte. La connexion n\'\'est pas encore connectée.';

  @override
  String get settingsBusinessTitle => 'Détails de l\'\'entreprise';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsOpen => 'Ouvrir les notifications';

  @override
  String get notificationsEmpty => 'Aucune facture en souffrance.';

  @override
  String notificationsOverdue(String amount, String number) {
    return '$number est en retard : $amount est dû';
  }

  @override
  String get navStockGroup => 'Stock';

  @override
  String get navWarehouses => 'Entrepôts';

  @override
  String get navTransfers => 'Transferts';

  @override
  String get navDeliveriesOut => 'Livraisons sortantes';

  @override
  String get navDeliveriesIn => 'Livraisons entrantes';

  @override
  String get navPriceLists => 'Listes de prix';

  @override
  String get navMovements => 'Historique des stocks';

  @override
  String get navStockReport => 'Rapport de stock';

  @override
  String get stockProductsTitle => 'Produits et services';

  @override
  String get stockWarehousesTitle => 'Entrepôts';

  @override
  String get stockTransfersTitle => 'Transferts d\'\'entrepôt';

  @override
  String get stockDeliveriesOutTitle => 'Bons de livraison sortants';

  @override
  String get stockDeliveriesInTitle => 'Bons de livraison entrants';

  @override
  String get stockPriceListsTitle => 'Listes de prix';

  @override
  String get stockHistoryTitle => 'Historique des stocks';

  @override
  String get stockReportTitle => 'Stock disponible';

  @override
  String get stockHistoryEmpty => 'Aucun mouvement de stock pour l\'\'instant.';

  @override
  String get stockFieldSku => 'SKU';

  @override
  String get stockFieldBarcode => 'Code à barres';

  @override
  String get stockFieldCategory => 'Category';

  @override
  String get stockFieldUnit => 'Unité de mesure';

  @override
  String get stockFieldPurchasePrice => 'Prix d\'\'achat';

  @override
  String get stockFieldTrack => 'Suivez les stocks';

  @override
  String get stockFieldOpeningStock => 'Stock d\'\'ouverture';

  @override
  String get stockFieldOpeningWarehouse =>
      'Ouverture de l\'\'entrepôt de stock';

  @override
  String get stockFieldCritical => 'Niveau de stock critique';

  @override
  String get stockFieldCriticalAlert => 'Alerte lorsque le stock est faible';

  @override
  String get stockChooseWarehouse => 'Choisissez l\'\'entrepôt';

  @override
  String get stockChooseCustomer => 'Choisissez le client';

  @override
  String get stockChooseProduct => 'Choisissez le produit';

  @override
  String get stockAddWarehouse => 'Ajouter un entrepôt';

  @override
  String get stockFieldWarehouseName => 'Nom de l\'\'entrepôt';

  @override
  String get stockFieldAddress => 'Adresse';

  @override
  String get stockFieldState => 'État';

  @override
  String get stockFieldFromWarehouse => 'Depuis l\'\'entrepôt';

  @override
  String get stockFieldToWarehouse => 'Vers l\'\'entrepôt';

  @override
  String get stockFieldDeliveredBy => 'Livré par';

  @override
  String get stockFieldReceivedBy => 'Reçu par';

  @override
  String get stockFieldIssueDate => 'Date';

  @override
  String get stockCreateTransfer => 'Créer un transfert';

  @override
  String get stockFieldShipFrom => 'Expédié depuis l\'\'entrepôt';

  @override
  String get stockFieldReceiveInto => 'Réception en entrepôt';

  @override
  String get stockFieldCustomer => 'Client';

  @override
  String get stockFieldCounterpartyOut => 'Nom du client';

  @override
  String get stockFieldCounterpartyIn => 'Nom du fournisseur';

  @override
  String get stockFieldTitle => 'Titre';

  @override
  String get stockFieldShipAddress => 'Adresse de livraison';

  @override
  String get stockFieldCity => 'Ville';

  @override
  String get stockFieldZip => 'Code postal';

  @override
  String get stockFieldDeliveryMethod => 'Mode d\'\'expédition';

  @override
  String get stockMethodCarrier => 'Transporteur';

  @override
  String get stockMethodCourier => 'Courrier';

  @override
  String get stockFieldDriver => 'Nom du pilote';

  @override
  String get stockFieldVehiclePlate => 'Plaque du véhicule';

  @override
  String get stockCreateDeliveryOut => 'Créer un bon de livraison sortant';

  @override
  String get stockCreateDeliveryIn => 'Créer un bon de livraison entrant';

  @override
  String get stockFieldListName => 'Nom de la liste de prix';

  @override
  String get stockFieldScope => 'La réduction s\'\'applique à';

  @override
  String get stockScopeAll => 'Tous les produits';

  @override
  String get stockScopeCategory => 'Une catégorie';

  @override
  String get stockScopeSelected => 'Produits sélectionnés';

  @override
  String get stockFieldBulkDiscount => '% de remise';

  @override
  String get stockColSelect => 'Select';

  @override
  String get stockColDiscount => '% de remise';

  @override
  String get stockColNewPrice => 'Nouveau prix';

  @override
  String get stockCreatePriceList => 'Créer une liste de prix';

  @override
  String get stockColProduct => 'Produit';

  @override
  String get stockColQuantity => 'Quantité';

  @override
  String get stockAddLine => 'Ajouter une ligne';

  @override
  String get stockColNumber => 'Numéro';

  @override
  String get stockColDate => 'Date';

  @override
  String get stockColFrom => 'From';

  @override
  String get stockColTo => 'To';

  @override
  String get stockColMovement => 'Mouvement';

  @override
  String get stockColWarehouse => 'Entrepôt';

  @override
  String get stockColCounterparty => 'Client / fournisseur';

  @override
  String get stockColSku => 'SKU';

  @override
  String get stockColProductCode => 'Produit';

  @override
  String get stockColOnHand => 'À portée de main';

  @override
  String get stockColCostValue => 'Valeur du coût';

  @override
  String get stockColSaleValue => 'Valeur de vente';

  @override
  String get stockColProfit => 'Bénéfice potentiel';

  @override
  String get stockTotalSaleValue => 'Valeur de vente estimée';

  @override
  String get stockTotalCostValue => 'Valeur de coût estimée';

  @override
  String get stockTotalProfit => 'Bénéfice potentiel';

  @override
  String get stockUnitEach => 'Chacun';

  @override
  String get stockUnitBox => 'Coffret';

  @override
  String get stockUnitPair => 'Paire';

  @override
  String get stockUnitPound => 'Pound';

  @override
  String get stockUnitKilogram => 'Kilogramme';

  @override
  String get stockUnitLiter => 'Litre';

  @override
  String get stockUnitHour => 'Heure';

  @override
  String get stockTypeOpening => 'Stock d\'\'ouverture';

  @override
  String get stockTypeDeliveryOut => 'Livraison sortante';

  @override
  String get stockTypeDeliveryIn => 'Livraison entrante';

  @override
  String get stockTypeTransferOut => 'Transfert sortant';

  @override
  String get stockTypeTransferIn => 'Transfert entrant';

  @override
  String get navCash => 'Cash & banks';

  @override
  String get navTemplates => 'Templates';

  @override
  String get cashTitle => 'Cash & banks';

  @override
  String get cashReportTitle => 'Cash / bank report';

  @override
  String get cashAccountsTitle => 'Comptes';

  @override
  String get cashPeriodDay => 'Day';

  @override
  String get cashPeriodWeek => 'Week';

  @override
  String get cashPeriodMonth => 'Month';

  @override
  String get cashPeriodYear => 'Year';

  @override
  String get cashTotalInflow => 'Total cash in';

  @override
  String get cashTotalBalance => 'Total balance';

  @override
  String get cashColName => 'Compte';

  @override
  String get cashColType => 'Type';

  @override
  String get cashColInflow => 'Cash in';

  @override
  String get cashColBalance => 'Solde';

  @override
  String get cashReportEmpty => 'No accounts yet.';

  @override
  String get cashTypeCash => 'Cash';

  @override
  String get cashTypeBank => 'Banque';

  @override
  String get cashFieldName => 'Nom du compte';

  @override
  String get cashFieldType => 'Type';

  @override
  String get cashFieldCurrency => 'Currency';

  @override
  String get cashFieldOpeningBalance => 'Opening balance';

  @override
  String get cashFieldOpeningDate => 'Opening date';

  @override
  String get cashAdd => 'Enregistrer le compte';

  @override
  String get cashColCurrency => 'Currency';

  @override
  String get cashColOpening => 'Opening balance';

  @override
  String get cashColOpeningDate => 'Opening date';

  @override
  String get cashColActive => 'Actif';

  @override
  String get cashDeactivate => 'Désactiver';

  @override
  String get cashActivate => 'Activer';

  @override
  String get cashEmpty => 'No accounts yet.';

  @override
  String get templatesTitle => 'Document templates';

  @override
  String get templatesTypeInvoice => 'Invoice templates';

  @override
  String get templatesTypeQuote => 'Modèles de devis';

  @override
  String get templatesFieldName => 'Nom du modèle';

  @override
  String get templatesFieldTitle => 'Titre du document';

  @override
  String get templatesFieldHeader => 'Note d\'\'en-tête';

  @override
  String get templatesFieldFooter => 'Note de bas de page';

  @override
  String get templatesFieldTaxBreakdown => 'Afficher la répartition des taxes';

  @override
  String get templatesFieldDefault => 'Définir par défaut';

  @override
  String get templatesAdd => 'Enregistrer le modèle';

  @override
  String get templatesColName => 'Modèle';

  @override
  String get templatesColTitle => 'Titre';

  @override
  String get templatesColFooter => 'Note de bas de page';

  @override
  String get templatesColTaxBreakdown => 'Répartition fiscale';

  @override
  String get templatesColDefault => 'Par défaut';

  @override
  String get templatesDefaultBadge => 'Par défaut';

  @override
  String get templatesMakeDefault => 'Par défaut';

  @override
  String get templatesEmpty => 'Aucun modèle pour l\'\'instant.';

  @override
  String get navQuotes => 'Citations';

  @override
  String get quotesTitle => 'Citations';

  @override
  String get quotesNew => 'Nouvelle citation';

  @override
  String get quotesFormTitle => 'Nouvelle citation';

  @override
  String get quotesEmpty => 'Aucune citation pour l\'\'instant.';

  @override
  String get quotesColNumber => 'Citation';

  @override
  String get quotesColCustomer => 'Client';

  @override
  String get quotesColDate => 'Date';

  @override
  String get quotesColStatus => 'Statut';

  @override
  String get quotesColTotal => 'Total';

  @override
  String get quotesColProduct => 'Produit';

  @override
  String get quotesColDescription => 'Descriptif';

  @override
  String get quotesColQty => 'Qté';

  @override
  String get quotesColUnitPrice => 'Prix unitaire';

  @override
  String get quotesColTaxable => 'Taxable';

  @override
  String get quotesStatusDraft => 'Brouillon';

  @override
  String get quotesStatusSent => 'Sent';

  @override
  String get quotesStatusAccepted => 'Accepted';

  @override
  String get quotesStatusRejected => 'Rejected';

  @override
  String get quotesStatusConverted => 'Converti en facture';

  @override
  String get quotesSend => 'Send';

  @override
  String get quotesAccept => 'Accept';

  @override
  String get quotesReject => 'Reject';

  @override
  String get quotesConvert => 'Convertir en facture';

  @override
  String get quotesConvertedNote => 'Facturé';

  @override
  String get quotesFieldCustomer => 'Client';

  @override
  String get quotesFieldTitle => 'Titre de la citation';

  @override
  String get quotesFieldIssueDate => 'Date d\'\'émission';

  @override
  String get quotesFieldValidUntil => 'Valide jusqu\'\'au';

  @override
  String get quotesFieldConditions => 'Conditions';

  @override
  String get quotesAddLine => 'Ajouter une ligne';

  @override
  String get quotesTotalEstimate => 'Total estimé';

  @override
  String get quotesSave => 'Enregistrer le devis';

  @override
  String get quotesConvertedMsg => 'Converti en facture';

  @override
  String get navSalesReport => 'Rapport de ventes';

  @override
  String get navCollectionsReport => 'Rapport des collections';

  @override
  String get navIncomeReport => 'Revenus et dépenses';

  @override
  String get salesReportTitle => 'Rapport de ventes';

  @override
  String get salesReportWithTax => 'Taxes incluses';

  @override
  String get salesReportWithoutTax => 'Taxes exclues';

  @override
  String get salesReportColAmount => 'Amount';

  @override
  String get salesReportEmpty => 'Aucune facture sur cette période.';

  @override
  String get salesReportTotal => 'Total';

  @override
  String get collectionsTitle => 'Rapport des collections';

  @override
  String get collectionsUnplanned => 'Non planifié';

  @override
  String get collectionsOverdue => 'Overdue';

  @override
  String get collectionsCollected => 'Collecté en période';

  @override
  String get collectionsAvgOverdue => 'Moy. en retard';

  @override
  String get collectionsDays => 'jours';

  @override
  String get collectionsColBucket => 'Seau';

  @override
  String get collectionsColCount => 'Factures';

  @override
  String get collectionsColAmount => 'Solde ouvert';

  @override
  String get collectionsBucketUnplanned =>
      'Non planifié (pas de date d\'\'échéance)';

  @override
  String get collectionsBucketCurrent => 'Actuel';

  @override
  String get collectionsBucketDays130 => '1 à 30 jours de retard';

  @override
  String get collectionsBucketDays3160 => '31 à 60 jours de retard';

  @override
  String get collectionsBucketDays6190 => '61 à 90 jours de retard';

  @override
  String get collectionsBucketDays91120 => '91 à 120 jours de retard';

  @override
  String get collectionsBucketDays120Plus => '120+ jours de retard';

  @override
  String get incomeReportTitle => 'Rapport de revenus et dépenses';

  @override
  String get incomeReportIncome => 'Revenus (facturés)';

  @override
  String get incomeReportCollected => 'Collecté';

  @override
  String get incomeReportExpenses => 'Dépenses';

  @override
  String get incomeReportNoExpenseModule =>
      'Le suivi des dépenses n\'\'est pas encore disponible, les dépenses ne sont donc pas incluses.';

  @override
  String get navReportsHub => 'Rapports';

  @override
  String get navGroupSales => 'Sales';

  @override
  String get navGroupFinance => 'Finances';

  @override
  String get navGroupStock => 'Stock';

  @override
  String get loginTitle => 'Se connecter';

  @override
  String get loginSubtitle => 'Utilisez votre compte plateforme Ayanlab.';

  @override
  String get loginEmail => 'E-mail';

  @override
  String get loginPassword => 'Mot de passe';

  @override
  String get loginSubmit => 'Se connecter';

  @override
  String get loginSigningIn => 'Connexion…';

  @override
  String get loginFailed => 'E-mail ou mot de passe invalide.';

  @override
  String get loginLoadingPermissions => 'Chargement de votre accès…';

  @override
  String get navLogout => 'se déconnecter';

  @override
  String get authCreateAccount => 'Créer un compte';

  @override
  String get authHaveAccount => 'Vous avez déjà un compte ? Connectez-vous';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authForgotUsername => 'Nom d\'\'utilisateur oublié ?';

  @override
  String get authSignupTitle => 'Créez votre compte';

  @override
  String get authSignupSub =>
      'Votre administrateur vous attribue votre accès après votre inscription.';

  @override
  String get authFirstName => 'Prénom';

  @override
  String get authLastName => 'Nom de famille';

  @override
  String get authPhone => 'Téléphone portable (États-Unis)';

  @override
  String get authConfirmPassword => 'Confirmer le mot de passe';

  @override
  String get authPasswordShort => 'Utilisez au moins 8 caractères.';

  @override
  String get authPasswordMismatch => 'Passwords do not match.';

  @override
  String get authSignupDone =>
      'Compte créé. Vérifiez votre courrier électronique pour le confirmer, puis connectez-vous.';

  @override
  String get authForgotTitle => 'Réinitialisez votre mot de passe';

  @override
  String get authForgotSub =>
      'Entrez votre email ou votre mobile. Si un compte existe, nous envoyons un lien de réinitialisation.';

  @override
  String get authSendLink => 'Envoyer le lien de réinitialisation';

  @override
  String get authSentGeneric =>
      'Si un compte existe, nous lui avons envoyé des instructions. Ouvrez le lien dans votre e-mail ou collez le code ci-dessous.';

  @override
  String get authEmailOrPhone => 'E-mail ou mobile';

  @override
  String get authBackToLogin => 'Retour pour me connecter';

  @override
  String get authResetTitle => 'Choisissez un nouveau mot de passe';

  @override
  String get authResetSub =>
      'Collez le code de votre email et choisissez un nouveau mot de passe.';

  @override
  String get authResetToken => 'Réinitialiser le code';

  @override
  String get authNewPassword => 'Nouveau mot de passe';

  @override
  String get authResetSubmit => 'Définir un nouveau mot de passe';

  @override
  String get authResetDone =>
      'Mot de passe mis à jour. Connectez-vous avec votre nouveau mot de passe.';

  @override
  String get authUsernameTitle =>
      'Vous avez oublié votre nom d\'\'utilisateur ?';

  @override
  String get authUsernameSub =>
      'Entrez votre email ou votre mobile. Nous envoyons votre e-mail de connexion à l\'\'adresse indiquée dans notre dossier.';

  @override
  String get authUsernameSubmit => 'Envoyer le nom d\'\'utilisateur';

  @override
  String get authUsernameSent =>
      'Si un compte existe, nous lui avons envoyé le nom d\'\'utilisateur.';

  @override
  String get authPendingAccess =>
      'Votre compte n\'\'a pas encore accès. Demandez à l\'\'administrateur de votre organisation d\'\'attribuer un rôle.';
}
