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

  @override
  String get customersColCompany => 'Company';

  @override
  String get customersColTaxId => 'EIN/SSN';

  @override
  String get customersColCurrency => 'Currency';

  @override
  String get quotesConvertUsdOnly =>
      'Seules les cotations en USD peuvent être converties pour l\'\'instant';

  @override
  String get quoteFormNamePlaceholder => 'par ex. Devis annuel de licence';

  @override
  String get quoteFormCustomer => 'Client';

  @override
  String get quoteFormCustomerPlaceholder =>
      'Tapez au moins 3 lettres pour rechercher des clients';

  @override
  String get quoteFormCustomerHint =>
      'Recherchez par nom, entreprise, e-mail ou numéro d\'\'identification fiscale.';

  @override
  String get quoteFormTypeMore => 'Tapez au moins 3 lettres pour rechercher.';

  @override
  String get quoteFormNoMatch =>
      'Aucun client correspondant trouvé. Ajoutez-en un nouveau à partir du panneau.';

  @override
  String get quoteFormAddNewCustomer => 'Ajouter un nouveau client';

  @override
  String get quoteFormChangeCustomer => 'Changer';

  @override
  String get quoteFormTerms => 'Conditions';

  @override
  String get quoteFormTermSameDay => 'Le même jour';

  @override
  String quoteFormTermDays(String days) {
    return 'Net $days';
  }

  @override
  String get quoteFormCurrency => 'Currency';

  @override
  String get quoteFormChangeCurrency => 'Changer de devise';

  @override
  String quoteFormExchangeRate(String code) {
    return 'Taux de change (USD pour 1 $code)';
  }

  @override
  String get quoteFormNeedRate => 'Entrez un taux de change pour cette devise.';

  @override
  String get quoteFormConditionsPlaceholder =>
      'Durée de validité, conditions de paiement et autres notes pour le client.';

  @override
  String get quoteFormColAmount => 'Amount';

  @override
  String get quoteFormSubtotal => 'Sous-total';

  @override
  String get quoteFormTaxNote =>
      'Taxe de vente (calculée lors de la sauvegarde)';

  @override
  String get quoteFormUsdEquivalent => 'Équivalent en USD';

  @override
  String get customerDrawerTitle => 'Ajouter des informations client';

  @override
  String get customerDrawerType => 'Type';

  @override
  String get customerDrawerTypeBusiness => 'Affaires';

  @override
  String get customerDrawerTypeIndividual => 'Individuel';

  @override
  String get customerDrawerTypeBusinessNote =>
      'Comprend les SARL, les sociétés, les partenariats et toutes les autres sociétés.';

  @override
  String get customerDrawerTypeIndividualNote =>
      'Une personne agissant en son propre nom.';

  @override
  String get customerDrawerTaxIdEin => 'EIN';

  @override
  String get customerDrawerTaxIdSsn => 'Numéro de sécurité sociale';

  @override
  String get customerDrawerTaxIdInvalid => 'Entrez 9 chiffres.';

  @override
  String get customerDrawerCompanyName => 'Company name';

  @override
  String get customerDrawerShortName => 'Nom d\'\'affichage';

  @override
  String get customerDrawerFullName => 'Nom complet';

  @override
  String get customerDrawerPhone => 'Téléphone';

  @override
  String get customerDrawerEmail => 'E-mail';

  @override
  String get customerDrawerAddress => 'Adresse';

  @override
  String get customerDrawerForeignAddress =>
      'L\'\'adresse est en dehors des États-Unis';

  @override
  String get customerDrawerZip => 'Code postal';

  @override
  String get customerDrawerCity => 'Ville';

  @override
  String get customerDrawerStateCounty => 'État, comté';

  @override
  String get customerDrawerState => 'État';

  @override
  String get customerDrawerCounty => 'Comté';

  @override
  String get customerDrawerExemption =>
      'Attestation d\'\'exonération de taxe de vente';

  @override
  String get customerDrawerCurrency => 'Currency';

  @override
  String get customerDrawerRateType => 'Taux de change';

  @override
  String get customerDrawerRateBuy => 'Acheter';

  @override
  String get customerDrawerRateSell => 'Vendre';

  @override
  String get customerDrawerOk => 'OK';

  @override
  String get commonLoading => 'Chargement…';

  @override
  String get navTransferApprovals => 'Approbations de transfert';

  @override
  String get whTitle => 'Entrepôts';

  @override
  String get whAdd => 'Ajouter un entrepôt';

  @override
  String get whSearch => 'Recherche par nom ou adresse';

  @override
  String get whColName => 'Entrepôt';

  @override
  String get whColAddress => 'Adresse';

  @override
  String get whColProducts => 'Produits';

  @override
  String get whColUnits => 'Unités en stock';

  @override
  String get whColValue => 'Valeur de vente (hors taxes)';

  @override
  String get whEmpty => 'Aucun entrepôt pour l\'\'instant.';

  @override
  String get whNoMatch => 'Aucun entrepôt ne correspond à votre recherche.';

  @override
  String get whDefaultBadge => 'Par défaut';

  @override
  String get whInactiveBadge => 'Inactif';

  @override
  String get whNewTitle => 'Nouvel entrepôt';

  @override
  String get whEditTitle => 'Modifier l\'\'entrepôt';

  @override
  String get whEdit => 'Modifier';

  @override
  String get whBack => 'Retour';

  @override
  String get whCancel => 'Annuler';

  @override
  String get whSave => 'Sauvegarder';

  @override
  String get whSectionInfo => 'Entrepôt';

  @override
  String get whFieldName => 'Nom officiel';

  @override
  String get whFieldDisplayName => 'Nom d\'\'affichage';

  @override
  String get whFieldDisplayHint =>
      'Affiché dans les listes. Laissez vide pour utiliser le nom officiel.';

  @override
  String get whSectionAddress => 'Adresse';

  @override
  String get whSearchLabel => 'Rechercher une adresse (Google)';

  @override
  String get whSearchPlaceholder => 'Commencez à saisir une adresse postale…';

  @override
  String get whSearchHint =>
      'Tapez au moins 3 caractères. Choisissez un résultat pour remplir les champs d\'\'adresse.';

  @override
  String get whFieldAddress1 => 'Ligne d\'\'adresse 1';

  @override
  String get whFieldAddress2 => 'Ligne d\'\'adresse 2';

  @override
  String get whFieldAddress2Hint => 'Chambre, étage, suite, etc.';

  @override
  String get whFieldCity => 'Ville';

  @override
  String get whFieldState => 'État';

  @override
  String get whFieldZip => 'Code postal';

  @override
  String get whSectionMore => 'Détails de l\'\'entrepôt';

  @override
  String get whFieldDescription => 'Descriptif';

  @override
  String get whFieldDefault =>
      'Entrepôt par défaut (utilisé lorsqu\'\'une transaction n\'\'a pas d\'\'entrepôt)';

  @override
  String get whFieldActive => 'Actif';

  @override
  String get whAddressHeading => 'Adresse';

  @override
  String get whNoAddress => 'Aucune adresse au dossier.';

  @override
  String get whTabProducts => 'Produits';

  @override
  String get whTabHistory => 'Historique des stocks';

  @override
  String get whColProduct => 'Nom du produit';

  @override
  String get whColOnHand => 'Quantité de stock';

  @override
  String get whColCost => 'Achat (hors taxes)';

  @override
  String get whColSale => 'Vente (hors taxes)';

  @override
  String get whProductsEmpty => 'Il n\'\'y a aucun produit dans cet entrepôt.';

  @override
  String get whColDate => 'Date';

  @override
  String get whColMovement => 'Mouvement';

  @override
  String get whColQuantity => 'Quantité';

  @override
  String get whColReference => 'Reference';

  @override
  String get whHistoryEmpty => 'Aucun mouvement de stock pour l\'\'instant.';

  @override
  String get trNew => 'Nouveau transfert';

  @override
  String get trNewTitle => 'Nouveau transfert d\'\'entrepôt';

  @override
  String get trEditTitle => 'Modifier le transfert d\'\'entrepôt';

  @override
  String get trBack => 'Retour';

  @override
  String get trEdit => 'Modifier';

  @override
  String get trPrint => 'Imprimer';

  @override
  String get trSaveNew => 'Enregistrer le transfert';

  @override
  String get trSaveEdit => 'Enregistrer les modifications';

  @override
  String get trApprovalsTitle => 'Approbations de transfert';

  @override
  String get trFilterLabel => 'Filtrer les transferts par statut';

  @override
  String get trFilterAll => 'Tous';

  @override
  String get trEmpty => 'Aucun transfert ne correspond à ce filtre.';

  @override
  String get trColTitle => 'Titre';

  @override
  String get trColStatus => 'Statut';

  @override
  String get trFieldTitle => 'Nom du transfert';

  @override
  String get trFieldIssueDate => 'Créé le';

  @override
  String get trFieldShipAt => 'Expédié à';

  @override
  String get trStatusInProgress => 'En cours';

  @override
  String get trStatusChangesRequested => 'Modifications demandées';

  @override
  String get trStatusApproved => 'Approuvé';

  @override
  String get trStatusCompleted => 'Completed';

  @override
  String get trStatusRejected => 'Rejected';

  @override
  String get trApprove => 'Approuver';

  @override
  String get trRequestChanges => 'Demander des modifications';

  @override
  String get trReject => 'Reject';

  @override
  String get trComplete => 'Marquer comme expédié (terminé)';

  @override
  String get trCompleteHint =>
      'Approuvé. Lorsque les marchandises ont quitté l\'\'entrepôt d\'\'origine, marquez le transfert comme terminé pour mettre à jour le stock.';

  @override
  String get trNoteLabel =>
      'Remarque (obligatoire en cas de modification ou de rejet)';

  @override
  String get trNoteRequiredChanges => 'Décrivez ce qui doit être corrigé.';

  @override
  String get trNoteRequiredReject => 'Donnez la raison du refus du transfert.';

  @override
  String get trLastNote => 'Dernière note';

  @override
  String get trResubmitHint =>
      'Modifiez et enregistrez le transfert pour le renvoyer pour approbation.';

  @override
  String get trEventsHeading => 'Histoire';

  @override
  String get trEventCreated => 'Créé';

  @override
  String get trEventUpdated => 'Modifié';

  @override
  String get trEventResubmitted => 'Resoumis pour approbation';

  @override
  String get trEventApproved => 'Approuvé';

  @override
  String get trEventChangesRequested => 'Modifications demandées';

  @override
  String get trEventRejected => 'Rejected';

  @override
  String get trEventCompleted => 'Terminé (stock déplacé)';

  @override
  String get trSlipTitle => 'Billet de transfert entrepôt';

  @override
  String get trApprovedBy => 'Approuvé le';

  @override
  String get navDeliveryApprovals => 'Approbations de livraison';

  @override
  String get whFieldCode => 'Code entrepôt';

  @override
  String get whFieldCodeHint =>
      'Code unique court, par exemple WH-001. Laissez vide pour en générer un.';

  @override
  String get whFieldType => 'Type d\'\'entrepôt';

  @override
  String get whFieldContactName => 'Personne de contact';

  @override
  String get whFieldContactPhone => 'Téléphone de contact';

  @override
  String get whFieldNegative =>
      'Autoriser le stock à devenir négatif (les expéditions ne sont pas bloquées)';

  @override
  String get whNegativeAllowed => 'Stock négatif autorisé';

  @override
  String get whTypeOwn => 'Propre entrepôt';

  @override
  String get whTypeWarehouseOnly => 'Entrepôt uniquement';

  @override
  String get whTypeThirdParty => 'Tiers (3PL)';

  @override
  String get whTypeTransit => 'Transit / consignation';

  @override
  String get dlApprovalsTitle => 'Approbations des bons de livraison';

  @override
  String get dlNewOut => 'Nouveau bon de livraison sortant';

  @override
  String get dlNewIn => 'Nouveau bon de livraison entrant';

  @override
  String get dlColDirection => 'Direction';

  @override
  String get dlDirOut => 'Sortant';

  @override
  String get dlDirIn => 'Entrant';

  @override
  String get dlFormOut => 'Bon de livraison sortant';

  @override
  String get dlFormIn => 'Bon de livraison entrant';

  @override
  String get dlSaveNew => 'Enregistrer le bon de livraison';

  @override
  String get dlSaveEdit => 'Enregistrer les modifications';

  @override
  String get dlCompletedHint =>
      'Terminé. Des mouvements de stocks ont été enregistrés.';

  @override
  String get dlCompleteHintOut =>
      'Approuvé. Lorsque les marchandises ont quitté l\'\'entrepôt, marquez la note complétée pour réduire le stock.';

  @override
  String get dlCompleteHintIn =>
      'Approuvé. Lorsque les marchandises sont arrivées, marquez la note complétée pour ajouter du stock.';

  @override
  String get dlCompleteOut => 'Marquer comme expédié (terminé)';

  @override
  String get dlCompleteIn => 'Marquer comme reçu (complété)';

  @override
  String get dlSlipTitle => 'Bon de livraison';

  @override
  String get dlSignSender => 'Envoyé par';

  @override
  String get dlSignReceiver => 'Reçu par';

  @override
  String get navGroupExpenses => 'Dépenses';

  @override
  String get navGroupCash => 'Cash';

  @override
  String get navStockCount => 'Inventaire des stocks';

  @override
  String get navExpenses => 'Dépenses';

  @override
  String get navSuppliers => 'Fournisseurs';

  @override
  String get navEmployees => 'Employés';

  @override
  String get navExpenseReport => 'Note de frais';

  @override
  String get navPaymentReport => 'Rapport sur les paiements';

  @override
  String get navChecks => 'Chèques';

  @override
  String get navCashBankReport => 'Rapport de trésorerie et bancaire';

  @override
  String get navCashFlow => 'Rapport de trésorerie';

  @override
  String get commonEdit => 'Modifier';

  @override
  String get supTitle => 'Fournisseurs';

  @override
  String get supSearch => 'Rechercher un nom, une entreprise ou un EIN';

  @override
  String get supEdit => 'Modifier le fournisseur';

  @override
  String get supNew => 'Nouveau fournisseur';

  @override
  String get supName => 'Nom';

  @override
  String get supCompanyName => 'Company name';

  @override
  String get supType => 'Type';

  @override
  String get supTypeBusiness => 'Affaires';

  @override
  String get supTypeIndividual => 'Individuel';

  @override
  String get supEin => 'EIN';

  @override
  String get supSsn => 'Numéro de sécurité sociale';

  @override
  String get supEmail => 'E-mail';

  @override
  String get supPhone => 'Téléphone';

  @override
  String get supFax => 'Fax';

  @override
  String get supAddress => 'Adresse';

  @override
  String get supCity => 'Ville';

  @override
  String get supState => 'État';

  @override
  String get supZip => 'ZIP';

  @override
  String get supRouting => 'Routing number';

  @override
  String get supAccount => 'Account number';

  @override
  String get supCurrency => 'Currency';

  @override
  String get supPriceList => 'Liste de prix';

  @override
  String get supPriceListBuy => 'Achat (ACHETER)';

  @override
  String get supPriceListSell => 'Vente (VENDRE)';

  @override
  String get supOpeningBalance => 'Opening balance';

  @override
  String get supContacts => 'Contacts';

  @override
  String get supContactName => 'Nom du contact';

  @override
  String get supAddContact => 'Ajouter un contact';

  @override
  String get supEmpty => 'Aucun fournisseur pour l\'\'instant.';

  @override
  String get empTitle => 'Employés';

  @override
  String get empEdit => 'Modifier l\'\'employé';

  @override
  String get empNew => 'Nouvel employé';

  @override
  String get empFullName => 'Nom complet';

  @override
  String get empEmail => 'E-mail';

  @override
  String get empSsn => 'Numéro de sécurité sociale';

  @override
  String get empSsnHint => 'Seuls les 4 derniers chiffres sont stockés.';

  @override
  String get empRouting => 'Routing number';

  @override
  String get empAccount => 'Account number';

  @override
  String get empCategory => 'Category';

  @override
  String get empActive => 'Actif';

  @override
  String get empInactive => 'inactif';

  @override
  String get empEmpty => 'Aucun employé pour l\'\'instant.';

  @override
  String get expTitle => 'Dépenses';

  @override
  String get expNew => 'Nouvelle dépense';

  @override
  String get expEdit => 'Modifier les dépenses';

  @override
  String get expFilter => 'Filtrer par statut de paiement';

  @override
  String get expFilterAll => 'Tous';

  @override
  String get expTitleField => 'Titre';

  @override
  String get expSupplier => 'Fournisseur';

  @override
  String get expEmployee => 'Employé (payé de sa poche)';

  @override
  String get expCategory => 'Category';

  @override
  String get expTags => 'Balises';

  @override
  String get expDate => 'Date de dépense';

  @override
  String get expDueDate => 'Due date';

  @override
  String get expTotalWithTax => 'Total (TTC)';

  @override
  String get expTaxRate => 'Taux de taxe de vente %';

  @override
  String expPreview(String subtotal, String tax) {
    return 'Sous-total $subtotal · Taxe $tax';
  }

  @override
  String get expPaymentStatus => 'Statut du paiement';

  @override
  String get expPayAccount => 'Payé depuis le compte';

  @override
  String get expPayMethod => 'Méthode';

  @override
  String get expPayDate => 'Date de paiement';

  @override
  String get expPayAmount => 'Amount';

  @override
  String get expRecordPayment => 'Enregistrer le paiement';

  @override
  String get expNumber => 'Non.';

  @override
  String get expPayee => 'Fournisseur / employé';

  @override
  String get expStatus => 'Statut';

  @override
  String get expTotal => 'Total';

  @override
  String get expOpen => 'Montant ouvert';

  @override
  String get expSubtotal => 'Sous-total';

  @override
  String get expTax => 'Taxe de vente';

  @override
  String get expPayments => 'Payments';

  @override
  String get expNoPayments => 'Aucun paiement pour l\'\'instant.';

  @override
  String get expEmpty => 'Aucune dépense dans cette vue.';

  @override
  String get expStatusUnpaid => 'Pour payer';

  @override
  String get expStatusPaid => 'Payé';

  @override
  String get expStatusEmployeePaid => 'Payé par l\'\'employé';

  @override
  String get chkTitle => 'Chèques';

  @override
  String get chkDirection => 'Direction';

  @override
  String get chkDirReceived => 'Reçu';

  @override
  String get chkDirIssued => 'Émis';

  @override
  String get chkNumber => 'Vérifiez le numéro.';

  @override
  String get chkBank => 'Banque';

  @override
  String get chkFrom => 'Reçu de';

  @override
  String get chkTo => 'Délivré à';

  @override
  String get chkAmount => 'Amount';

  @override
  String get chkDueDate => 'Due date';

  @override
  String get chkAccount => 'Compte';

  @override
  String get chkAdd => 'Ajouter un chèque';

  @override
  String get chkStatus => 'Statut';

  @override
  String get chkActions => 'Actes';

  @override
  String get chkClear => 'Effacer';

  @override
  String get chkBounce => 'Rebondi';

  @override
  String get chkChooseAccount =>
      'Choisissez le compte de caisse sur lequel le chèque est compensé.';

  @override
  String get chkEmpty => 'Aucune vérification dans cette vue.';

  @override
  String get chkStatusPending => 'Pending';

  @override
  String get chkStatusCleared => 'Effacer';

  @override
  String get chkStatusBounced => 'Rebondi';

  @override
  String get cashMovementsTitle => 'Mouvements de trésorerie manuels';

  @override
  String get cashAccount => 'Compte';

  @override
  String get cashDirection => 'Direction';

  @override
  String get cashDirIn => 'Dans';

  @override
  String get cashDirOut => 'Sortie';

  @override
  String get cashAmount => 'Amount';

  @override
  String get cashDate => 'Date';

  @override
  String get cashDescription => 'Descriptif';

  @override
  String get cashAddMovement => 'Ajouter du mouvement';

  @override
  String get cashNoMovements => 'Aucun mouvement pour ce compte.';

  @override
  String get rptExpenseTitle => 'Note de frais';

  @override
  String get rptPaymentTitle => 'Rapport sur les paiements';

  @override
  String get rptCashBankTitle => 'Rapport de trésorerie et bancaire';

  @override
  String get rptCashFlowTitle => 'Prévisions de trésorerie';

  @override
  String get rptCashFlowMode => 'Période de prévision';

  @override
  String get rptCategory => 'Category';

  @override
  String get rptCount => 'Compte';

  @override
  String get rptPaid => 'Payé';

  @override
  String get rptOpen => 'Open';

  @override
  String get rptTotal => 'Total';

  @override
  String get rptTotalPaid => 'Total payé';

  @override
  String get rptMethod => 'Méthode';

  @override
  String get rptInflow => 'Entrée';

  @override
  String get rptOutflow => 'Sortie';

  @override
  String get rptNet => 'Net';

  @override
  String get rptEmpty => 'Aucune donnée pour cette période.';

  @override
  String get rptTodayBalance => 'Solde aujourd\'\'hui';

  @override
  String get rptOverdueReceipts => 'Reçus en retard';

  @override
  String get rptOverduePayments => 'Paiements en retard';

  @override
  String get rptTwelveWeeks => '12 semaines';

  @override
  String get rptTwelveMonths => '12 mois';

  @override
  String get rptPeriod => 'Période';

  @override
  String get rptReceipts => 'Reçus';

  @override
  String get rptPayments => 'Payments';

  @override
  String get rptClosing => 'Solde de clôture';

  @override
  String get scTitle => 'Inventaire des stocks';

  @override
  String get scWarehouse => 'Entrepôt';

  @override
  String get scNote => 'Note de comptage (facultatif)';

  @override
  String get scSave => 'Compte de sauvegarde';

  @override
  String get scSystem => 'Quantité du système';

  @override
  String get scCounted => 'Quantité comptée';

  @override
  String get scDifference => 'Différence';

  @override
  String get scEmpty => 'Aucun produit suivi.';

  @override
  String scSaved(String lines, String net) {
    return 'Compte enregistré : $lines ligne(s) ajustée(s), changement net $net.';
  }

  @override
  String get pdOpen => 'Détails';

  @override
  String get pdTabStock => 'Historique des stocks';

  @override
  String get pdTabPrices => 'Historique des prix';

  @override
  String get pdTabSales => 'Sales';

  @override
  String get pdTabPurchases => 'Achats';

  @override
  String get pdWhen => 'Date';

  @override
  String get pdWarehouse => 'Entrepôt';

  @override
  String get pdType => 'Type';

  @override
  String get pdQuantity => 'Quantité';

  @override
  String get pdReference => 'Reference';

  @override
  String get pdBy => 'Par';

  @override
  String get pdInvoice => 'Facture';

  @override
  String get pdUnitPrice => 'Prix unitaire';

  @override
  String get pdAmount => 'Amount';

  @override
  String get pdDeliveryNote => 'Bon de livraison';

  @override
  String get pdCounterparty => 'Contrepartie';

  @override
  String get pdEmpty => 'Pas encore d\'\'historique.';

  @override
  String get quoteFormUsdPerUnit => 'USD pour 1 unité';

  @override
  String get authEmailInvalid =>
      'Enter a valid email address, for example name@example.com.';

  @override
  String get authNameShort => 'Use at least 2 characters.';

  @override
  String get authPhoneInvalid => 'Enter a valid 10-digit US mobile number.';

  @override
  String get authPasswordRules =>
      'Password must have at least 8 characters, with an uppercase letter, a lowercase letter and a number.';

  @override
  String get authRuleLength => 'At least 8 characters';

  @override
  String get authRuleUpper => 'One uppercase letter';

  @override
  String get authRuleLower => 'One lowercase letter';

  @override
  String get authRuleDigit => 'One number';

  @override
  String get authVerifyTitle => 'Verify your contact details';

  @override
  String get authVerifySub =>
      'We send a 6-digit code to your email and to your mobile. Enter each code to continue.';

  @override
  String get authVerifyEmailLabel => 'Email';

  @override
  String get authVerifySmsLabel => 'Mobile';

  @override
  String get authVerifySendEmail => 'Send email code';

  @override
  String get authVerifySendSms => 'Send SMS code';

  @override
  String get authVerifyResend => 'Send a new code';

  @override
  String get authVerifyCode => '6-digit code';

  @override
  String get authVerifyConfirm => 'Verify';

  @override
  String get authVerifySent => 'Code sent. It expires in 10 minutes.';

  @override
  String get authVerifyNotDelivered =>
      'We could not deliver the code right now. Try again in a few minutes.';

  @override
  String get authVerifyWrongCode =>
      'The code is wrong or has expired. Request a new one.';

  @override
  String get authVerifyDone => 'Verified';

  @override
  String get authVerifyContinue => 'Continue';

  @override
  String get authVerifyNeedBoth =>
      'Verify both your email and mobile to continue.';

  @override
  String get authRuleMatch => 'Passwords match';
}
