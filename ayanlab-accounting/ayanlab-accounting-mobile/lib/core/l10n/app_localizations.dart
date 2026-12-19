import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ha.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pcm.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sw.dart';
import 'app_localizations_te.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('ha'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('mr'),
    Locale('nl'),
    Locale('pcm'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('sw'),
    Locale('te'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Ayanlab Accounting'**
  String get appName;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Sales tax for small US businesses'**
  String get appTagline;

  /// No description provided for @commonLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get commonLanguage;

  /// No description provided for @commonUnexpectedError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get commonUnexpectedError;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get commonRemove;

  /// No description provided for @commonAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get commonAdd;

  /// No description provided for @commonSelect.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get commonSelect;

  /// No description provided for @commonYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get commonYes;

  /// No description provided for @commonNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get commonNo;

  /// No description provided for @commonNone.
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get commonNone;

  /// No description provided for @commonOnFile.
  ///
  /// In en, this message translates to:
  /// **'On file'**
  String get commonOnFile;

  /// No description provided for @navDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get navDashboard;

  /// No description provided for @navInvoices.
  ///
  /// In en, this message translates to:
  /// **'Invoices'**
  String get navInvoices;

  /// No description provided for @navCustomers.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get navCustomers;

  /// No description provided for @navProducts.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get navProducts;

  /// No description provided for @navReports.
  ///
  /// In en, this message translates to:
  /// **'Sales tax'**
  String get navReports;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @dashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboardTitle;

  /// No description provided for @dashboardOpenReceivable.
  ///
  /// In en, this message translates to:
  /// **'Open receivables'**
  String get dashboardOpenReceivable;

  /// No description provided for @dashboardOpenInvoices.
  ///
  /// In en, this message translates to:
  /// **'Unpaid invoices'**
  String get dashboardOpenInvoices;

  /// No description provided for @dashboardTaxCollected.
  ///
  /// In en, this message translates to:
  /// **'Tax collected (all invoices)'**
  String get dashboardTaxCollected;

  /// No description provided for @statusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get statusDraft;

  /// No description provided for @statusSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get statusSent;

  /// No description provided for @statusPartiallyPaid.
  ///
  /// In en, this message translates to:
  /// **'Partially paid'**
  String get statusPartiallyPaid;

  /// No description provided for @statusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get statusPaid;

  /// No description provided for @statusVoid.
  ///
  /// In en, this message translates to:
  /// **'Void'**
  String get statusVoid;

  /// No description provided for @invoicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoices'**
  String get invoicesTitle;

  /// No description provided for @invoicesNew.
  ///
  /// In en, this message translates to:
  /// **'New invoice'**
  String get invoicesNew;

  /// No description provided for @invoicesColNumber.
  ///
  /// In en, this message translates to:
  /// **'No.'**
  String get invoicesColNumber;

  /// No description provided for @invoicesColDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get invoicesColDate;

  /// No description provided for @invoicesColState.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get invoicesColState;

  /// No description provided for @invoicesColStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get invoicesColStatus;

  /// No description provided for @invoicesColTax.
  ///
  /// In en, this message translates to:
  /// **'Tax'**
  String get invoicesColTax;

  /// No description provided for @invoicesColTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get invoicesColTotal;

  /// No description provided for @invoicesColBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get invoicesColBalance;

  /// No description provided for @invoicesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No invoices yet.'**
  String get invoicesEmpty;

  /// No description provided for @invoicesSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get invoicesSend;

  /// No description provided for @invoicesRecordPayment.
  ///
  /// In en, this message translates to:
  /// **'Record payment'**
  String get invoicesRecordPayment;

  /// No description provided for @invoicesPaymentAmountPrompt.
  ///
  /// In en, this message translates to:
  /// **'Payment amount'**
  String get invoicesPaymentAmountPrompt;

  /// No description provided for @invoiceFormTitle.
  ///
  /// In en, this message translates to:
  /// **'New invoice'**
  String get invoiceFormTitle;

  /// No description provided for @invoiceFormCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get invoiceFormCustomer;

  /// No description provided for @invoiceFormIssueDate.
  ///
  /// In en, this message translates to:
  /// **'Invoice date'**
  String get invoiceFormIssueDate;

  /// No description provided for @invoiceFormColProduct.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get invoiceFormColProduct;

  /// No description provided for @invoiceFormColDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get invoiceFormColDescription;

  /// No description provided for @invoiceFormColQty.
  ///
  /// In en, this message translates to:
  /// **'Qty'**
  String get invoiceFormColQty;

  /// No description provided for @invoiceFormColUnitPrice.
  ///
  /// In en, this message translates to:
  /// **'Unit price'**
  String get invoiceFormColUnitPrice;

  /// No description provided for @invoiceFormColTaxable.
  ///
  /// In en, this message translates to:
  /// **'Taxable'**
  String get invoiceFormColTaxable;

  /// No description provided for @invoiceFormAddLine.
  ///
  /// In en, this message translates to:
  /// **'Add line'**
  String get invoiceFormAddLine;

  /// No description provided for @invoiceFormRemoveLine.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get invoiceFormRemoveLine;

  /// No description provided for @invoiceFormSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get invoiceFormSubtotal;

  /// No description provided for @invoiceFormStateTax.
  ///
  /// In en, this message translates to:
  /// **'State tax'**
  String get invoiceFormStateTax;

  /// No description provided for @invoiceFormLocalTax.
  ///
  /// In en, this message translates to:
  /// **'Local tax'**
  String get invoiceFormLocalTax;

  /// No description provided for @invoiceFormTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get invoiceFormTotal;

  /// No description provided for @invoiceFormTaxHint.
  ///
  /// In en, this message translates to:
  /// **'Select a customer to calculate tax.'**
  String get invoiceFormTaxHint;

  /// No description provided for @invoiceFormSaveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save as draft'**
  String get invoiceFormSaveDraft;

  /// No description provided for @invoiceFormDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get invoiceFormDiscard;

  /// No description provided for @customersTitle.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get customersTitle;

  /// No description provided for @customersAdd.
  ///
  /// In en, this message translates to:
  /// **'Add customer'**
  String get customersAdd;

  /// No description provided for @customersFieldName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get customersFieldName;

  /// No description provided for @customersFieldEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get customersFieldEmail;

  /// No description provided for @customersFieldShipState.
  ///
  /// In en, this message translates to:
  /// **'Shipping state'**
  String get customersFieldShipState;

  /// No description provided for @customersFieldShipCity.
  ///
  /// In en, this message translates to:
  /// **'Shipping city'**
  String get customersFieldShipCity;

  /// No description provided for @customersFieldShipZip.
  ///
  /// In en, this message translates to:
  /// **'ZIP code'**
  String get customersFieldShipZip;

  /// No description provided for @customersFieldExemption.
  ///
  /// In en, this message translates to:
  /// **'Exemption certificate'**
  String get customersFieldExemption;

  /// No description provided for @customersColName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get customersColName;

  /// No description provided for @customersColEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get customersColEmail;

  /// No description provided for @customersColShipState.
  ///
  /// In en, this message translates to:
  /// **'Shipping state'**
  String get customersColShipState;

  /// No description provided for @customersColExempt.
  ///
  /// In en, this message translates to:
  /// **'Exempt'**
  String get customersColExempt;

  /// No description provided for @productsTitle.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get productsTitle;

  /// No description provided for @productsAdd.
  ///
  /// In en, this message translates to:
  /// **'Add product'**
  String get productsAdd;

  /// No description provided for @productsFieldName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get productsFieldName;

  /// No description provided for @productsFieldUnitPrice.
  ///
  /// In en, this message translates to:
  /// **'Unit price'**
  String get productsFieldUnitPrice;

  /// No description provided for @productsFieldTaxable.
  ///
  /// In en, this message translates to:
  /// **'Taxable'**
  String get productsFieldTaxable;

  /// No description provided for @productsColName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get productsColName;

  /// No description provided for @productsColUnitPrice.
  ///
  /// In en, this message translates to:
  /// **'Unit price'**
  String get productsColUnitPrice;

  /// No description provided for @productsColTaxable.
  ///
  /// In en, this message translates to:
  /// **'Taxable'**
  String get productsColTaxable;

  /// No description provided for @reportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sales tax report'**
  String get reportsTitle;

  /// No description provided for @reportsFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get reportsFrom;

  /// No description provided for @reportsTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get reportsTo;

  /// No description provided for @reportsRun.
  ///
  /// In en, this message translates to:
  /// **'Get report'**
  String get reportsRun;

  /// No description provided for @reportsColState.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get reportsColState;

  /// No description provided for @reportsColInvoices.
  ///
  /// In en, this message translates to:
  /// **'Invoices'**
  String get reportsColInvoices;

  /// No description provided for @reportsColSales.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get reportsColSales;

  /// No description provided for @reportsColStateTax.
  ///
  /// In en, this message translates to:
  /// **'State tax'**
  String get reportsColStateTax;

  /// No description provided for @reportsColLocalTax.
  ///
  /// In en, this message translates to:
  /// **'Local tax'**
  String get reportsColLocalTax;

  /// No description provided for @reportsColTotalTax.
  ///
  /// In en, this message translates to:
  /// **'Total tax'**
  String get reportsColTotalTax;

  /// No description provided for @reportsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No data for this period.'**
  String get reportsEmpty;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Business settings'**
  String get settingsTitle;

  /// No description provided for @settingsNote.
  ///
  /// In en, this message translates to:
  /// **'Choose the states where you must collect sales tax.'**
  String get settingsNote;

  /// No description provided for @settingsFieldName.
  ///
  /// In en, this message translates to:
  /// **'Business name'**
  String get settingsFieldName;

  /// No description provided for @settingsFieldState.
  ///
  /// In en, this message translates to:
  /// **'Home state (2 letters)'**
  String get settingsFieldState;

  /// No description provided for @settingsFieldNexus.
  ///
  /// In en, this message translates to:
  /// **'Sales tax states (comma separated)'**
  String get settingsFieldNexus;

  /// No description provided for @settingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved: {name} · {state} · sales tax states: {nexus}'**
  String settingsSaved(String name, String nexus, String state);

  /// No description provided for @invoiceFormProductOptional.
  ///
  /// In en, this message translates to:
  /// **'Product (optional)'**
  String get invoiceFormProductOptional;

  /// No description provided for @invoiceFormSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get invoiceFormSaving;

  /// No description provided for @mobilePaymentRecorded.
  ///
  /// In en, this message translates to:
  /// **'{number}: {amount} collected'**
  String mobilePaymentRecorded(String amount, String number);

  /// No description provided for @mobileLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load: {error}'**
  String mobileLoadFailed(String error);

  /// No description provided for @mobileInvoiceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{date} · {state} · tax {tax}'**
  String mobileInvoiceSubtitle(String date, String state, String tax);

  /// No description provided for @dashboardPanelReceivables.
  ///
  /// In en, this message translates to:
  /// **'Receivables'**
  String get dashboardPanelReceivables;

  /// No description provided for @dashboardPanelTax.
  ///
  /// In en, this message translates to:
  /// **'Sales tax'**
  String get dashboardPanelTax;

  /// No description provided for @dashboardGaugeCollected.
  ///
  /// In en, this message translates to:
  /// **'Collected'**
  String get dashboardGaugeCollected;

  /// No description provided for @dashboardGaugeOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get dashboardGaugeOverdue;

  /// No description provided for @dashboardStatUnpaid.
  ///
  /// In en, this message translates to:
  /// **'Unpaid balance'**
  String get dashboardStatUnpaid;

  /// No description provided for @dashboardStatOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue balance'**
  String get dashboardStatOverdue;

  /// No description provided for @dashboardStatInvoices.
  ///
  /// In en, this message translates to:
  /// **'Invoices issued'**
  String get dashboardStatInvoices;

  /// No description provided for @dashboardStatTax.
  ///
  /// In en, this message translates to:
  /// **'Tax on issued invoices'**
  String get dashboardStatTax;

  /// No description provided for @dashboardPanelCollections.
  ///
  /// In en, this message translates to:
  /// **'Expected collections'**
  String get dashboardPanelCollections;

  /// No description provided for @dashboardPanelMonthly.
  ///
  /// In en, this message translates to:
  /// **'Invoiced vs collected'**
  String get dashboardPanelMonthly;

  /// No description provided for @dashboardPanelTaxStates.
  ///
  /// In en, this message translates to:
  /// **'Sales tax by state'**
  String get dashboardPanelTaxStates;

  /// No description provided for @dashboardKpiOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get dashboardKpiOverdue;

  /// No description provided for @dashboardKpiCollected.
  ///
  /// In en, this message translates to:
  /// **'Collected'**
  String get dashboardKpiCollected;

  /// No description provided for @dashboardKpiUnpaid.
  ///
  /// In en, this message translates to:
  /// **'Unpaid'**
  String get dashboardKpiUnpaid;

  /// No description provided for @dashboardChartWeekTitle.
  ///
  /// In en, this message translates to:
  /// **'Next 12 weeks, by due date'**
  String get dashboardChartWeekTitle;

  /// No description provided for @dashboardChartOverdueBucket.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get dashboardChartOverdueBucket;

  /// No description provided for @dashboardLegendInvoiced.
  ///
  /// In en, this message translates to:
  /// **'Invoiced'**
  String get dashboardLegendInvoiced;

  /// No description provided for @dashboardLegendCollected.
  ///
  /// In en, this message translates to:
  /// **'Collected'**
  String get dashboardLegendCollected;

  /// No description provided for @dashboardLegendExpected.
  ///
  /// In en, this message translates to:
  /// **'Expected'**
  String get dashboardLegendExpected;

  /// No description provided for @dashboardNoData.
  ///
  /// In en, this message translates to:
  /// **'No data yet.'**
  String get dashboardNoData;

  /// No description provided for @dashboardStateUnknown.
  ///
  /// In en, this message translates to:
  /// **'No state'**
  String get dashboardStateUnknown;

  /// No description provided for @settingsAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get settingsAccountTitle;

  /// No description provided for @settingsAccountNote.
  ///
  /// In en, this message translates to:
  /// **'Workspace profile for this account. Sign-in is not connected yet.'**
  String get settingsAccountNote;

  /// No description provided for @settingsBusinessTitle.
  ///
  /// In en, this message translates to:
  /// **'Business details'**
  String get settingsBusinessTitle;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsOpen.
  ///
  /// In en, this message translates to:
  /// **'Open notifications'**
  String get notificationsOpen;

  /// No description provided for @notificationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No overdue invoices.'**
  String get notificationsEmpty;

  /// No description provided for @notificationsOverdue.
  ///
  /// In en, this message translates to:
  /// **'{number} is overdue: {amount} due'**
  String notificationsOverdue(String amount, String number);

  /// No description provided for @navStockGroup.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get navStockGroup;

  /// No description provided for @navWarehouses.
  ///
  /// In en, this message translates to:
  /// **'Warehouses'**
  String get navWarehouses;

  /// No description provided for @navTransfers.
  ///
  /// In en, this message translates to:
  /// **'Transfers'**
  String get navTransfers;

  /// No description provided for @navDeliveriesOut.
  ///
  /// In en, this message translates to:
  /// **'Outgoing deliveries'**
  String get navDeliveriesOut;

  /// No description provided for @navDeliveriesIn.
  ///
  /// In en, this message translates to:
  /// **'Incoming deliveries'**
  String get navDeliveriesIn;

  /// No description provided for @navPriceLists.
  ///
  /// In en, this message translates to:
  /// **'Price lists'**
  String get navPriceLists;

  /// No description provided for @navMovements.
  ///
  /// In en, this message translates to:
  /// **'Stock history'**
  String get navMovements;

  /// No description provided for @navStockReport.
  ///
  /// In en, this message translates to:
  /// **'Stock report'**
  String get navStockReport;

  /// No description provided for @stockProductsTitle.
  ///
  /// In en, this message translates to:
  /// **'Products & services'**
  String get stockProductsTitle;

  /// No description provided for @stockWarehousesTitle.
  ///
  /// In en, this message translates to:
  /// **'Warehouses'**
  String get stockWarehousesTitle;

  /// No description provided for @stockTransfersTitle.
  ///
  /// In en, this message translates to:
  /// **'Warehouse transfers'**
  String get stockTransfersTitle;

  /// No description provided for @stockDeliveriesOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Outgoing delivery notes'**
  String get stockDeliveriesOutTitle;

  /// No description provided for @stockDeliveriesInTitle.
  ///
  /// In en, this message translates to:
  /// **'Incoming delivery notes'**
  String get stockDeliveriesInTitle;

  /// No description provided for @stockPriceListsTitle.
  ///
  /// In en, this message translates to:
  /// **'Price lists'**
  String get stockPriceListsTitle;

  /// No description provided for @stockHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Stock history'**
  String get stockHistoryTitle;

  /// No description provided for @stockReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Stock on hand'**
  String get stockReportTitle;

  /// No description provided for @stockHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No stock movements yet.'**
  String get stockHistoryEmpty;

  /// No description provided for @stockFieldSku.
  ///
  /// In en, this message translates to:
  /// **'SKU'**
  String get stockFieldSku;

  /// No description provided for @stockFieldBarcode.
  ///
  /// In en, this message translates to:
  /// **'Barcode'**
  String get stockFieldBarcode;

  /// No description provided for @stockFieldCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get stockFieldCategory;

  /// No description provided for @stockFieldUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit of measure'**
  String get stockFieldUnit;

  /// No description provided for @stockFieldPurchasePrice.
  ///
  /// In en, this message translates to:
  /// **'Purchase price'**
  String get stockFieldPurchasePrice;

  /// No description provided for @stockFieldTrack.
  ///
  /// In en, this message translates to:
  /// **'Track stock'**
  String get stockFieldTrack;

  /// No description provided for @stockFieldOpeningStock.
  ///
  /// In en, this message translates to:
  /// **'Opening stock'**
  String get stockFieldOpeningStock;

  /// No description provided for @stockFieldOpeningWarehouse.
  ///
  /// In en, this message translates to:
  /// **'Opening stock warehouse'**
  String get stockFieldOpeningWarehouse;

  /// No description provided for @stockFieldCritical.
  ///
  /// In en, this message translates to:
  /// **'Critical stock level'**
  String get stockFieldCritical;

  /// No description provided for @stockFieldCriticalAlert.
  ///
  /// In en, this message translates to:
  /// **'Alert when stock is low'**
  String get stockFieldCriticalAlert;

  /// No description provided for @stockChooseWarehouse.
  ///
  /// In en, this message translates to:
  /// **'Choose warehouse'**
  String get stockChooseWarehouse;

  /// No description provided for @stockChooseCustomer.
  ///
  /// In en, this message translates to:
  /// **'Choose customer'**
  String get stockChooseCustomer;

  /// No description provided for @stockChooseProduct.
  ///
  /// In en, this message translates to:
  /// **'Choose product'**
  String get stockChooseProduct;

  /// No description provided for @stockAddWarehouse.
  ///
  /// In en, this message translates to:
  /// **'Add warehouse'**
  String get stockAddWarehouse;

  /// No description provided for @stockFieldWarehouseName.
  ///
  /// In en, this message translates to:
  /// **'Warehouse name'**
  String get stockFieldWarehouseName;

  /// No description provided for @stockFieldAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get stockFieldAddress;

  /// No description provided for @stockFieldState.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get stockFieldState;

  /// No description provided for @stockFieldFromWarehouse.
  ///
  /// In en, this message translates to:
  /// **'From warehouse'**
  String get stockFieldFromWarehouse;

  /// No description provided for @stockFieldToWarehouse.
  ///
  /// In en, this message translates to:
  /// **'To warehouse'**
  String get stockFieldToWarehouse;

  /// No description provided for @stockFieldDeliveredBy.
  ///
  /// In en, this message translates to:
  /// **'Delivered by'**
  String get stockFieldDeliveredBy;

  /// No description provided for @stockFieldReceivedBy.
  ///
  /// In en, this message translates to:
  /// **'Received by'**
  String get stockFieldReceivedBy;

  /// No description provided for @stockFieldIssueDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get stockFieldIssueDate;

  /// No description provided for @stockCreateTransfer.
  ///
  /// In en, this message translates to:
  /// **'Create transfer'**
  String get stockCreateTransfer;

  /// No description provided for @stockFieldShipFrom.
  ///
  /// In en, this message translates to:
  /// **'Ship from warehouse'**
  String get stockFieldShipFrom;

  /// No description provided for @stockFieldReceiveInto.
  ///
  /// In en, this message translates to:
  /// **'Receive into warehouse'**
  String get stockFieldReceiveInto;

  /// No description provided for @stockFieldCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get stockFieldCustomer;

  /// No description provided for @stockFieldCounterpartyOut.
  ///
  /// In en, this message translates to:
  /// **'Customer name'**
  String get stockFieldCounterpartyOut;

  /// No description provided for @stockFieldCounterpartyIn.
  ///
  /// In en, this message translates to:
  /// **'Supplier name'**
  String get stockFieldCounterpartyIn;

  /// No description provided for @stockFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get stockFieldTitle;

  /// No description provided for @stockFieldShipAddress.
  ///
  /// In en, this message translates to:
  /// **'Shipping address'**
  String get stockFieldShipAddress;

  /// No description provided for @stockFieldCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get stockFieldCity;

  /// No description provided for @stockFieldZip.
  ///
  /// In en, this message translates to:
  /// **'ZIP code'**
  String get stockFieldZip;

  /// No description provided for @stockFieldDeliveryMethod.
  ///
  /// In en, this message translates to:
  /// **'Shipping method'**
  String get stockFieldDeliveryMethod;

  /// No description provided for @stockMethodCarrier.
  ///
  /// In en, this message translates to:
  /// **'Carrier'**
  String get stockMethodCarrier;

  /// No description provided for @stockMethodCourier.
  ///
  /// In en, this message translates to:
  /// **'Courier'**
  String get stockMethodCourier;

  /// No description provided for @stockFieldDriver.
  ///
  /// In en, this message translates to:
  /// **'Driver name'**
  String get stockFieldDriver;

  /// No description provided for @stockFieldVehiclePlate.
  ///
  /// In en, this message translates to:
  /// **'Vehicle plate'**
  String get stockFieldVehiclePlate;

  /// No description provided for @stockCreateDeliveryOut.
  ///
  /// In en, this message translates to:
  /// **'Create outgoing delivery note'**
  String get stockCreateDeliveryOut;

  /// No description provided for @stockCreateDeliveryIn.
  ///
  /// In en, this message translates to:
  /// **'Create incoming delivery note'**
  String get stockCreateDeliveryIn;

  /// No description provided for @stockFieldListName.
  ///
  /// In en, this message translates to:
  /// **'Price list name'**
  String get stockFieldListName;

  /// No description provided for @stockFieldScope.
  ///
  /// In en, this message translates to:
  /// **'Discount applies to'**
  String get stockFieldScope;

  /// No description provided for @stockScopeAll.
  ///
  /// In en, this message translates to:
  /// **'All products'**
  String get stockScopeAll;

  /// No description provided for @stockScopeCategory.
  ///
  /// In en, this message translates to:
  /// **'A category'**
  String get stockScopeCategory;

  /// No description provided for @stockScopeSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected products'**
  String get stockScopeSelected;

  /// No description provided for @stockFieldBulkDiscount.
  ///
  /// In en, this message translates to:
  /// **'Discount %'**
  String get stockFieldBulkDiscount;

  /// No description provided for @stockColSelect.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get stockColSelect;

  /// No description provided for @stockColDiscount.
  ///
  /// In en, this message translates to:
  /// **'Discount %'**
  String get stockColDiscount;

  /// No description provided for @stockColNewPrice.
  ///
  /// In en, this message translates to:
  /// **'New price'**
  String get stockColNewPrice;

  /// No description provided for @stockCreatePriceList.
  ///
  /// In en, this message translates to:
  /// **'Create price list'**
  String get stockCreatePriceList;

  /// No description provided for @stockColProduct.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get stockColProduct;

  /// No description provided for @stockColQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get stockColQuantity;

  /// No description provided for @stockAddLine.
  ///
  /// In en, this message translates to:
  /// **'Add line'**
  String get stockAddLine;

  /// No description provided for @stockColNumber.
  ///
  /// In en, this message translates to:
  /// **'Number'**
  String get stockColNumber;

  /// No description provided for @stockColDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get stockColDate;

  /// No description provided for @stockColFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get stockColFrom;

  /// No description provided for @stockColTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get stockColTo;

  /// No description provided for @stockColMovement.
  ///
  /// In en, this message translates to:
  /// **'Movement'**
  String get stockColMovement;

  /// No description provided for @stockColWarehouse.
  ///
  /// In en, this message translates to:
  /// **'Warehouse'**
  String get stockColWarehouse;

  /// No description provided for @stockColCounterparty.
  ///
  /// In en, this message translates to:
  /// **'Customer / supplier'**
  String get stockColCounterparty;

  /// No description provided for @stockColSku.
  ///
  /// In en, this message translates to:
  /// **'SKU'**
  String get stockColSku;

  /// No description provided for @stockColProductCode.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get stockColProductCode;

  /// No description provided for @stockColOnHand.
  ///
  /// In en, this message translates to:
  /// **'On hand'**
  String get stockColOnHand;

  /// No description provided for @stockColCostValue.
  ///
  /// In en, this message translates to:
  /// **'Cost value'**
  String get stockColCostValue;

  /// No description provided for @stockColSaleValue.
  ///
  /// In en, this message translates to:
  /// **'Sale value'**
  String get stockColSaleValue;

  /// No description provided for @stockColProfit.
  ///
  /// In en, this message translates to:
  /// **'Potential profit'**
  String get stockColProfit;

  /// No description provided for @stockTotalSaleValue.
  ///
  /// In en, this message translates to:
  /// **'Estimated sales value'**
  String get stockTotalSaleValue;

  /// No description provided for @stockTotalCostValue.
  ///
  /// In en, this message translates to:
  /// **'Estimated cost value'**
  String get stockTotalCostValue;

  /// No description provided for @stockTotalProfit.
  ///
  /// In en, this message translates to:
  /// **'Potential profit'**
  String get stockTotalProfit;

  /// No description provided for @stockUnitEach.
  ///
  /// In en, this message translates to:
  /// **'Each'**
  String get stockUnitEach;

  /// No description provided for @stockUnitBox.
  ///
  /// In en, this message translates to:
  /// **'Box'**
  String get stockUnitBox;

  /// No description provided for @stockUnitPair.
  ///
  /// In en, this message translates to:
  /// **'Pair'**
  String get stockUnitPair;

  /// No description provided for @stockUnitPound.
  ///
  /// In en, this message translates to:
  /// **'Pound'**
  String get stockUnitPound;

  /// No description provided for @stockUnitKilogram.
  ///
  /// In en, this message translates to:
  /// **'Kilogram'**
  String get stockUnitKilogram;

  /// No description provided for @stockUnitLiter.
  ///
  /// In en, this message translates to:
  /// **'Liter'**
  String get stockUnitLiter;

  /// No description provided for @stockUnitHour.
  ///
  /// In en, this message translates to:
  /// **'Hour'**
  String get stockUnitHour;

  /// No description provided for @stockTypeOpening.
  ///
  /// In en, this message translates to:
  /// **'Opening stock'**
  String get stockTypeOpening;

  /// No description provided for @stockTypeDeliveryOut.
  ///
  /// In en, this message translates to:
  /// **'Outgoing delivery'**
  String get stockTypeDeliveryOut;

  /// No description provided for @stockTypeDeliveryIn.
  ///
  /// In en, this message translates to:
  /// **'Incoming delivery'**
  String get stockTypeDeliveryIn;

  /// No description provided for @stockTypeTransferOut.
  ///
  /// In en, this message translates to:
  /// **'Transfer out'**
  String get stockTypeTransferOut;

  /// No description provided for @stockTypeTransferIn.
  ///
  /// In en, this message translates to:
  /// **'Transfer in'**
  String get stockTypeTransferIn;

  /// No description provided for @navCash.
  ///
  /// In en, this message translates to:
  /// **'Cash & banks'**
  String get navCash;

  /// No description provided for @navTemplates.
  ///
  /// In en, this message translates to:
  /// **'Templates'**
  String get navTemplates;

  /// No description provided for @cashTitle.
  ///
  /// In en, this message translates to:
  /// **'Cash & banks'**
  String get cashTitle;

  /// No description provided for @cashReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Cash / bank report'**
  String get cashReportTitle;

  /// No description provided for @cashAccountsTitle.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get cashAccountsTitle;

  /// No description provided for @cashPeriodDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get cashPeriodDay;

  /// No description provided for @cashPeriodWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get cashPeriodWeek;

  /// No description provided for @cashPeriodMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get cashPeriodMonth;

  /// No description provided for @cashPeriodYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get cashPeriodYear;

  /// No description provided for @cashTotalInflow.
  ///
  /// In en, this message translates to:
  /// **'Total cash in'**
  String get cashTotalInflow;

  /// No description provided for @cashTotalBalance.
  ///
  /// In en, this message translates to:
  /// **'Total balance'**
  String get cashTotalBalance;

  /// No description provided for @cashColName.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get cashColName;

  /// No description provided for @cashColType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get cashColType;

  /// No description provided for @cashColInflow.
  ///
  /// In en, this message translates to:
  /// **'Cash in'**
  String get cashColInflow;

  /// No description provided for @cashColBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get cashColBalance;

  /// No description provided for @cashReportEmpty.
  ///
  /// In en, this message translates to:
  /// **'No accounts yet.'**
  String get cashReportEmpty;

  /// No description provided for @cashTypeCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get cashTypeCash;

  /// No description provided for @cashTypeBank.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get cashTypeBank;

  /// No description provided for @cashFieldName.
  ///
  /// In en, this message translates to:
  /// **'Account name'**
  String get cashFieldName;

  /// No description provided for @cashFieldType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get cashFieldType;

  /// No description provided for @cashFieldCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get cashFieldCurrency;

  /// No description provided for @cashFieldOpeningBalance.
  ///
  /// In en, this message translates to:
  /// **'Opening balance'**
  String get cashFieldOpeningBalance;

  /// No description provided for @cashFieldOpeningDate.
  ///
  /// In en, this message translates to:
  /// **'Opening date'**
  String get cashFieldOpeningDate;

  /// No description provided for @cashAdd.
  ///
  /// In en, this message translates to:
  /// **'Save account'**
  String get cashAdd;

  /// No description provided for @cashColCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get cashColCurrency;

  /// No description provided for @cashColOpening.
  ///
  /// In en, this message translates to:
  /// **'Opening balance'**
  String get cashColOpening;

  /// No description provided for @cashColOpeningDate.
  ///
  /// In en, this message translates to:
  /// **'Opening date'**
  String get cashColOpeningDate;

  /// No description provided for @cashColActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get cashColActive;

  /// No description provided for @cashDeactivate.
  ///
  /// In en, this message translates to:
  /// **'Deactivate'**
  String get cashDeactivate;

  /// No description provided for @cashActivate.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get cashActivate;

  /// No description provided for @cashEmpty.
  ///
  /// In en, this message translates to:
  /// **'No accounts yet.'**
  String get cashEmpty;

  /// No description provided for @templatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Document templates'**
  String get templatesTitle;

  /// No description provided for @templatesTypeInvoice.
  ///
  /// In en, this message translates to:
  /// **'Invoice templates'**
  String get templatesTypeInvoice;

  /// No description provided for @templatesTypeQuote.
  ///
  /// In en, this message translates to:
  /// **'Quote templates'**
  String get templatesTypeQuote;

  /// No description provided for @templatesFieldName.
  ///
  /// In en, this message translates to:
  /// **'Template name'**
  String get templatesFieldName;

  /// No description provided for @templatesFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Document title'**
  String get templatesFieldTitle;

  /// No description provided for @templatesFieldHeader.
  ///
  /// In en, this message translates to:
  /// **'Header note'**
  String get templatesFieldHeader;

  /// No description provided for @templatesFieldFooter.
  ///
  /// In en, this message translates to:
  /// **'Footer note'**
  String get templatesFieldFooter;

  /// No description provided for @templatesFieldTaxBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Show tax breakdown'**
  String get templatesFieldTaxBreakdown;

  /// No description provided for @templatesFieldDefault.
  ///
  /// In en, this message translates to:
  /// **'Set as default'**
  String get templatesFieldDefault;

  /// No description provided for @templatesAdd.
  ///
  /// In en, this message translates to:
  /// **'Save template'**
  String get templatesAdd;

  /// No description provided for @templatesColName.
  ///
  /// In en, this message translates to:
  /// **'Template'**
  String get templatesColName;

  /// No description provided for @templatesColTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get templatesColTitle;

  /// No description provided for @templatesColFooter.
  ///
  /// In en, this message translates to:
  /// **'Footer note'**
  String get templatesColFooter;

  /// No description provided for @templatesColTaxBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Tax breakdown'**
  String get templatesColTaxBreakdown;

  /// No description provided for @templatesColDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get templatesColDefault;

  /// No description provided for @templatesDefaultBadge.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get templatesDefaultBadge;

  /// No description provided for @templatesMakeDefault.
  ///
  /// In en, this message translates to:
  /// **'Make default'**
  String get templatesMakeDefault;

  /// No description provided for @templatesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No templates yet.'**
  String get templatesEmpty;

  /// No description provided for @navQuotes.
  ///
  /// In en, this message translates to:
  /// **'Quotes'**
  String get navQuotes;

  /// No description provided for @quotesTitle.
  ///
  /// In en, this message translates to:
  /// **'Quotes'**
  String get quotesTitle;

  /// No description provided for @quotesNew.
  ///
  /// In en, this message translates to:
  /// **'New quote'**
  String get quotesNew;

  /// No description provided for @quotesFormTitle.
  ///
  /// In en, this message translates to:
  /// **'New quote'**
  String get quotesFormTitle;

  /// No description provided for @quotesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No quotes yet.'**
  String get quotesEmpty;

  /// No description provided for @quotesColNumber.
  ///
  /// In en, this message translates to:
  /// **'Quote'**
  String get quotesColNumber;

  /// No description provided for @quotesColCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get quotesColCustomer;

  /// No description provided for @quotesColDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get quotesColDate;

  /// No description provided for @quotesColStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get quotesColStatus;

  /// No description provided for @quotesColTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get quotesColTotal;

  /// No description provided for @quotesColProduct.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get quotesColProduct;

  /// No description provided for @quotesColDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get quotesColDescription;

  /// No description provided for @quotesColQty.
  ///
  /// In en, this message translates to:
  /// **'Qty'**
  String get quotesColQty;

  /// No description provided for @quotesColUnitPrice.
  ///
  /// In en, this message translates to:
  /// **'Unit price'**
  String get quotesColUnitPrice;

  /// No description provided for @quotesColTaxable.
  ///
  /// In en, this message translates to:
  /// **'Taxable'**
  String get quotesColTaxable;

  /// No description provided for @quotesStatusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get quotesStatusDraft;

  /// No description provided for @quotesStatusSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get quotesStatusSent;

  /// No description provided for @quotesStatusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get quotesStatusAccepted;

  /// No description provided for @quotesStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get quotesStatusRejected;

  /// No description provided for @quotesStatusConverted.
  ///
  /// In en, this message translates to:
  /// **'Converted to invoice'**
  String get quotesStatusConverted;

  /// No description provided for @quotesSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get quotesSend;

  /// No description provided for @quotesAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get quotesAccept;

  /// No description provided for @quotesReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get quotesReject;

  /// No description provided for @quotesConvert.
  ///
  /// In en, this message translates to:
  /// **'Convert to invoice'**
  String get quotesConvert;

  /// No description provided for @quotesConvertedNote.
  ///
  /// In en, this message translates to:
  /// **'Invoiced'**
  String get quotesConvertedNote;

  /// No description provided for @quotesFieldCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get quotesFieldCustomer;

  /// No description provided for @quotesFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Quote title'**
  String get quotesFieldTitle;

  /// No description provided for @quotesFieldIssueDate.
  ///
  /// In en, this message translates to:
  /// **'Issue date'**
  String get quotesFieldIssueDate;

  /// No description provided for @quotesFieldValidUntil.
  ///
  /// In en, this message translates to:
  /// **'Valid until'**
  String get quotesFieldValidUntil;

  /// No description provided for @quotesFieldConditions.
  ///
  /// In en, this message translates to:
  /// **'Conditions'**
  String get quotesFieldConditions;

  /// No description provided for @quotesAddLine.
  ///
  /// In en, this message translates to:
  /// **'Add line'**
  String get quotesAddLine;

  /// No description provided for @quotesTotalEstimate.
  ///
  /// In en, this message translates to:
  /// **'Estimated total'**
  String get quotesTotalEstimate;

  /// No description provided for @quotesSave.
  ///
  /// In en, this message translates to:
  /// **'Save quote'**
  String get quotesSave;

  /// No description provided for @quotesConvertedMsg.
  ///
  /// In en, this message translates to:
  /// **'Converted to invoice'**
  String get quotesConvertedMsg;

  /// No description provided for @navSalesReport.
  ///
  /// In en, this message translates to:
  /// **'Sales report'**
  String get navSalesReport;

  /// No description provided for @navCollectionsReport.
  ///
  /// In en, this message translates to:
  /// **'Collections report'**
  String get navCollectionsReport;

  /// No description provided for @navIncomeReport.
  ///
  /// In en, this message translates to:
  /// **'Income & expense'**
  String get navIncomeReport;

  /// No description provided for @salesReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Sales report'**
  String get salesReportTitle;

  /// No description provided for @salesReportWithTax.
  ///
  /// In en, this message translates to:
  /// **'Taxes included'**
  String get salesReportWithTax;

  /// No description provided for @salesReportWithoutTax.
  ///
  /// In en, this message translates to:
  /// **'Taxes excluded'**
  String get salesReportWithoutTax;

  /// No description provided for @salesReportColAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get salesReportColAmount;

  /// No description provided for @salesReportEmpty.
  ///
  /// In en, this message translates to:
  /// **'No invoices in this period.'**
  String get salesReportEmpty;

  /// No description provided for @salesReportTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get salesReportTotal;

  /// No description provided for @collectionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Collections report'**
  String get collectionsTitle;

  /// No description provided for @collectionsUnplanned.
  ///
  /// In en, this message translates to:
  /// **'Unplanned'**
  String get collectionsUnplanned;

  /// No description provided for @collectionsOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get collectionsOverdue;

  /// No description provided for @collectionsCollected.
  ///
  /// In en, this message translates to:
  /// **'Collected in period'**
  String get collectionsCollected;

  /// No description provided for @collectionsAvgOverdue.
  ///
  /// In en, this message translates to:
  /// **'Avg. overdue'**
  String get collectionsAvgOverdue;

  /// No description provided for @collectionsDays.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get collectionsDays;

  /// No description provided for @collectionsColBucket.
  ///
  /// In en, this message translates to:
  /// **'Bucket'**
  String get collectionsColBucket;

  /// No description provided for @collectionsColCount.
  ///
  /// In en, this message translates to:
  /// **'Invoices'**
  String get collectionsColCount;

  /// No description provided for @collectionsColAmount.
  ///
  /// In en, this message translates to:
  /// **'Open balance'**
  String get collectionsColAmount;

  /// No description provided for @collectionsBucketUnplanned.
  ///
  /// In en, this message translates to:
  /// **'Unplanned (no due date)'**
  String get collectionsBucketUnplanned;

  /// No description provided for @collectionsBucketCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get collectionsBucketCurrent;

  /// No description provided for @collectionsBucketDays130.
  ///
  /// In en, this message translates to:
  /// **'1–30 days overdue'**
  String get collectionsBucketDays130;

  /// No description provided for @collectionsBucketDays3160.
  ///
  /// In en, this message translates to:
  /// **'31–60 days overdue'**
  String get collectionsBucketDays3160;

  /// No description provided for @collectionsBucketDays6190.
  ///
  /// In en, this message translates to:
  /// **'61–90 days overdue'**
  String get collectionsBucketDays6190;

  /// No description provided for @collectionsBucketDays91120.
  ///
  /// In en, this message translates to:
  /// **'91–120 days overdue'**
  String get collectionsBucketDays91120;

  /// No description provided for @collectionsBucketDays120Plus.
  ///
  /// In en, this message translates to:
  /// **'120+ days overdue'**
  String get collectionsBucketDays120Plus;

  /// No description provided for @incomeReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Income & expense report'**
  String get incomeReportTitle;

  /// No description provided for @incomeReportIncome.
  ///
  /// In en, this message translates to:
  /// **'Income (invoiced)'**
  String get incomeReportIncome;

  /// No description provided for @incomeReportCollected.
  ///
  /// In en, this message translates to:
  /// **'Collected'**
  String get incomeReportCollected;

  /// No description provided for @incomeReportExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get incomeReportExpenses;

  /// No description provided for @incomeReportNoExpenseModule.
  ///
  /// In en, this message translates to:
  /// **'Expense tracking is not available yet, so expenses are not included.'**
  String get incomeReportNoExpenseModule;

  /// No description provided for @navReportsHub.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get navReportsHub;

  /// No description provided for @navGroupSales.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get navGroupSales;

  /// No description provided for @navGroupFinance.
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get navGroupFinance;

  /// No description provided for @navGroupStock.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get navGroupStock;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use your Ayanlab platform account.'**
  String get loginSubtitle;

  /// No description provided for @loginEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get loginEmail;

  /// No description provided for @loginPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get loginPassword;

  /// No description provided for @loginSubmit.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginSubmit;

  /// No description provided for @loginSigningIn.
  ///
  /// In en, this message translates to:
  /// **'Signing in…'**
  String get loginSigningIn;

  /// No description provided for @loginFailed.
  ///
  /// In en, this message translates to:
  /// **'Invalid email or password.'**
  String get loginFailed;

  /// No description provided for @loginLoadingPermissions.
  ///
  /// In en, this message translates to:
  /// **'Loading your access…'**
  String get loginLoadingPermissions;

  /// No description provided for @navLogout.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get navLogout;

  /// No description provided for @authCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get authCreateAccount;

  /// No description provided for @authHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign in'**
  String get authHaveAccount;

  /// No description provided for @authForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get authForgotPassword;

  /// No description provided for @authForgotUsername.
  ///
  /// In en, this message translates to:
  /// **'Forgot username?'**
  String get authForgotUsername;

  /// No description provided for @authSignupTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get authSignupTitle;

  /// No description provided for @authSignupSub.
  ///
  /// In en, this message translates to:
  /// **'Your administrator assigns your access after you join.'**
  String get authSignupSub;

  /// No description provided for @authFirstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get authFirstName;

  /// No description provided for @authLastName.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get authLastName;

  /// No description provided for @authPhone.
  ///
  /// In en, this message translates to:
  /// **'Mobile phone (US)'**
  String get authPhone;

  /// No description provided for @authConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get authConfirmPassword;

  /// No description provided for @authPasswordShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters.'**
  String get authPasswordShort;

  /// No description provided for @authPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get authPasswordMismatch;

  /// No description provided for @authSignupDone.
  ///
  /// In en, this message translates to:
  /// **'Account created. Check your email to confirm it, then sign in.'**
  String get authSignupDone;

  /// No description provided for @authForgotTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset your password'**
  String get authForgotTitle;

  /// No description provided for @authForgotSub.
  ///
  /// In en, this message translates to:
  /// **'Enter your email or mobile. If an account exists, we send a reset link.'**
  String get authForgotSub;

  /// No description provided for @authSendLink.
  ///
  /// In en, this message translates to:
  /// **'Send reset link'**
  String get authSendLink;

  /// No description provided for @authSentGeneric.
  ///
  /// In en, this message translates to:
  /// **'If an account exists, we sent instructions to it. Open the link in your email, or paste the code below.'**
  String get authSentGeneric;

  /// No description provided for @authEmailOrPhone.
  ///
  /// In en, this message translates to:
  /// **'Email or mobile'**
  String get authEmailOrPhone;

  /// No description provided for @authBackToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to sign in'**
  String get authBackToLogin;

  /// No description provided for @authResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a new password'**
  String get authResetTitle;

  /// No description provided for @authResetSub.
  ///
  /// In en, this message translates to:
  /// **'Paste the code from your email and choose a new password.'**
  String get authResetSub;

  /// No description provided for @authResetToken.
  ///
  /// In en, this message translates to:
  /// **'Reset code'**
  String get authResetToken;

  /// No description provided for @authNewPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get authNewPassword;

  /// No description provided for @authResetSubmit.
  ///
  /// In en, this message translates to:
  /// **'Set new password'**
  String get authResetSubmit;

  /// No description provided for @authResetDone.
  ///
  /// In en, this message translates to:
  /// **'Password updated. Sign in with your new password.'**
  String get authResetDone;

  /// No description provided for @authUsernameTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot your username?'**
  String get authUsernameTitle;

  /// No description provided for @authUsernameSub.
  ///
  /// In en, this message translates to:
  /// **'Enter your email or mobile. We send your sign-in email to the address on file.'**
  String get authUsernameSub;

  /// No description provided for @authUsernameSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send username'**
  String get authUsernameSubmit;

  /// No description provided for @authUsernameSent.
  ///
  /// In en, this message translates to:
  /// **'If an account exists, we sent the username to it.'**
  String get authUsernameSent;

  /// No description provided for @authPendingAccess.
  ///
  /// In en, this message translates to:
  /// **'Your account has no access yet. Ask your organization administrator to assign a role.'**
  String get authPendingAccess;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'de',
    'en',
    'es',
    'fr',
    'ha',
    'hi',
    'id',
    'it',
    'ja',
    'mr',
    'nl',
    'pcm',
    'pl',
    'pt',
    'ro',
    'ru',
    'sw',
    'te',
    'tr',
    'uk',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'ha':
      return AppLocalizationsHa();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'mr':
      return AppLocalizationsMr();
    case 'nl':
      return AppLocalizationsNl();
    case 'pcm':
      return AppLocalizationsPcm();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sw':
      return AppLocalizationsSw();
    case 'te':
      return AppLocalizationsTe();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
