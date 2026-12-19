// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Nigerian Pidgin (`pcm`).
class AppLocalizationsPcm extends AppLocalizations {
  AppLocalizationsPcm([String locale = 'pcm']) : super(locale);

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
}
