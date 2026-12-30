// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Ayanlab Accounting';

  @override
  String get appTagline => 'Sales tax for small US businesses';

  @override
  String get commonLanguage => 'Language';

  @override
  String get commonUnexpectedError => 'Something went wrong. Please try again.';

  @override
  String get commonSave => 'Save';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonRemove => 'Remove';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonSelect => 'Select';

  @override
  String get commonYes => 'Yes';

  @override
  String get commonNo => 'No';

  @override
  String get commonNone => '—';

  @override
  String get commonOnFile => 'On file';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navInvoices => 'Invoices';

  @override
  String get navCustomers => 'Customers';

  @override
  String get navProducts => 'Products';

  @override
  String get navReports => 'Sales tax';

  @override
  String get navSettings => 'Settings';

  @override
  String get dashboardTitle => 'Dashboard';

  @override
  String get dashboardOpenReceivable => 'Open receivables';

  @override
  String get dashboardOpenInvoices => 'Unpaid invoices';

  @override
  String get dashboardTaxCollected => 'Tax collected (all invoices)';

  @override
  String get statusDraft => 'Draft';

  @override
  String get statusSent => 'Sent';

  @override
  String get statusPartiallyPaid => 'Partially paid';

  @override
  String get statusPaid => 'Paid';

  @override
  String get statusVoid => 'Void';

  @override
  String get invoicesTitle => 'Invoices';

  @override
  String get invoicesNew => 'New invoice';

  @override
  String get invoicesColNumber => 'No.';

  @override
  String get invoicesColDate => 'Date';

  @override
  String get invoicesColState => 'State';

  @override
  String get invoicesColStatus => 'Status';

  @override
  String get invoicesColTax => 'Tax';

  @override
  String get invoicesColTotal => 'Total';

  @override
  String get invoicesColBalance => 'Balance';

  @override
  String get invoicesEmpty => 'No invoices yet.';

  @override
  String get invoicesSend => 'Send';

  @override
  String get invoicesRecordPayment => 'Record payment';

  @override
  String get invoicesPaymentAmountPrompt => 'Payment amount';

  @override
  String get invoiceFormTitle => 'New invoice';

  @override
  String get invoiceFormCustomer => 'Customer';

  @override
  String get invoiceFormIssueDate => 'Invoice date';

  @override
  String get invoiceFormColProduct => 'Product';

  @override
  String get invoiceFormColDescription => 'Description';

  @override
  String get invoiceFormColQty => 'Qty';

  @override
  String get invoiceFormColUnitPrice => 'Unit price';

  @override
  String get invoiceFormColTaxable => 'Taxable';

  @override
  String get invoiceFormAddLine => 'Add line';

  @override
  String get invoiceFormRemoveLine => 'Remove';

  @override
  String get invoiceFormSubtotal => 'Subtotal';

  @override
  String get invoiceFormStateTax => 'State tax';

  @override
  String get invoiceFormLocalTax => 'Local tax';

  @override
  String get invoiceFormTotal => 'Total';

  @override
  String get invoiceFormTaxHint => 'Select a customer to calculate tax.';

  @override
  String get invoiceFormSaveDraft => 'Save as draft';

  @override
  String get invoiceFormDiscard => 'Discard';

  @override
  String get customersTitle => 'Customers';

  @override
  String get customersAdd => 'Add customer';

  @override
  String get customersFieldName => 'Name';

  @override
  String get customersFieldEmail => 'Email';

  @override
  String get customersFieldShipState => 'Shipping state';

  @override
  String get customersFieldShipCity => 'Shipping city';

  @override
  String get customersFieldShipZip => 'ZIP code';

  @override
  String get customersFieldExemption => 'Exemption certificate';

  @override
  String get customersColName => 'Name';

  @override
  String get customersColEmail => 'Email';

  @override
  String get customersColShipState => 'Shipping state';

  @override
  String get customersColExempt => 'Exempt';

  @override
  String get productsTitle => 'Products';

  @override
  String get productsAdd => 'Add product';

  @override
  String get productsFieldName => 'Name';

  @override
  String get productsFieldUnitPrice => 'Unit price';

  @override
  String get productsFieldTaxable => 'Taxable';

  @override
  String get productsColName => 'Name';

  @override
  String get productsColUnitPrice => 'Unit price';

  @override
  String get productsColTaxable => 'Taxable';

  @override
  String get reportsTitle => 'Sales tax report';

  @override
  String get reportsFrom => 'From';

  @override
  String get reportsTo => 'To';

  @override
  String get reportsRun => 'Get report';

  @override
  String get reportsColState => 'State';

  @override
  String get reportsColInvoices => 'Invoices';

  @override
  String get reportsColSales => 'Sales';

  @override
  String get reportsColStateTax => 'State tax';

  @override
  String get reportsColLocalTax => 'Local tax';

  @override
  String get reportsColTotalTax => 'Total tax';

  @override
  String get reportsEmpty => 'No data for this period.';

  @override
  String get settingsTitle => 'Business settings';

  @override
  String get settingsNote =>
      'Choose the states where you must collect sales tax.';

  @override
  String get settingsFieldName => 'Business name';

  @override
  String get settingsFieldState => 'Home state (2 letters)';

  @override
  String get settingsFieldNexus => 'Sales tax states (comma separated)';

  @override
  String settingsSaved(String name, String nexus, String state) {
    return 'Saved: $name · $state · sales tax states: $nexus';
  }

  @override
  String get invoiceFormProductOptional => 'Product (optional)';

  @override
  String get invoiceFormSaving => 'Saving…';

  @override
  String mobilePaymentRecorded(String amount, String number) {
    return '$number: $amount collected';
  }

  @override
  String mobileLoadFailed(String error) {
    return 'Could not load: $error';
  }

  @override
  String mobileInvoiceSubtitle(String date, String state, String tax) {
    return '$date · $state · tax $tax';
  }

  @override
  String get dashboardPanelReceivables => 'Receivables';

  @override
  String get dashboardPanelTax => 'Sales tax';

  @override
  String get dashboardGaugeCollected => 'Collected';

  @override
  String get dashboardGaugeOverdue => 'Overdue';

  @override
  String get dashboardStatUnpaid => 'Unpaid balance';

  @override
  String get dashboardStatOverdue => 'Overdue balance';

  @override
  String get dashboardStatInvoices => 'Invoices issued';

  @override
  String get dashboardStatTax => 'Tax on issued invoices';

  @override
  String get dashboardPanelCollections => 'Expected collections';

  @override
  String get dashboardPanelMonthly => 'Invoiced vs collected';

  @override
  String get dashboardPanelTaxStates => 'Sales tax by state';

  @override
  String get dashboardKpiOverdue => 'Overdue';

  @override
  String get dashboardKpiCollected => 'Collected';

  @override
  String get dashboardKpiUnpaid => 'Unpaid';

  @override
  String get dashboardChartWeekTitle => 'Next 12 weeks, by due date';

  @override
  String get dashboardChartOverdueBucket => 'Overdue';

  @override
  String get dashboardLegendInvoiced => 'Invoiced';

  @override
  String get dashboardLegendCollected => 'Collected';

  @override
  String get dashboardLegendExpected => 'Expected';

  @override
  String get dashboardNoData => 'No data yet.';

  @override
  String get dashboardStateUnknown => 'No state';

  @override
  String get settingsAccountTitle => 'Account';

  @override
  String get settingsAccountNote =>
      'Workspace profile for this account. Sign-in is not connected yet.';

  @override
  String get settingsBusinessTitle => 'Business details';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsOpen => 'Open notifications';

  @override
  String get notificationsEmpty => 'No overdue invoices.';

  @override
  String notificationsOverdue(String amount, String number) {
    return '$number is overdue: $amount due';
  }

  @override
  String get navStockGroup => 'Stock';

  @override
  String get navWarehouses => 'Warehouses';

  @override
  String get navTransfers => 'Transfers';

  @override
  String get navDeliveriesOut => 'Outgoing deliveries';

  @override
  String get navDeliveriesIn => 'Incoming deliveries';

  @override
  String get navPriceLists => 'Price lists';

  @override
  String get navMovements => 'Stock history';

  @override
  String get navStockReport => 'Stock report';

  @override
  String get stockProductsTitle => 'Products & services';

  @override
  String get stockWarehousesTitle => 'Warehouses';

  @override
  String get stockTransfersTitle => 'Warehouse transfers';

  @override
  String get stockDeliveriesOutTitle => 'Outgoing delivery notes';

  @override
  String get stockDeliveriesInTitle => 'Incoming delivery notes';

  @override
  String get stockPriceListsTitle => 'Price lists';

  @override
  String get stockHistoryTitle => 'Stock history';

  @override
  String get stockReportTitle => 'Stock on hand';

  @override
  String get stockHistoryEmpty => 'No stock movements yet.';

  @override
  String get stockFieldSku => 'SKU';

  @override
  String get stockFieldBarcode => 'Barcode';

  @override
  String get stockFieldCategory => 'Category';

  @override
  String get stockFieldUnit => 'Unit of measure';

  @override
  String get stockFieldPurchasePrice => 'Purchase price';

  @override
  String get stockFieldTrack => 'Track stock';

  @override
  String get stockFieldOpeningStock => 'Opening stock';

  @override
  String get stockFieldOpeningWarehouse => 'Opening stock warehouse';

  @override
  String get stockFieldCritical => 'Critical stock level';

  @override
  String get stockFieldCriticalAlert => 'Alert when stock is low';

  @override
  String get stockChooseWarehouse => 'Choose warehouse';

  @override
  String get stockChooseCustomer => 'Choose customer';

  @override
  String get stockChooseProduct => 'Choose product';

  @override
  String get stockAddWarehouse => 'Add warehouse';

  @override
  String get stockFieldWarehouseName => 'Warehouse name';

  @override
  String get stockFieldAddress => 'Address';

  @override
  String get stockFieldState => 'State';

  @override
  String get stockFieldFromWarehouse => 'From warehouse';

  @override
  String get stockFieldToWarehouse => 'To warehouse';

  @override
  String get stockFieldDeliveredBy => 'Delivered by';

  @override
  String get stockFieldReceivedBy => 'Received by';

  @override
  String get stockFieldIssueDate => 'Date';

  @override
  String get stockCreateTransfer => 'Create transfer';

  @override
  String get stockFieldShipFrom => 'Ship from warehouse';

  @override
  String get stockFieldReceiveInto => 'Receive into warehouse';

  @override
  String get stockFieldCustomer => 'Customer';

  @override
  String get stockFieldCounterpartyOut => 'Customer name';

  @override
  String get stockFieldCounterpartyIn => 'Supplier name';

  @override
  String get stockFieldTitle => 'Title';

  @override
  String get stockFieldShipAddress => 'Shipping address';

  @override
  String get stockFieldCity => 'City';

  @override
  String get stockFieldZip => 'ZIP code';

  @override
  String get stockFieldDeliveryMethod => 'Shipping method';

  @override
  String get stockMethodCarrier => 'Carrier';

  @override
  String get stockMethodCourier => 'Courier';

  @override
  String get stockFieldDriver => 'Driver name';

  @override
  String get stockFieldVehiclePlate => 'Vehicle plate';

  @override
  String get stockCreateDeliveryOut => 'Create outgoing delivery note';

  @override
  String get stockCreateDeliveryIn => 'Create incoming delivery note';

  @override
  String get stockFieldListName => 'Price list name';

  @override
  String get stockFieldScope => 'Discount applies to';

  @override
  String get stockScopeAll => 'All products';

  @override
  String get stockScopeCategory => 'A category';

  @override
  String get stockScopeSelected => 'Selected products';

  @override
  String get stockFieldBulkDiscount => 'Discount %';

  @override
  String get stockColSelect => 'Select';

  @override
  String get stockColDiscount => 'Discount %';

  @override
  String get stockColNewPrice => 'New price';

  @override
  String get stockCreatePriceList => 'Create price list';

  @override
  String get stockColProduct => 'Product';

  @override
  String get stockColQuantity => 'Quantity';

  @override
  String get stockAddLine => 'Add line';

  @override
  String get stockColNumber => 'Number';

  @override
  String get stockColDate => 'Date';

  @override
  String get stockColFrom => 'From';

  @override
  String get stockColTo => 'To';

  @override
  String get stockColMovement => 'Movement';

  @override
  String get stockColWarehouse => 'Warehouse';

  @override
  String get stockColCounterparty => 'Customer / supplier';

  @override
  String get stockColSku => 'SKU';

  @override
  String get stockColProductCode => 'Product';

  @override
  String get stockColOnHand => 'On hand';

  @override
  String get stockColCostValue => 'Cost value';

  @override
  String get stockColSaleValue => 'Sale value';

  @override
  String get stockColProfit => 'Potential profit';

  @override
  String get stockTotalSaleValue => 'Estimated sales value';

  @override
  String get stockTotalCostValue => 'Estimated cost value';

  @override
  String get stockTotalProfit => 'Potential profit';

  @override
  String get stockUnitEach => 'Each';

  @override
  String get stockUnitBox => 'Box';

  @override
  String get stockUnitPair => 'Pair';

  @override
  String get stockUnitPound => 'Pound';

  @override
  String get stockUnitKilogram => 'Kilogram';

  @override
  String get stockUnitLiter => 'Liter';

  @override
  String get stockUnitHour => 'Hour';

  @override
  String get stockTypeOpening => 'Opening stock';

  @override
  String get stockTypeDeliveryOut => 'Outgoing delivery';

  @override
  String get stockTypeDeliveryIn => 'Incoming delivery';

  @override
  String get stockTypeTransferOut => 'Transfer out';

  @override
  String get stockTypeTransferIn => 'Transfer in';

  @override
  String get navCash => 'Cash & banks';

  @override
  String get navTemplates => 'Templates';

  @override
  String get cashTitle => 'Cash & banks';

  @override
  String get cashReportTitle => 'Cash / bank report';

  @override
  String get cashAccountsTitle => 'Accounts';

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
  String get cashColName => 'Account';

  @override
  String get cashColType => 'Type';

  @override
  String get cashColInflow => 'Cash in';

  @override
  String get cashColBalance => 'Balance';

  @override
  String get cashReportEmpty => 'No accounts yet.';

  @override
  String get cashTypeCash => 'Cash';

  @override
  String get cashTypeBank => 'Bank';

  @override
  String get cashFieldName => 'Account name';

  @override
  String get cashFieldType => 'Type';

  @override
  String get cashFieldCurrency => 'Currency';

  @override
  String get cashFieldOpeningBalance => 'Opening balance';

  @override
  String get cashFieldOpeningDate => 'Opening date';

  @override
  String get cashAdd => 'Save account';

  @override
  String get cashColCurrency => 'Currency';

  @override
  String get cashColOpening => 'Opening balance';

  @override
  String get cashColOpeningDate => 'Opening date';

  @override
  String get cashColActive => 'Active';

  @override
  String get cashDeactivate => 'Deactivate';

  @override
  String get cashActivate => 'Activate';

  @override
  String get cashEmpty => 'No accounts yet.';

  @override
  String get templatesTitle => 'Document templates';

  @override
  String get templatesTypeInvoice => 'Invoice templates';

  @override
  String get templatesTypeQuote => 'Quote templates';

  @override
  String get templatesFieldName => 'Template name';

  @override
  String get templatesFieldTitle => 'Document title';

  @override
  String get templatesFieldHeader => 'Header note';

  @override
  String get templatesFieldFooter => 'Footer note';

  @override
  String get templatesFieldTaxBreakdown => 'Show tax breakdown';

  @override
  String get templatesFieldDefault => 'Set as default';

  @override
  String get templatesAdd => 'Save template';

  @override
  String get templatesColName => 'Template';

  @override
  String get templatesColTitle => 'Title';

  @override
  String get templatesColFooter => 'Footer note';

  @override
  String get templatesColTaxBreakdown => 'Tax breakdown';

  @override
  String get templatesColDefault => 'Default';

  @override
  String get templatesDefaultBadge => 'Default';

  @override
  String get templatesMakeDefault => 'Make default';

  @override
  String get templatesEmpty => 'No templates yet.';

  @override
  String get navQuotes => 'Quotes';

  @override
  String get quotesTitle => 'Quotes';

  @override
  String get quotesNew => 'New quote';

  @override
  String get quotesFormTitle => 'New quote';

  @override
  String get quotesEmpty => 'No quotes yet.';

  @override
  String get quotesColNumber => 'Quote';

  @override
  String get quotesColCustomer => 'Customer';

  @override
  String get quotesColDate => 'Date';

  @override
  String get quotesColStatus => 'Status';

  @override
  String get quotesColTotal => 'Total';

  @override
  String get quotesColProduct => 'Product';

  @override
  String get quotesColDescription => 'Description';

  @override
  String get quotesColQty => 'Qty';

  @override
  String get quotesColUnitPrice => 'Unit price';

  @override
  String get quotesColTaxable => 'Taxable';

  @override
  String get quotesStatusDraft => 'Draft';

  @override
  String get quotesStatusSent => 'Sent';

  @override
  String get quotesStatusAccepted => 'Accepted';

  @override
  String get quotesStatusRejected => 'Rejected';

  @override
  String get quotesStatusConverted => 'Converted to invoice';

  @override
  String get quotesSend => 'Send';

  @override
  String get quotesAccept => 'Accept';

  @override
  String get quotesReject => 'Reject';

  @override
  String get quotesConvert => 'Convert to invoice';

  @override
  String get quotesConvertedNote => 'Invoiced';

  @override
  String get quotesFieldCustomer => 'Customer';

  @override
  String get quotesFieldTitle => 'Quote title';

  @override
  String get quotesFieldIssueDate => 'Issue date';

  @override
  String get quotesFieldValidUntil => 'Valid until';

  @override
  String get quotesFieldConditions => 'Conditions';

  @override
  String get quotesAddLine => 'Add line';

  @override
  String get quotesTotalEstimate => 'Estimated total';

  @override
  String get quotesSave => 'Save quote';

  @override
  String get quotesConvertedMsg => 'Converted to invoice';

  @override
  String get navSalesReport => 'Sales report';

  @override
  String get navCollectionsReport => 'Collections report';

  @override
  String get navIncomeReport => 'Income & expense';

  @override
  String get salesReportTitle => 'Sales report';

  @override
  String get salesReportWithTax => 'Taxes included';

  @override
  String get salesReportWithoutTax => 'Taxes excluded';

  @override
  String get salesReportColAmount => 'Amount';

  @override
  String get salesReportEmpty => 'No invoices in this period.';

  @override
  String get salesReportTotal => 'Total';

  @override
  String get collectionsTitle => 'Collections report';

  @override
  String get collectionsUnplanned => 'Unplanned';

  @override
  String get collectionsOverdue => 'Overdue';

  @override
  String get collectionsCollected => 'Collected in period';

  @override
  String get collectionsAvgOverdue => 'Avg. overdue';

  @override
  String get collectionsDays => 'days';

  @override
  String get collectionsColBucket => 'Bucket';

  @override
  String get collectionsColCount => 'Invoices';

  @override
  String get collectionsColAmount => 'Open balance';

  @override
  String get collectionsBucketUnplanned => 'Unplanned (no due date)';

  @override
  String get collectionsBucketCurrent => 'Current';

  @override
  String get collectionsBucketDays130 => '1–30 days overdue';

  @override
  String get collectionsBucketDays3160 => '31–60 days overdue';

  @override
  String get collectionsBucketDays6190 => '61–90 days overdue';

  @override
  String get collectionsBucketDays91120 => '91–120 days overdue';

  @override
  String get collectionsBucketDays120Plus => '120+ days overdue';

  @override
  String get incomeReportTitle => 'Income & expense report';

  @override
  String get incomeReportIncome => 'Income (invoiced)';

  @override
  String get incomeReportCollected => 'Collected';

  @override
  String get incomeReportExpenses => 'Expenses';

  @override
  String get incomeReportNoExpenseModule =>
      'Expense tracking is not available yet, so expenses are not included.';

  @override
  String get navReportsHub => 'Reports';

  @override
  String get navGroupSales => 'Sales';

  @override
  String get navGroupFinance => 'Finance';

  @override
  String get navGroupStock => 'Stock';

  @override
  String get loginTitle => 'Sign in';

  @override
  String get loginSubtitle => 'Use your Ayanlab platform account.';

  @override
  String get loginEmail => 'Email';

  @override
  String get loginPassword => 'Password';

  @override
  String get loginSubmit => 'Sign in';

  @override
  String get loginSigningIn => 'Signing in…';

  @override
  String get loginFailed => 'Invalid email or password.';

  @override
  String get loginLoadingPermissions => 'Loading your access…';

  @override
  String get navLogout => 'Sign out';

  @override
  String get authCreateAccount => 'Create account';

  @override
  String get authHaveAccount => 'Already have an account? Sign in';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authForgotUsername => 'Forgot username?';

  @override
  String get authSignupTitle => 'Create your account';

  @override
  String get authSignupSub =>
      'Your administrator assigns your access after you join.';

  @override
  String get authFirstName => 'First name';

  @override
  String get authLastName => 'Last name';

  @override
  String get authPhone => 'Mobile phone (US)';

  @override
  String get authConfirmPassword => 'Confirm password';

  @override
  String get authPasswordShort => 'Use at least 8 characters.';

  @override
  String get authPasswordMismatch => 'Passwords do not match.';

  @override
  String get authSignupDone =>
      'Account created. Check your email to confirm it, then sign in.';

  @override
  String get authForgotTitle => 'Reset your password';

  @override
  String get authForgotSub =>
      'Enter your email or mobile. If an account exists, we send a reset link.';

  @override
  String get authSendLink => 'Send reset link';

  @override
  String get authSentGeneric =>
      'If an account exists, we sent instructions to it. Open the link in your email, or paste the code below.';

  @override
  String get authEmailOrPhone => 'Email or mobile';

  @override
  String get authBackToLogin => 'Back to sign in';

  @override
  String get authResetTitle => 'Choose a new password';

  @override
  String get authResetSub =>
      'Paste the code from your email and choose a new password.';

  @override
  String get authResetToken => 'Reset code';

  @override
  String get authNewPassword => 'New password';

  @override
  String get authResetSubmit => 'Set new password';

  @override
  String get authResetDone =>
      'Password updated. Sign in with your new password.';

  @override
  String get authUsernameTitle => 'Forgot your username?';

  @override
  String get authUsernameSub =>
      'Enter your email or mobile. We send your sign-in email to the address on file.';

  @override
  String get authUsernameSubmit => 'Send username';

  @override
  String get authUsernameSent =>
      'If an account exists, we sent the username to it.';

  @override
  String get authPendingAccess =>
      'Your account has no access yet. Ask your organization administrator to assign a role.';

  @override
  String get customersColCompany => 'Company';

  @override
  String get customersColTaxId => 'EIN / SSN';

  @override
  String get customersColCurrency => 'Currency';

  @override
  String get quotesConvertUsdOnly => 'Only USD quotes can be converted for now';

  @override
  String get quoteFormNamePlaceholder => 'e.g. Annual license quote';

  @override
  String get quoteFormCustomer => 'Customer';

  @override
  String get quoteFormCustomerPlaceholder =>
      'Type at least 3 letters to search customers';

  @override
  String get quoteFormCustomerHint =>
      'Search by name, company, email or tax ID.';

  @override
  String get quoteFormTypeMore => 'Type at least 3 letters to search.';

  @override
  String get quoteFormNoMatch =>
      'No matching customer found. Add a new one from the panel.';

  @override
  String get quoteFormAddNewCustomer => 'Add new customer';

  @override
  String get quoteFormChangeCustomer => 'Change';

  @override
  String get quoteFormTerms => 'Terms';

  @override
  String get quoteFormTermSameDay => 'Same day';

  @override
  String quoteFormTermDays(String days) {
    return 'Net $days';
  }

  @override
  String get quoteFormCurrency => 'Currency';

  @override
  String get quoteFormChangeCurrency => 'Change currency';

  @override
  String quoteFormExchangeRate(String code) {
    return 'Exchange rate (USD per 1 $code)';
  }

  @override
  String get quoteFormNeedRate => 'Enter an exchange rate for this currency.';

  @override
  String get quoteFormConditionsPlaceholder =>
      'Validity period, payment terms and other notes for the customer.';

  @override
  String get quoteFormColAmount => 'Amount';

  @override
  String get quoteFormSubtotal => 'Subtotal';

  @override
  String get quoteFormTaxNote => 'Sales tax (calculated on save)';

  @override
  String get quoteFormUsdEquivalent => 'USD equivalent';

  @override
  String get customerDrawerTitle => 'Add customer information';

  @override
  String get customerDrawerType => 'Type';

  @override
  String get customerDrawerTypeBusiness => 'Business';

  @override
  String get customerDrawerTypeIndividual => 'Individual';

  @override
  String get customerDrawerTypeBusinessNote =>
      'Includes LLCs, corporations, partnerships and all other companies.';

  @override
  String get customerDrawerTypeIndividualNote =>
      'A person acting in their own name.';

  @override
  String get customerDrawerTaxIdEin => 'EIN';

  @override
  String get customerDrawerTaxIdSsn => 'SSN';

  @override
  String get customerDrawerTaxIdInvalid => 'Enter 9 digits.';

  @override
  String get customerDrawerCompanyName => 'Company name';

  @override
  String get customerDrawerShortName => 'Display name';

  @override
  String get customerDrawerFullName => 'Full name';

  @override
  String get customerDrawerPhone => 'Phone';

  @override
  String get customerDrawerEmail => 'Email';

  @override
  String get customerDrawerAddress => 'Address';

  @override
  String get customerDrawerForeignAddress =>
      'Address is outside the United States';

  @override
  String get customerDrawerZip => 'ZIP code';

  @override
  String get customerDrawerCity => 'City';

  @override
  String get customerDrawerStateCounty => 'State, county';

  @override
  String get customerDrawerState => 'State';

  @override
  String get customerDrawerCounty => 'County';

  @override
  String get customerDrawerExemption => 'Sales tax exemption certificate';

  @override
  String get customerDrawerCurrency => 'Currency';

  @override
  String get customerDrawerRateType => 'Exchange rate';

  @override
  String get customerDrawerRateBuy => 'Buy';

  @override
  String get customerDrawerRateSell => 'Sell';

  @override
  String get customerDrawerOk => 'OK';

  @override
  String get commonLoading => 'Loading…';

  @override
  String get navTransferApprovals => 'Transfer approvals';

  @override
  String get whTitle => 'Warehouses';

  @override
  String get whAdd => 'Add warehouse';

  @override
  String get whSearch => 'Search by name or address';

  @override
  String get whColName => 'Warehouse';

  @override
  String get whColAddress => 'Address';

  @override
  String get whColProducts => 'Products';

  @override
  String get whColUnits => 'Units in stock';

  @override
  String get whColValue => 'Sale value (excl. tax)';

  @override
  String get whEmpty => 'No warehouses yet.';

  @override
  String get whNoMatch => 'No warehouses match your search.';

  @override
  String get whDefaultBadge => 'Default';

  @override
  String get whInactiveBadge => 'Inactive';

  @override
  String get whNewTitle => 'New warehouse';

  @override
  String get whEditTitle => 'Edit warehouse';

  @override
  String get whEdit => 'Edit';

  @override
  String get whBack => 'Back';

  @override
  String get whCancel => 'Cancel';

  @override
  String get whSave => 'Save';

  @override
  String get whSectionInfo => 'Warehouse';

  @override
  String get whFieldName => 'Official name';

  @override
  String get whFieldDisplayName => 'Display name';

  @override
  String get whFieldDisplayHint =>
      'Shown in lists. Leave empty to use the official name.';

  @override
  String get whSectionAddress => 'Address';

  @override
  String get whSearchLabel => 'Search address (Google)';

  @override
  String get whSearchPlaceholder => 'Start typing a street address…';

  @override
  String get whSearchHint =>
      'Type at least 3 characters. Pick a result to fill the address fields.';

  @override
  String get whFieldAddress1 => 'Address line 1';

  @override
  String get whFieldAddress2 => 'Address line 2';

  @override
  String get whFieldAddress2Hint => 'Room, floor, suite, etc.';

  @override
  String get whFieldCity => 'City';

  @override
  String get whFieldState => 'State';

  @override
  String get whFieldZip => 'ZIP code';

  @override
  String get whSectionMore => 'Warehouse details';

  @override
  String get whFieldDescription => 'Description';

  @override
  String get whFieldDefault =>
      'Default warehouse (used when a transaction has no warehouse)';

  @override
  String get whFieldActive => 'Active';

  @override
  String get whAddressHeading => 'Address';

  @override
  String get whNoAddress => 'No address on file.';

  @override
  String get whTabProducts => 'Products';

  @override
  String get whTabHistory => 'Stock history';

  @override
  String get whColProduct => 'Product name';

  @override
  String get whColOnHand => 'Stock quantity';

  @override
  String get whColCost => 'Purchase (excl. tax)';

  @override
  String get whColSale => 'Sale (excl. tax)';

  @override
  String get whProductsEmpty => 'There are no products in this warehouse.';

  @override
  String get whColDate => 'Date';

  @override
  String get whColMovement => 'Movement';

  @override
  String get whColQuantity => 'Quantity';

  @override
  String get whColReference => 'Reference';

  @override
  String get whHistoryEmpty => 'No stock movements yet.';

  @override
  String get trNew => 'New transfer';

  @override
  String get trNewTitle => 'New warehouse transfer';

  @override
  String get trEditTitle => 'Edit warehouse transfer';

  @override
  String get trBack => 'Back';

  @override
  String get trEdit => 'Edit';

  @override
  String get trPrint => 'Print';

  @override
  String get trSaveNew => 'Save transfer';

  @override
  String get trSaveEdit => 'Save changes';

  @override
  String get trApprovalsTitle => 'Transfer approvals';

  @override
  String get trFilterLabel => 'Filter transfers by status';

  @override
  String get trFilterAll => 'All';

  @override
  String get trEmpty => 'No transfers match this filter.';

  @override
  String get trColTitle => 'Title';

  @override
  String get trColStatus => 'Status';

  @override
  String get trFieldTitle => 'Transfer name';

  @override
  String get trFieldIssueDate => 'Created on';

  @override
  String get trFieldShipAt => 'Shipped at';

  @override
  String get trStatusInProgress => 'In progress';

  @override
  String get trStatusChangesRequested => 'Changes requested';

  @override
  String get trStatusApproved => 'Approved';

  @override
  String get trStatusCompleted => 'Completed';

  @override
  String get trStatusRejected => 'Rejected';

  @override
  String get trApprove => 'Approve';

  @override
  String get trRequestChanges => 'Request changes';

  @override
  String get trReject => 'Reject';

  @override
  String get trComplete => 'Mark as shipped (completed)';

  @override
  String get trCompleteHint =>
      'Approved. When the goods have left the source warehouse, mark the transfer completed to update stock.';

  @override
  String get trNoteLabel => 'Note (required for changes or rejection)';

  @override
  String get trNoteRequiredChanges => 'Describe what needs to be corrected.';

  @override
  String get trNoteRequiredReject =>
      'Give a reason for rejecting the transfer.';

  @override
  String get trLastNote => 'Last note';

  @override
  String get trResubmitHint =>
      'Edit and save the transfer to send it back for approval.';

  @override
  String get trEventsHeading => 'History';

  @override
  String get trEventCreated => 'Created';

  @override
  String get trEventUpdated => 'Edited';

  @override
  String get trEventResubmitted => 'Resubmitted for approval';

  @override
  String get trEventApproved => 'Approved';

  @override
  String get trEventChangesRequested => 'Changes requested';

  @override
  String get trEventRejected => 'Rejected';

  @override
  String get trEventCompleted => 'Completed (stock moved)';

  @override
  String get trSlipTitle => 'Warehouse transfer slip';

  @override
  String get trApprovedBy => 'Approved on';

  @override
  String get navDeliveryApprovals => 'Delivery approvals';

  @override
  String get whFieldCode => 'Warehouse code';

  @override
  String get whFieldCodeHint =>
      'Short unique code, for example WH-001. Leave empty to generate one.';

  @override
  String get whFieldType => 'Warehouse type';

  @override
  String get whFieldContactName => 'Contact person';

  @override
  String get whFieldContactPhone => 'Contact phone';

  @override
  String get whFieldNegative =>
      'Allow stock to go negative (shipments are not blocked)';

  @override
  String get whNegativeAllowed => 'Negative stock allowed';

  @override
  String get whTypeOwn => 'Own warehouse';

  @override
  String get whTypeWarehouseOnly => 'Warehouse only';

  @override
  String get whTypeThirdParty => 'Third-party (3PL)';

  @override
  String get whTypeTransit => 'Transit / consignment';

  @override
  String get dlApprovalsTitle => 'Delivery note approvals';

  @override
  String get dlNewOut => 'New outgoing delivery note';

  @override
  String get dlNewIn => 'New incoming delivery note';

  @override
  String get dlColDirection => 'Direction';

  @override
  String get dlDirOut => 'Outgoing';

  @override
  String get dlDirIn => 'Incoming';

  @override
  String get dlFormOut => 'Outgoing delivery note';

  @override
  String get dlFormIn => 'Incoming delivery note';

  @override
  String get dlSaveNew => 'Save delivery note';

  @override
  String get dlSaveEdit => 'Save changes';

  @override
  String get dlCompletedHint =>
      'Completed. Stock movements have been recorded.';

  @override
  String get dlCompleteHintOut =>
      'Approved. When the goods have left the warehouse, mark the note completed to reduce stock.';

  @override
  String get dlCompleteHintIn =>
      'Approved. When the goods have arrived, mark the note completed to add stock.';

  @override
  String get dlCompleteOut => 'Mark as shipped (completed)';

  @override
  String get dlCompleteIn => 'Mark as received (completed)';

  @override
  String get dlSlipTitle => 'Delivery note';

  @override
  String get dlSignSender => 'Sent by';

  @override
  String get dlSignReceiver => 'Received by';

  @override
  String get navGroupExpenses => 'Expenses';

  @override
  String get navGroupCash => 'Cash';

  @override
  String get navStockCount => 'Stock count';

  @override
  String get navExpenses => 'Expenses';

  @override
  String get navSuppliers => 'Suppliers';

  @override
  String get navEmployees => 'Employees';

  @override
  String get navExpenseReport => 'Expenses report';

  @override
  String get navPaymentReport => 'Payments report';

  @override
  String get navChecks => 'Checks';

  @override
  String get navCashBankReport => 'Cash & bank report';

  @override
  String get navCashFlow => 'Cash flow report';

  @override
  String get commonEdit => 'Edit';

  @override
  String get supTitle => 'Suppliers';

  @override
  String get supSearch => 'Search name, company or EIN';

  @override
  String get supEdit => 'Edit supplier';

  @override
  String get supNew => 'New supplier';

  @override
  String get supName => 'Name';

  @override
  String get supCompanyName => 'Company name';

  @override
  String get supType => 'Type';

  @override
  String get supTypeBusiness => 'Business';

  @override
  String get supTypeIndividual => 'Individual';

  @override
  String get supEin => 'EIN';

  @override
  String get supSsn => 'SSN';

  @override
  String get supEmail => 'Email';

  @override
  String get supPhone => 'Phone';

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
  String get supRouting => 'Routing number';

  @override
  String get supAccount => 'Account number';

  @override
  String get supCurrency => 'Currency';

  @override
  String get supPriceList => 'Price list';

  @override
  String get supPriceListBuy => 'Purchase (BUY)';

  @override
  String get supPriceListSell => 'Sale (SELL)';

  @override
  String get supOpeningBalance => 'Opening balance';

  @override
  String get supContacts => 'Contacts';

  @override
  String get supContactName => 'Contact name';

  @override
  String get supAddContact => 'Add contact';

  @override
  String get supEmpty => 'No suppliers yet.';

  @override
  String get empTitle => 'Employees';

  @override
  String get empEdit => 'Edit employee';

  @override
  String get empNew => 'New employee';

  @override
  String get empFullName => 'Full name';

  @override
  String get empEmail => 'Email';

  @override
  String get empSsn => 'SSN';

  @override
  String get empSsnHint => 'Only the last 4 digits are stored.';

  @override
  String get empRouting => 'Routing number';

  @override
  String get empAccount => 'Account number';

  @override
  String get empCategory => 'Category';

  @override
  String get empActive => 'Active';

  @override
  String get empInactive => 'inactive';

  @override
  String get empEmpty => 'No employees yet.';

  @override
  String get expTitle => 'Expenses';

  @override
  String get expNew => 'New expense';

  @override
  String get expEdit => 'Edit expense';

  @override
  String get expFilter => 'Filter by payment status';

  @override
  String get expFilterAll => 'All';

  @override
  String get expTitleField => 'Title';

  @override
  String get expSupplier => 'Supplier';

  @override
  String get expEmployee => 'Employee (paid from pocket)';

  @override
  String get expCategory => 'Category';

  @override
  String get expTags => 'Tags';

  @override
  String get expDate => 'Expense date';

  @override
  String get expDueDate => 'Due date';

  @override
  String get expTotalWithTax => 'Total (incl. tax)';

  @override
  String get expTaxRate => 'Sales tax rate %';

  @override
  String expPreview(String subtotal, String tax) {
    return 'Subtotal $subtotal · Tax $tax';
  }

  @override
  String get expPaymentStatus => 'Payment status';

  @override
  String get expPayAccount => 'Paid from account';

  @override
  String get expPayMethod => 'Method';

  @override
  String get expPayDate => 'Payment date';

  @override
  String get expPayAmount => 'Amount';

  @override
  String get expRecordPayment => 'Record payment';

  @override
  String get expNumber => 'No.';

  @override
  String get expPayee => 'Supplier / employee';

  @override
  String get expStatus => 'Status';

  @override
  String get expTotal => 'Total';

  @override
  String get expOpen => 'Open amount';

  @override
  String get expSubtotal => 'Subtotal';

  @override
  String get expTax => 'Sales tax';

  @override
  String get expPayments => 'Payments';

  @override
  String get expNoPayments => 'No payments yet.';

  @override
  String get expEmpty => 'No expenses in this view.';

  @override
  String get expStatusUnpaid => 'To pay';

  @override
  String get expStatusPaid => 'Paid';

  @override
  String get expStatusEmployeePaid => 'Paid by employee';

  @override
  String get chkTitle => 'Checks';

  @override
  String get chkDirection => 'Direction';

  @override
  String get chkDirReceived => 'Received';

  @override
  String get chkDirIssued => 'Issued';

  @override
  String get chkNumber => 'Check no.';

  @override
  String get chkBank => 'Bank';

  @override
  String get chkFrom => 'Received from';

  @override
  String get chkTo => 'Issued to';

  @override
  String get chkAmount => 'Amount';

  @override
  String get chkDueDate => 'Due date';

  @override
  String get chkAccount => 'Account';

  @override
  String get chkAdd => 'Add check';

  @override
  String get chkStatus => 'Status';

  @override
  String get chkActions => 'Actions';

  @override
  String get chkClear => 'Clear';

  @override
  String get chkBounce => 'Bounced';

  @override
  String get chkChooseAccount =>
      'Choose the cash account the check clears into.';

  @override
  String get chkEmpty => 'No checks in this view.';

  @override
  String get chkStatusPending => 'Pending';

  @override
  String get chkStatusCleared => 'Cleared';

  @override
  String get chkStatusBounced => 'Bounced';

  @override
  String get cashMovementsTitle => 'Manual cash movements';

  @override
  String get cashAccount => 'Account';

  @override
  String get cashDirection => 'Direction';

  @override
  String get cashDirIn => 'In';

  @override
  String get cashDirOut => 'Out';

  @override
  String get cashAmount => 'Amount';

  @override
  String get cashDate => 'Date';

  @override
  String get cashDescription => 'Description';

  @override
  String get cashAddMovement => 'Add movement';

  @override
  String get cashNoMovements => 'No movements for this account.';

  @override
  String get rptExpenseTitle => 'Expenses report';

  @override
  String get rptPaymentTitle => 'Payments report';

  @override
  String get rptCashBankTitle => 'Cash & bank report';

  @override
  String get rptCashFlowTitle => 'Cash flow forecast';

  @override
  String get rptCashFlowMode => 'Forecast period';

  @override
  String get rptCategory => 'Category';

  @override
  String get rptCount => 'Count';

  @override
  String get rptPaid => 'Paid';

  @override
  String get rptOpen => 'Open';

  @override
  String get rptTotal => 'Total';

  @override
  String get rptTotalPaid => 'Total paid';

  @override
  String get rptMethod => 'Method';

  @override
  String get rptInflow => 'Inflow';

  @override
  String get rptOutflow => 'Outflow';

  @override
  String get rptNet => 'Net';

  @override
  String get rptEmpty => 'No data for this period.';

  @override
  String get rptTodayBalance => 'Balance today';

  @override
  String get rptOverdueReceipts => 'Overdue receipts';

  @override
  String get rptOverduePayments => 'Overdue payments';

  @override
  String get rptTwelveWeeks => '12 weeks';

  @override
  String get rptTwelveMonths => '12 months';

  @override
  String get rptPeriod => 'Period';

  @override
  String get rptReceipts => 'Receipts';

  @override
  String get rptPayments => 'Payments';

  @override
  String get rptClosing => 'Closing balance';

  @override
  String get scTitle => 'Stock count';

  @override
  String get scWarehouse => 'Warehouse';

  @override
  String get scNote => 'Count note (optional)';

  @override
  String get scSave => 'Save count';

  @override
  String get scSystem => 'System qty';

  @override
  String get scCounted => 'Counted qty';

  @override
  String get scDifference => 'Difference';

  @override
  String get scEmpty => 'No tracked products.';

  @override
  String scSaved(String lines, String net) {
    return 'Count saved: $lines adjusted line(s), net change $net.';
  }

  @override
  String get pdOpen => 'Details';

  @override
  String get pdTabStock => 'Stock history';

  @override
  String get pdTabPrices => 'Price history';

  @override
  String get pdTabSales => 'Sales';

  @override
  String get pdTabPurchases => 'Purchases';

  @override
  String get pdWhen => 'Date';

  @override
  String get pdWarehouse => 'Warehouse';

  @override
  String get pdType => 'Type';

  @override
  String get pdQuantity => 'Quantity';

  @override
  String get pdReference => 'Reference';

  @override
  String get pdBy => 'By';

  @override
  String get pdInvoice => 'Invoice';

  @override
  String get pdUnitPrice => 'Unit price';

  @override
  String get pdAmount => 'Amount';

  @override
  String get pdDeliveryNote => 'Delivery note';

  @override
  String get pdCounterparty => 'Counterparty';

  @override
  String get pdEmpty => 'No history yet.';

  @override
  String get quoteFormUsdPerUnit => 'USD per 1 unit';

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
  String get authEmailTaken =>
      'This email already has an account. Sign in instead.';

  @override
  String get authMobileTaken =>
      'This mobile number already has an account. Sign in instead.';

  @override
  String get authCheckFailed =>
      'We could not check this now. Leave the field again to retry.';

  @override
  String get authRuleMatch => 'Passwords match';

  @override
  String get gsAgreeAccuracyText =>
      'I certify that the company information I entered is accurate and that I am authorised to act for this organisation.';

  @override
  String get gsAgreeCommLink => 'Electronic Communications Consent';

  @override
  String get gsAgreeCommText =>
      'I agree to receive email, text message and in-app notices from Ayanlab about my account and my tax filings.';

  @override
  String get gsAgreeEsignLink => 'E-Sign Consent';

  @override
  String get gsAgreeEsignText =>
      'I agree to receive and sign records electronically, as described in the E-Sign Consent.';

  @override
  String get gsAgreementsSub =>
      'Read each document and tick it to continue. The button opens when all five are ticked.';

  @override
  String get gsAgreementsTitle => 'One last step';

  @override
  String get gsAgreePrivacyLink => 'Privacy Notice';

  @override
  String get gsAgreePrivacyText =>
      'I have read the Privacy Notice and consent to the processing and sharing of my personal information as described in it.';

  @override
  String get gsAgreeTermsLink => 'Terms of Service';

  @override
  String get gsAgreeTermsText => 'I have read and accept the Terms of Service.';

  @override
  String get gsBack => 'Back';

  @override
  String get gsCheckApproval => 'Organisation approved';

  @override
  String get gsCheckCompany => 'Company profile saved';

  @override
  String get gsCheckDocuments => 'Required documents uploaded';

  @override
  String get gsCheckEmail => 'Email verified';

  @override
  String get gsCheckMobile => 'Mobile verified';

  @override
  String get gsCompanySub =>
      'Enter your legal business details as they appear on your IRS and state filings.';

  @override
  String get gsCompanyTitle => 'Company information';

  @override
  String get gsContinue => 'Continue';

  @override
  String get gsDocOptional => 'Optional';

  @override
  String get gsDocRequired => 'Required';

  @override
  String get gsDocsWebOnly => 'Documents are uploaded on the web app for now.';

  @override
  String get gsDocumentsNeedCompany => 'Save your company information first.';

  @override
  String get gsDocumentsSub =>
      'Upload the required documents on the web app, then submit the organisation for review.';

  @override
  String get gsDocumentsTitle => 'Documents & approval';

  @override
  String get gsEinLocked => 'The EIN cannot be changed after approval.';

  @override
  String get gsEntityCCorporation => 'C corporation';

  @override
  String get gsEntityLLC => 'Limited liability company (LLC)';

  @override
  String get gsEntityNonprofit => 'Nonprofit organisation';

  @override
  String get gsEntityPartnership => 'Partnership';

  @override
  String get gsEntitySCorporation => 'S corporation';

  @override
  String get gsEntitySoleProprietorship => 'Sole proprietorship';

  @override
  String get gsErrEin => 'Enter a 9-digit EIN, for example 12-3456789.';

  @override
  String get gsErrEmail => 'Enter a valid email address.';

  @override
  String gsErrLength(int min, int max) {
    return 'Enter $min to $max characters.';
  }

  @override
  String get gsErrPercent => 'Enter a whole number from 1 to 100.';

  @override
  String get gsErrPhone => 'Enter a valid 10-digit US phone number.';

  @override
  String get gsErrRequired => 'This field is required.';

  @override
  String get gsErrUrl => 'Start with http:// or https://';

  @override
  String get gsErrZip => 'Enter a 5-digit ZIP code or ZIP+4.';

  @override
  String get gsFAddress1 => 'Street address';

  @override
  String get gsFAddress2 => 'Suite / unit (optional)';

  @override
  String get gsFBusinessEmail => 'Business email (optional)';

  @override
  String get gsFCity => 'City';

  @override
  String get gsFDba => 'DBA / trade name (optional)';

  @override
  String get gsFEin => 'EIN (Employer Identification Number)';

  @override
  String get gsFEntityType => 'Entity type';

  @override
  String get gsFIndustry => 'Industry (optional)';

  @override
  String get gsFLegalName => 'Legal business name';

  @override
  String get gsFOwnerName => 'Full name';

  @override
  String get gsFOwnerPercent => 'Ownership percentage';

  @override
  String get gsFOwnerTitle =>
      'Title (for example Owner, CEO or Managing Member)';

  @override
  String get gsFPhone => 'Business phone (US)';

  @override
  String get gsFState => 'State';

  @override
  String get gsFStateFormed => 'State of formation';

  @override
  String get gsFWebsite => 'Website (optional)';

  @override
  String get gsFZip => 'ZIP code';

  @override
  String get gsHomeOpening =>
      'Everything is approved. The workspace opens on your next app start.';

  @override
  String get gsHomeSub =>
      'Finish these steps. The other pages open when all of them are done.';

  @override
  String gsHomeTitle(String name) {
    return 'Welcome, $name';
  }

  @override
  String get gsHomeWaiting =>
      'Your organisation is waiting for approval. You get access as soon as it is approved.';

  @override
  String get gsLockedHint =>
      'Opens after your email, mobile and company are verified and approved';

  @override
  String get gsNavCompany => 'Company';

  @override
  String get gsNavDocuments => 'Documents & approval';

  @override
  String get gsNavHome => 'Getting started';

  @override
  String get gsNavProfile => 'Profile';

  @override
  String get gsNavVerifyEmail => 'Verify email';

  @override
  String get gsNavVerifyMobile => 'Verify mobile';

  @override
  String get gsNo => 'No';

  @override
  String get gsOpen => 'Open';

  @override
  String get gsProfileName => 'Name';

  @override
  String get gsProfileOrg => 'Organisation';

  @override
  String get gsProfileSub => 'Your account details and verification status.';

  @override
  String get gsProfileTitle => 'Profile';

  @override
  String gsReviewStatus(String status) {
    return 'Review status: $status';
  }

  @override
  String get gsSaveContinue => 'Save and continue';

  @override
  String get gsSectionAddress => 'Business address';

  @override
  String get gsSectionContact => 'Contact';

  @override
  String get gsSectionOwner => 'Owner or signatory';

  @override
  String get gsStepAgreements => '3. Agreements';

  @override
  String get gsStepCompany => '2. Company';

  @override
  String get gsSubmitReview => 'Submit for review';

  @override
  String get gsVerifyEmailLabel => 'Email';

  @override
  String get gsVerifyEmailSub =>
      'Enter the 6-digit code we sent to your email address.';

  @override
  String get gsVerifyMobileLabel => 'Mobile';

  @override
  String get gsVerifyMobileSub =>
      'Enter the 6-digit code we sent to your mobile phone.';

  @override
  String get gsYes => 'Yes';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get gsStepOrg => '1. Organisation';

  @override
  String get gsOrgTitle => 'Choose your organisation';

  @override
  String get gsOrgSub =>
      'Join a company that already uses Ayanlab, or create a new organisation. Joining needs the admin\'s approval.';

  @override
  String get gsOrgJoinTitle => 'Join an existing organisation';

  @override
  String get gsOrgSearchHint => 'Organisation name or code';

  @override
  String get gsOrgSearch => 'Search';

  @override
  String get gsOrgNone => 'No approved organisation matches your search.';

  @override
  String get gsOrgRequest => 'Request to join';

  @override
  String get gsOrgCreateTitle => 'Create a new organisation';

  @override
  String get gsOrgCreateSub =>
      'You become the organisation admin. Next you enter the company details.';

  @override
  String get gsOrgCreateButton => 'Create organisation';

  @override
  String gsJoinedPending(String name) {
    return 'Your request to join $name was sent. Access opens once an admin approves it.';
  }

  @override
  String get gsCompanyJoinedNote =>
      'Only the admin of your organisation can edit its company details.';

  @override
  String get gsCompanyEditSub =>
      'Update your legal business details. Changes are checked against the platform rules.';

  @override
  String get gsSaveChanges => 'Save changes';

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
