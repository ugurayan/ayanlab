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

  /// No description provided for @customersColCompany.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get customersColCompany;

  /// No description provided for @customersColTaxId.
  ///
  /// In en, this message translates to:
  /// **'EIN / SSN'**
  String get customersColTaxId;

  /// No description provided for @customersColCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get customersColCurrency;

  /// No description provided for @quotesConvertUsdOnly.
  ///
  /// In en, this message translates to:
  /// **'Only USD quotes can be converted for now'**
  String get quotesConvertUsdOnly;

  /// No description provided for @quoteFormNamePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'e.g. Annual license quote'**
  String get quoteFormNamePlaceholder;

  /// No description provided for @quoteFormCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get quoteFormCustomer;

  /// No description provided for @quoteFormCustomerPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Type at least 3 letters to search customers'**
  String get quoteFormCustomerPlaceholder;

  /// No description provided for @quoteFormCustomerHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name, company, email or tax ID.'**
  String get quoteFormCustomerHint;

  /// No description provided for @quoteFormTypeMore.
  ///
  /// In en, this message translates to:
  /// **'Type at least 3 letters to search.'**
  String get quoteFormTypeMore;

  /// No description provided for @quoteFormNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No matching customer found. Add a new one from the panel.'**
  String get quoteFormNoMatch;

  /// No description provided for @quoteFormAddNewCustomer.
  ///
  /// In en, this message translates to:
  /// **'Add new customer'**
  String get quoteFormAddNewCustomer;

  /// No description provided for @quoteFormChangeCustomer.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get quoteFormChangeCustomer;

  /// No description provided for @quoteFormTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get quoteFormTerms;

  /// No description provided for @quoteFormTermSameDay.
  ///
  /// In en, this message translates to:
  /// **'Same day'**
  String get quoteFormTermSameDay;

  /// No description provided for @quoteFormTermDays.
  ///
  /// In en, this message translates to:
  /// **'Net {days}'**
  String quoteFormTermDays(String days);

  /// No description provided for @quoteFormCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get quoteFormCurrency;

  /// No description provided for @quoteFormChangeCurrency.
  ///
  /// In en, this message translates to:
  /// **'Change currency'**
  String get quoteFormChangeCurrency;

  /// No description provided for @quoteFormExchangeRate.
  ///
  /// In en, this message translates to:
  /// **'Exchange rate (USD per 1 {code})'**
  String quoteFormExchangeRate(String code);

  /// No description provided for @quoteFormNeedRate.
  ///
  /// In en, this message translates to:
  /// **'Enter an exchange rate for this currency.'**
  String get quoteFormNeedRate;

  /// No description provided for @quoteFormConditionsPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Validity period, payment terms and other notes for the customer.'**
  String get quoteFormConditionsPlaceholder;

  /// No description provided for @quoteFormColAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get quoteFormColAmount;

  /// No description provided for @quoteFormSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get quoteFormSubtotal;

  /// No description provided for @quoteFormTaxNote.
  ///
  /// In en, this message translates to:
  /// **'Sales tax (calculated on save)'**
  String get quoteFormTaxNote;

  /// No description provided for @quoteFormUsdEquivalent.
  ///
  /// In en, this message translates to:
  /// **'USD equivalent'**
  String get quoteFormUsdEquivalent;

  /// No description provided for @customerDrawerTitle.
  ///
  /// In en, this message translates to:
  /// **'Add customer information'**
  String get customerDrawerTitle;

  /// No description provided for @customerDrawerType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get customerDrawerType;

  /// No description provided for @customerDrawerTypeBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get customerDrawerTypeBusiness;

  /// No description provided for @customerDrawerTypeIndividual.
  ///
  /// In en, this message translates to:
  /// **'Individual'**
  String get customerDrawerTypeIndividual;

  /// No description provided for @customerDrawerTypeBusinessNote.
  ///
  /// In en, this message translates to:
  /// **'Includes LLCs, corporations, partnerships and all other companies.'**
  String get customerDrawerTypeBusinessNote;

  /// No description provided for @customerDrawerTypeIndividualNote.
  ///
  /// In en, this message translates to:
  /// **'A person acting in their own name.'**
  String get customerDrawerTypeIndividualNote;

  /// No description provided for @customerDrawerTaxIdEin.
  ///
  /// In en, this message translates to:
  /// **'EIN'**
  String get customerDrawerTaxIdEin;

  /// No description provided for @customerDrawerTaxIdSsn.
  ///
  /// In en, this message translates to:
  /// **'SSN'**
  String get customerDrawerTaxIdSsn;

  /// No description provided for @customerDrawerTaxIdInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter 9 digits.'**
  String get customerDrawerTaxIdInvalid;

  /// No description provided for @customerDrawerCompanyName.
  ///
  /// In en, this message translates to:
  /// **'Company name'**
  String get customerDrawerCompanyName;

  /// No description provided for @customerDrawerShortName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get customerDrawerShortName;

  /// No description provided for @customerDrawerFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get customerDrawerFullName;

  /// No description provided for @customerDrawerPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get customerDrawerPhone;

  /// No description provided for @customerDrawerEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get customerDrawerEmail;

  /// No description provided for @customerDrawerAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get customerDrawerAddress;

  /// No description provided for @customerDrawerForeignAddress.
  ///
  /// In en, this message translates to:
  /// **'Address is outside the United States'**
  String get customerDrawerForeignAddress;

  /// No description provided for @customerDrawerZip.
  ///
  /// In en, this message translates to:
  /// **'ZIP code'**
  String get customerDrawerZip;

  /// No description provided for @customerDrawerCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get customerDrawerCity;

  /// No description provided for @customerDrawerStateCounty.
  ///
  /// In en, this message translates to:
  /// **'State, county'**
  String get customerDrawerStateCounty;

  /// No description provided for @customerDrawerState.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get customerDrawerState;

  /// No description provided for @customerDrawerCounty.
  ///
  /// In en, this message translates to:
  /// **'County'**
  String get customerDrawerCounty;

  /// No description provided for @customerDrawerExemption.
  ///
  /// In en, this message translates to:
  /// **'Sales tax exemption certificate'**
  String get customerDrawerExemption;

  /// No description provided for @customerDrawerCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get customerDrawerCurrency;

  /// No description provided for @customerDrawerRateType.
  ///
  /// In en, this message translates to:
  /// **'Exchange rate'**
  String get customerDrawerRateType;

  /// No description provided for @customerDrawerRateBuy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get customerDrawerRateBuy;

  /// No description provided for @customerDrawerRateSell.
  ///
  /// In en, this message translates to:
  /// **'Sell'**
  String get customerDrawerRateSell;

  /// No description provided for @customerDrawerOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get customerDrawerOk;

  /// No description provided for @commonLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get commonLoading;

  /// No description provided for @navTransferApprovals.
  ///
  /// In en, this message translates to:
  /// **'Transfer approvals'**
  String get navTransferApprovals;

  /// No description provided for @whTitle.
  ///
  /// In en, this message translates to:
  /// **'Warehouses'**
  String get whTitle;

  /// No description provided for @whAdd.
  ///
  /// In en, this message translates to:
  /// **'Add warehouse'**
  String get whAdd;

  /// No description provided for @whSearch.
  ///
  /// In en, this message translates to:
  /// **'Search by name or address'**
  String get whSearch;

  /// No description provided for @whColName.
  ///
  /// In en, this message translates to:
  /// **'Warehouse'**
  String get whColName;

  /// No description provided for @whColAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get whColAddress;

  /// No description provided for @whColProducts.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get whColProducts;

  /// No description provided for @whColUnits.
  ///
  /// In en, this message translates to:
  /// **'Units in stock'**
  String get whColUnits;

  /// No description provided for @whColValue.
  ///
  /// In en, this message translates to:
  /// **'Sale value (excl. tax)'**
  String get whColValue;

  /// No description provided for @whEmpty.
  ///
  /// In en, this message translates to:
  /// **'No warehouses yet.'**
  String get whEmpty;

  /// No description provided for @whNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No warehouses match your search.'**
  String get whNoMatch;

  /// No description provided for @whDefaultBadge.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get whDefaultBadge;

  /// No description provided for @whInactiveBadge.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get whInactiveBadge;

  /// No description provided for @whNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New warehouse'**
  String get whNewTitle;

  /// No description provided for @whEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit warehouse'**
  String get whEditTitle;

  /// No description provided for @whEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get whEdit;

  /// No description provided for @whBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get whBack;

  /// No description provided for @whCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get whCancel;

  /// No description provided for @whSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get whSave;

  /// No description provided for @whSectionInfo.
  ///
  /// In en, this message translates to:
  /// **'Warehouse'**
  String get whSectionInfo;

  /// No description provided for @whFieldName.
  ///
  /// In en, this message translates to:
  /// **'Official name'**
  String get whFieldName;

  /// No description provided for @whFieldDisplayName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get whFieldDisplayName;

  /// No description provided for @whFieldDisplayHint.
  ///
  /// In en, this message translates to:
  /// **'Shown in lists. Leave empty to use the official name.'**
  String get whFieldDisplayHint;

  /// No description provided for @whSectionAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get whSectionAddress;

  /// No description provided for @whSearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Search address (Google)'**
  String get whSearchLabel;

  /// No description provided for @whSearchPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Start typing a street address…'**
  String get whSearchPlaceholder;

  /// No description provided for @whSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Type at least 3 characters. Pick a result to fill the address fields.'**
  String get whSearchHint;

  /// No description provided for @whFieldAddress1.
  ///
  /// In en, this message translates to:
  /// **'Address line 1'**
  String get whFieldAddress1;

  /// No description provided for @whFieldAddress2.
  ///
  /// In en, this message translates to:
  /// **'Address line 2'**
  String get whFieldAddress2;

  /// No description provided for @whFieldAddress2Hint.
  ///
  /// In en, this message translates to:
  /// **'Room, floor, suite, etc.'**
  String get whFieldAddress2Hint;

  /// No description provided for @whFieldCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get whFieldCity;

  /// No description provided for @whFieldState.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get whFieldState;

  /// No description provided for @whFieldZip.
  ///
  /// In en, this message translates to:
  /// **'ZIP code'**
  String get whFieldZip;

  /// No description provided for @whSectionMore.
  ///
  /// In en, this message translates to:
  /// **'Warehouse details'**
  String get whSectionMore;

  /// No description provided for @whFieldDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get whFieldDescription;

  /// No description provided for @whFieldDefault.
  ///
  /// In en, this message translates to:
  /// **'Default warehouse (used when a transaction has no warehouse)'**
  String get whFieldDefault;

  /// No description provided for @whFieldActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get whFieldActive;

  /// No description provided for @whAddressHeading.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get whAddressHeading;

  /// No description provided for @whNoAddress.
  ///
  /// In en, this message translates to:
  /// **'No address on file.'**
  String get whNoAddress;

  /// No description provided for @whTabProducts.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get whTabProducts;

  /// No description provided for @whTabHistory.
  ///
  /// In en, this message translates to:
  /// **'Stock history'**
  String get whTabHistory;

  /// No description provided for @whColProduct.
  ///
  /// In en, this message translates to:
  /// **'Product name'**
  String get whColProduct;

  /// No description provided for @whColOnHand.
  ///
  /// In en, this message translates to:
  /// **'Stock quantity'**
  String get whColOnHand;

  /// No description provided for @whColCost.
  ///
  /// In en, this message translates to:
  /// **'Purchase (excl. tax)'**
  String get whColCost;

  /// No description provided for @whColSale.
  ///
  /// In en, this message translates to:
  /// **'Sale (excl. tax)'**
  String get whColSale;

  /// No description provided for @whProductsEmpty.
  ///
  /// In en, this message translates to:
  /// **'There are no products in this warehouse.'**
  String get whProductsEmpty;

  /// No description provided for @whColDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get whColDate;

  /// No description provided for @whColMovement.
  ///
  /// In en, this message translates to:
  /// **'Movement'**
  String get whColMovement;

  /// No description provided for @whColQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get whColQuantity;

  /// No description provided for @whColReference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get whColReference;

  /// No description provided for @whHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No stock movements yet.'**
  String get whHistoryEmpty;

  /// No description provided for @trNew.
  ///
  /// In en, this message translates to:
  /// **'New transfer'**
  String get trNew;

  /// No description provided for @trNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New warehouse transfer'**
  String get trNewTitle;

  /// No description provided for @trEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit warehouse transfer'**
  String get trEditTitle;

  /// No description provided for @trBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get trBack;

  /// No description provided for @trEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get trEdit;

  /// No description provided for @trPrint.
  ///
  /// In en, this message translates to:
  /// **'Print'**
  String get trPrint;

  /// No description provided for @trSaveNew.
  ///
  /// In en, this message translates to:
  /// **'Save transfer'**
  String get trSaveNew;

  /// No description provided for @trSaveEdit.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get trSaveEdit;

  /// No description provided for @trApprovalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Transfer approvals'**
  String get trApprovalsTitle;

  /// No description provided for @trFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'Filter transfers by status'**
  String get trFilterLabel;

  /// No description provided for @trFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get trFilterAll;

  /// No description provided for @trEmpty.
  ///
  /// In en, this message translates to:
  /// **'No transfers match this filter.'**
  String get trEmpty;

  /// No description provided for @trColTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get trColTitle;

  /// No description provided for @trColStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get trColStatus;

  /// No description provided for @trFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Transfer name'**
  String get trFieldTitle;

  /// No description provided for @trFieldIssueDate.
  ///
  /// In en, this message translates to:
  /// **'Created on'**
  String get trFieldIssueDate;

  /// No description provided for @trFieldShipAt.
  ///
  /// In en, this message translates to:
  /// **'Shipped at'**
  String get trFieldShipAt;

  /// No description provided for @trStatusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get trStatusInProgress;

  /// No description provided for @trStatusChangesRequested.
  ///
  /// In en, this message translates to:
  /// **'Changes requested'**
  String get trStatusChangesRequested;

  /// No description provided for @trStatusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get trStatusApproved;

  /// No description provided for @trStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get trStatusCompleted;

  /// No description provided for @trStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get trStatusRejected;

  /// No description provided for @trApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get trApprove;

  /// No description provided for @trRequestChanges.
  ///
  /// In en, this message translates to:
  /// **'Request changes'**
  String get trRequestChanges;

  /// No description provided for @trReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get trReject;

  /// No description provided for @trComplete.
  ///
  /// In en, this message translates to:
  /// **'Mark as shipped (completed)'**
  String get trComplete;

  /// No description provided for @trCompleteHint.
  ///
  /// In en, this message translates to:
  /// **'Approved. When the goods have left the source warehouse, mark the transfer completed to update stock.'**
  String get trCompleteHint;

  /// No description provided for @trNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Note (required for changes or rejection)'**
  String get trNoteLabel;

  /// No description provided for @trNoteRequiredChanges.
  ///
  /// In en, this message translates to:
  /// **'Describe what needs to be corrected.'**
  String get trNoteRequiredChanges;

  /// No description provided for @trNoteRequiredReject.
  ///
  /// In en, this message translates to:
  /// **'Give a reason for rejecting the transfer.'**
  String get trNoteRequiredReject;

  /// No description provided for @trLastNote.
  ///
  /// In en, this message translates to:
  /// **'Last note'**
  String get trLastNote;

  /// No description provided for @trResubmitHint.
  ///
  /// In en, this message translates to:
  /// **'Edit and save the transfer to send it back for approval.'**
  String get trResubmitHint;

  /// No description provided for @trEventsHeading.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get trEventsHeading;

  /// No description provided for @trEventCreated.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get trEventCreated;

  /// No description provided for @trEventUpdated.
  ///
  /// In en, this message translates to:
  /// **'Edited'**
  String get trEventUpdated;

  /// No description provided for @trEventResubmitted.
  ///
  /// In en, this message translates to:
  /// **'Resubmitted for approval'**
  String get trEventResubmitted;

  /// No description provided for @trEventApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get trEventApproved;

  /// No description provided for @trEventChangesRequested.
  ///
  /// In en, this message translates to:
  /// **'Changes requested'**
  String get trEventChangesRequested;

  /// No description provided for @trEventRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get trEventRejected;

  /// No description provided for @trEventCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed (stock moved)'**
  String get trEventCompleted;

  /// No description provided for @trSlipTitle.
  ///
  /// In en, this message translates to:
  /// **'Warehouse transfer slip'**
  String get trSlipTitle;

  /// No description provided for @trApprovedBy.
  ///
  /// In en, this message translates to:
  /// **'Approved on'**
  String get trApprovedBy;

  /// No description provided for @navDeliveryApprovals.
  ///
  /// In en, this message translates to:
  /// **'Delivery approvals'**
  String get navDeliveryApprovals;

  /// No description provided for @whFieldCode.
  ///
  /// In en, this message translates to:
  /// **'Warehouse code'**
  String get whFieldCode;

  /// No description provided for @whFieldCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Short unique code, for example WH-001. Leave empty to generate one.'**
  String get whFieldCodeHint;

  /// No description provided for @whFieldType.
  ///
  /// In en, this message translates to:
  /// **'Warehouse type'**
  String get whFieldType;

  /// No description provided for @whFieldContactName.
  ///
  /// In en, this message translates to:
  /// **'Contact person'**
  String get whFieldContactName;

  /// No description provided for @whFieldContactPhone.
  ///
  /// In en, this message translates to:
  /// **'Contact phone'**
  String get whFieldContactPhone;

  /// No description provided for @whFieldNegative.
  ///
  /// In en, this message translates to:
  /// **'Allow stock to go negative (shipments are not blocked)'**
  String get whFieldNegative;

  /// No description provided for @whNegativeAllowed.
  ///
  /// In en, this message translates to:
  /// **'Negative stock allowed'**
  String get whNegativeAllowed;

  /// No description provided for @whTypeOwn.
  ///
  /// In en, this message translates to:
  /// **'Own warehouse'**
  String get whTypeOwn;

  /// No description provided for @whTypeWarehouseOnly.
  ///
  /// In en, this message translates to:
  /// **'Warehouse only'**
  String get whTypeWarehouseOnly;

  /// No description provided for @whTypeThirdParty.
  ///
  /// In en, this message translates to:
  /// **'Third-party (3PL)'**
  String get whTypeThirdParty;

  /// No description provided for @whTypeTransit.
  ///
  /// In en, this message translates to:
  /// **'Transit / consignment'**
  String get whTypeTransit;

  /// No description provided for @dlApprovalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery note approvals'**
  String get dlApprovalsTitle;

  /// No description provided for @dlNewOut.
  ///
  /// In en, this message translates to:
  /// **'New outgoing delivery note'**
  String get dlNewOut;

  /// No description provided for @dlNewIn.
  ///
  /// In en, this message translates to:
  /// **'New incoming delivery note'**
  String get dlNewIn;

  /// No description provided for @dlColDirection.
  ///
  /// In en, this message translates to:
  /// **'Direction'**
  String get dlColDirection;

  /// No description provided for @dlDirOut.
  ///
  /// In en, this message translates to:
  /// **'Outgoing'**
  String get dlDirOut;

  /// No description provided for @dlDirIn.
  ///
  /// In en, this message translates to:
  /// **'Incoming'**
  String get dlDirIn;

  /// No description provided for @dlFormOut.
  ///
  /// In en, this message translates to:
  /// **'Outgoing delivery note'**
  String get dlFormOut;

  /// No description provided for @dlFormIn.
  ///
  /// In en, this message translates to:
  /// **'Incoming delivery note'**
  String get dlFormIn;

  /// No description provided for @dlSaveNew.
  ///
  /// In en, this message translates to:
  /// **'Save delivery note'**
  String get dlSaveNew;

  /// No description provided for @dlSaveEdit.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get dlSaveEdit;

  /// No description provided for @dlCompletedHint.
  ///
  /// In en, this message translates to:
  /// **'Completed. Stock movements have been recorded.'**
  String get dlCompletedHint;

  /// No description provided for @dlCompleteHintOut.
  ///
  /// In en, this message translates to:
  /// **'Approved. When the goods have left the warehouse, mark the note completed to reduce stock.'**
  String get dlCompleteHintOut;

  /// No description provided for @dlCompleteHintIn.
  ///
  /// In en, this message translates to:
  /// **'Approved. When the goods have arrived, mark the note completed to add stock.'**
  String get dlCompleteHintIn;

  /// No description provided for @dlCompleteOut.
  ///
  /// In en, this message translates to:
  /// **'Mark as shipped (completed)'**
  String get dlCompleteOut;

  /// No description provided for @dlCompleteIn.
  ///
  /// In en, this message translates to:
  /// **'Mark as received (completed)'**
  String get dlCompleteIn;

  /// No description provided for @dlSlipTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery note'**
  String get dlSlipTitle;

  /// No description provided for @dlSignSender.
  ///
  /// In en, this message translates to:
  /// **'Sent by'**
  String get dlSignSender;

  /// No description provided for @dlSignReceiver.
  ///
  /// In en, this message translates to:
  /// **'Received by'**
  String get dlSignReceiver;

  /// No description provided for @navGroupExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get navGroupExpenses;

  /// No description provided for @navGroupCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get navGroupCash;

  /// No description provided for @navStockCount.
  ///
  /// In en, this message translates to:
  /// **'Stock count'**
  String get navStockCount;

  /// No description provided for @navExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get navExpenses;

  /// No description provided for @navSuppliers.
  ///
  /// In en, this message translates to:
  /// **'Suppliers'**
  String get navSuppliers;

  /// No description provided for @navEmployees.
  ///
  /// In en, this message translates to:
  /// **'Employees'**
  String get navEmployees;

  /// No description provided for @navExpenseReport.
  ///
  /// In en, this message translates to:
  /// **'Expenses report'**
  String get navExpenseReport;

  /// No description provided for @navPaymentReport.
  ///
  /// In en, this message translates to:
  /// **'Payments report'**
  String get navPaymentReport;

  /// No description provided for @navChecks.
  ///
  /// In en, this message translates to:
  /// **'Checks'**
  String get navChecks;

  /// No description provided for @navCashBankReport.
  ///
  /// In en, this message translates to:
  /// **'Cash & bank report'**
  String get navCashBankReport;

  /// No description provided for @navCashFlow.
  ///
  /// In en, this message translates to:
  /// **'Cash flow report'**
  String get navCashFlow;

  /// No description provided for @commonEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get commonEdit;

  /// No description provided for @supTitle.
  ///
  /// In en, this message translates to:
  /// **'Suppliers'**
  String get supTitle;

  /// No description provided for @supSearch.
  ///
  /// In en, this message translates to:
  /// **'Search name, company or EIN'**
  String get supSearch;

  /// No description provided for @supEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit supplier'**
  String get supEdit;

  /// No description provided for @supNew.
  ///
  /// In en, this message translates to:
  /// **'New supplier'**
  String get supNew;

  /// No description provided for @supName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get supName;

  /// No description provided for @supCompanyName.
  ///
  /// In en, this message translates to:
  /// **'Company name'**
  String get supCompanyName;

  /// No description provided for @supType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get supType;

  /// No description provided for @supTypeBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get supTypeBusiness;

  /// No description provided for @supTypeIndividual.
  ///
  /// In en, this message translates to:
  /// **'Individual'**
  String get supTypeIndividual;

  /// No description provided for @supEin.
  ///
  /// In en, this message translates to:
  /// **'EIN'**
  String get supEin;

  /// No description provided for @supSsn.
  ///
  /// In en, this message translates to:
  /// **'SSN'**
  String get supSsn;

  /// No description provided for @supEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get supEmail;

  /// No description provided for @supPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get supPhone;

  /// No description provided for @supFax.
  ///
  /// In en, this message translates to:
  /// **'Fax'**
  String get supFax;

  /// No description provided for @supAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get supAddress;

  /// No description provided for @supCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get supCity;

  /// No description provided for @supState.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get supState;

  /// No description provided for @supZip.
  ///
  /// In en, this message translates to:
  /// **'ZIP'**
  String get supZip;

  /// No description provided for @supRouting.
  ///
  /// In en, this message translates to:
  /// **'Routing number'**
  String get supRouting;

  /// No description provided for @supAccount.
  ///
  /// In en, this message translates to:
  /// **'Account number'**
  String get supAccount;

  /// No description provided for @supCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get supCurrency;

  /// No description provided for @supPriceList.
  ///
  /// In en, this message translates to:
  /// **'Price list'**
  String get supPriceList;

  /// No description provided for @supPriceListBuy.
  ///
  /// In en, this message translates to:
  /// **'Purchase (BUY)'**
  String get supPriceListBuy;

  /// No description provided for @supPriceListSell.
  ///
  /// In en, this message translates to:
  /// **'Sale (SELL)'**
  String get supPriceListSell;

  /// No description provided for @supOpeningBalance.
  ///
  /// In en, this message translates to:
  /// **'Opening balance'**
  String get supOpeningBalance;

  /// No description provided for @supContacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get supContacts;

  /// No description provided for @supContactName.
  ///
  /// In en, this message translates to:
  /// **'Contact name'**
  String get supContactName;

  /// No description provided for @supAddContact.
  ///
  /// In en, this message translates to:
  /// **'Add contact'**
  String get supAddContact;

  /// No description provided for @supEmpty.
  ///
  /// In en, this message translates to:
  /// **'No suppliers yet.'**
  String get supEmpty;

  /// No description provided for @empTitle.
  ///
  /// In en, this message translates to:
  /// **'Employees'**
  String get empTitle;

  /// No description provided for @empEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit employee'**
  String get empEdit;

  /// No description provided for @empNew.
  ///
  /// In en, this message translates to:
  /// **'New employee'**
  String get empNew;

  /// No description provided for @empFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get empFullName;

  /// No description provided for @empEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get empEmail;

  /// No description provided for @empSsn.
  ///
  /// In en, this message translates to:
  /// **'SSN'**
  String get empSsn;

  /// No description provided for @empSsnHint.
  ///
  /// In en, this message translates to:
  /// **'Only the last 4 digits are stored.'**
  String get empSsnHint;

  /// No description provided for @empRouting.
  ///
  /// In en, this message translates to:
  /// **'Routing number'**
  String get empRouting;

  /// No description provided for @empAccount.
  ///
  /// In en, this message translates to:
  /// **'Account number'**
  String get empAccount;

  /// No description provided for @empCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get empCategory;

  /// No description provided for @empActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get empActive;

  /// No description provided for @empInactive.
  ///
  /// In en, this message translates to:
  /// **'inactive'**
  String get empInactive;

  /// No description provided for @empEmpty.
  ///
  /// In en, this message translates to:
  /// **'No employees yet.'**
  String get empEmpty;

  /// No description provided for @expTitle.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get expTitle;

  /// No description provided for @expNew.
  ///
  /// In en, this message translates to:
  /// **'New expense'**
  String get expNew;

  /// No description provided for @expEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit expense'**
  String get expEdit;

  /// No description provided for @expFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter by payment status'**
  String get expFilter;

  /// No description provided for @expFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get expFilterAll;

  /// No description provided for @expTitleField.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get expTitleField;

  /// No description provided for @expSupplier.
  ///
  /// In en, this message translates to:
  /// **'Supplier'**
  String get expSupplier;

  /// No description provided for @expEmployee.
  ///
  /// In en, this message translates to:
  /// **'Employee (paid from pocket)'**
  String get expEmployee;

  /// No description provided for @expCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get expCategory;

  /// No description provided for @expTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get expTags;

  /// No description provided for @expDate.
  ///
  /// In en, this message translates to:
  /// **'Expense date'**
  String get expDate;

  /// No description provided for @expDueDate.
  ///
  /// In en, this message translates to:
  /// **'Due date'**
  String get expDueDate;

  /// No description provided for @expTotalWithTax.
  ///
  /// In en, this message translates to:
  /// **'Total (incl. tax)'**
  String get expTotalWithTax;

  /// No description provided for @expTaxRate.
  ///
  /// In en, this message translates to:
  /// **'Sales tax rate %'**
  String get expTaxRate;

  /// No description provided for @expPreview.
  ///
  /// In en, this message translates to:
  /// **'Subtotal {subtotal} · Tax {tax}'**
  String expPreview(String subtotal, String tax);

  /// No description provided for @expPaymentStatus.
  ///
  /// In en, this message translates to:
  /// **'Payment status'**
  String get expPaymentStatus;

  /// No description provided for @expPayAccount.
  ///
  /// In en, this message translates to:
  /// **'Paid from account'**
  String get expPayAccount;

  /// No description provided for @expPayMethod.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get expPayMethod;

  /// No description provided for @expPayDate.
  ///
  /// In en, this message translates to:
  /// **'Payment date'**
  String get expPayDate;

  /// No description provided for @expPayAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get expPayAmount;

  /// No description provided for @expRecordPayment.
  ///
  /// In en, this message translates to:
  /// **'Record payment'**
  String get expRecordPayment;

  /// No description provided for @expNumber.
  ///
  /// In en, this message translates to:
  /// **'No.'**
  String get expNumber;

  /// No description provided for @expPayee.
  ///
  /// In en, this message translates to:
  /// **'Supplier / employee'**
  String get expPayee;

  /// No description provided for @expStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get expStatus;

  /// No description provided for @expTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get expTotal;

  /// No description provided for @expOpen.
  ///
  /// In en, this message translates to:
  /// **'Open amount'**
  String get expOpen;

  /// No description provided for @expSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get expSubtotal;

  /// No description provided for @expTax.
  ///
  /// In en, this message translates to:
  /// **'Sales tax'**
  String get expTax;

  /// No description provided for @expPayments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get expPayments;

  /// No description provided for @expNoPayments.
  ///
  /// In en, this message translates to:
  /// **'No payments yet.'**
  String get expNoPayments;

  /// No description provided for @expEmpty.
  ///
  /// In en, this message translates to:
  /// **'No expenses in this view.'**
  String get expEmpty;

  /// No description provided for @expStatusUnpaid.
  ///
  /// In en, this message translates to:
  /// **'To pay'**
  String get expStatusUnpaid;

  /// No description provided for @expStatusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get expStatusPaid;

  /// No description provided for @expStatusEmployeePaid.
  ///
  /// In en, this message translates to:
  /// **'Paid by employee'**
  String get expStatusEmployeePaid;

  /// No description provided for @chkTitle.
  ///
  /// In en, this message translates to:
  /// **'Checks'**
  String get chkTitle;

  /// No description provided for @chkDirection.
  ///
  /// In en, this message translates to:
  /// **'Direction'**
  String get chkDirection;

  /// No description provided for @chkDirReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get chkDirReceived;

  /// No description provided for @chkDirIssued.
  ///
  /// In en, this message translates to:
  /// **'Issued'**
  String get chkDirIssued;

  /// No description provided for @chkNumber.
  ///
  /// In en, this message translates to:
  /// **'Check no.'**
  String get chkNumber;

  /// No description provided for @chkBank.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get chkBank;

  /// No description provided for @chkFrom.
  ///
  /// In en, this message translates to:
  /// **'Received from'**
  String get chkFrom;

  /// No description provided for @chkTo.
  ///
  /// In en, this message translates to:
  /// **'Issued to'**
  String get chkTo;

  /// No description provided for @chkAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get chkAmount;

  /// No description provided for @chkDueDate.
  ///
  /// In en, this message translates to:
  /// **'Due date'**
  String get chkDueDate;

  /// No description provided for @chkAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get chkAccount;

  /// No description provided for @chkAdd.
  ///
  /// In en, this message translates to:
  /// **'Add check'**
  String get chkAdd;

  /// No description provided for @chkStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get chkStatus;

  /// No description provided for @chkActions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get chkActions;

  /// No description provided for @chkClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get chkClear;

  /// No description provided for @chkBounce.
  ///
  /// In en, this message translates to:
  /// **'Bounced'**
  String get chkBounce;

  /// No description provided for @chkChooseAccount.
  ///
  /// In en, this message translates to:
  /// **'Choose the cash account the check clears into.'**
  String get chkChooseAccount;

  /// No description provided for @chkEmpty.
  ///
  /// In en, this message translates to:
  /// **'No checks in this view.'**
  String get chkEmpty;

  /// No description provided for @chkStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get chkStatusPending;

  /// No description provided for @chkStatusCleared.
  ///
  /// In en, this message translates to:
  /// **'Cleared'**
  String get chkStatusCleared;

  /// No description provided for @chkStatusBounced.
  ///
  /// In en, this message translates to:
  /// **'Bounced'**
  String get chkStatusBounced;

  /// No description provided for @cashMovementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Manual cash movements'**
  String get cashMovementsTitle;

  /// No description provided for @cashAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get cashAccount;

  /// No description provided for @cashDirection.
  ///
  /// In en, this message translates to:
  /// **'Direction'**
  String get cashDirection;

  /// No description provided for @cashDirIn.
  ///
  /// In en, this message translates to:
  /// **'In'**
  String get cashDirIn;

  /// No description provided for @cashDirOut.
  ///
  /// In en, this message translates to:
  /// **'Out'**
  String get cashDirOut;

  /// No description provided for @cashAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get cashAmount;

  /// No description provided for @cashDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get cashDate;

  /// No description provided for @cashDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get cashDescription;

  /// No description provided for @cashAddMovement.
  ///
  /// In en, this message translates to:
  /// **'Add movement'**
  String get cashAddMovement;

  /// No description provided for @cashNoMovements.
  ///
  /// In en, this message translates to:
  /// **'No movements for this account.'**
  String get cashNoMovements;

  /// No description provided for @rptExpenseTitle.
  ///
  /// In en, this message translates to:
  /// **'Expenses report'**
  String get rptExpenseTitle;

  /// No description provided for @rptPaymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Payments report'**
  String get rptPaymentTitle;

  /// No description provided for @rptCashBankTitle.
  ///
  /// In en, this message translates to:
  /// **'Cash & bank report'**
  String get rptCashBankTitle;

  /// No description provided for @rptCashFlowTitle.
  ///
  /// In en, this message translates to:
  /// **'Cash flow forecast'**
  String get rptCashFlowTitle;

  /// No description provided for @rptCashFlowMode.
  ///
  /// In en, this message translates to:
  /// **'Forecast period'**
  String get rptCashFlowMode;

  /// No description provided for @rptCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get rptCategory;

  /// No description provided for @rptCount.
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get rptCount;

  /// No description provided for @rptPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get rptPaid;

  /// No description provided for @rptOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get rptOpen;

  /// No description provided for @rptTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get rptTotal;

  /// No description provided for @rptTotalPaid.
  ///
  /// In en, this message translates to:
  /// **'Total paid'**
  String get rptTotalPaid;

  /// No description provided for @rptMethod.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get rptMethod;

  /// No description provided for @rptInflow.
  ///
  /// In en, this message translates to:
  /// **'Inflow'**
  String get rptInflow;

  /// No description provided for @rptOutflow.
  ///
  /// In en, this message translates to:
  /// **'Outflow'**
  String get rptOutflow;

  /// No description provided for @rptNet.
  ///
  /// In en, this message translates to:
  /// **'Net'**
  String get rptNet;

  /// No description provided for @rptEmpty.
  ///
  /// In en, this message translates to:
  /// **'No data for this period.'**
  String get rptEmpty;

  /// No description provided for @rptTodayBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance today'**
  String get rptTodayBalance;

  /// No description provided for @rptOverdueReceipts.
  ///
  /// In en, this message translates to:
  /// **'Overdue receipts'**
  String get rptOverdueReceipts;

  /// No description provided for @rptOverduePayments.
  ///
  /// In en, this message translates to:
  /// **'Overdue payments'**
  String get rptOverduePayments;

  /// No description provided for @rptTwelveWeeks.
  ///
  /// In en, this message translates to:
  /// **'12 weeks'**
  String get rptTwelveWeeks;

  /// No description provided for @rptTwelveMonths.
  ///
  /// In en, this message translates to:
  /// **'12 months'**
  String get rptTwelveMonths;

  /// No description provided for @rptPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get rptPeriod;

  /// No description provided for @rptReceipts.
  ///
  /// In en, this message translates to:
  /// **'Receipts'**
  String get rptReceipts;

  /// No description provided for @rptPayments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get rptPayments;

  /// No description provided for @rptClosing.
  ///
  /// In en, this message translates to:
  /// **'Closing balance'**
  String get rptClosing;

  /// No description provided for @scTitle.
  ///
  /// In en, this message translates to:
  /// **'Stock count'**
  String get scTitle;

  /// No description provided for @scWarehouse.
  ///
  /// In en, this message translates to:
  /// **'Warehouse'**
  String get scWarehouse;

  /// No description provided for @scNote.
  ///
  /// In en, this message translates to:
  /// **'Count note (optional)'**
  String get scNote;

  /// No description provided for @scSave.
  ///
  /// In en, this message translates to:
  /// **'Save count'**
  String get scSave;

  /// No description provided for @scSystem.
  ///
  /// In en, this message translates to:
  /// **'System qty'**
  String get scSystem;

  /// No description provided for @scCounted.
  ///
  /// In en, this message translates to:
  /// **'Counted qty'**
  String get scCounted;

  /// No description provided for @scDifference.
  ///
  /// In en, this message translates to:
  /// **'Difference'**
  String get scDifference;

  /// No description provided for @scEmpty.
  ///
  /// In en, this message translates to:
  /// **'No tracked products.'**
  String get scEmpty;

  /// No description provided for @scSaved.
  ///
  /// In en, this message translates to:
  /// **'Count saved: {lines} adjusted line(s), net change {net}.'**
  String scSaved(String lines, String net);

  /// No description provided for @pdOpen.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get pdOpen;

  /// No description provided for @pdTabStock.
  ///
  /// In en, this message translates to:
  /// **'Stock history'**
  String get pdTabStock;

  /// No description provided for @pdTabPrices.
  ///
  /// In en, this message translates to:
  /// **'Price history'**
  String get pdTabPrices;

  /// No description provided for @pdTabSales.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get pdTabSales;

  /// No description provided for @pdTabPurchases.
  ///
  /// In en, this message translates to:
  /// **'Purchases'**
  String get pdTabPurchases;

  /// No description provided for @pdWhen.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get pdWhen;

  /// No description provided for @pdWarehouse.
  ///
  /// In en, this message translates to:
  /// **'Warehouse'**
  String get pdWarehouse;

  /// No description provided for @pdType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get pdType;

  /// No description provided for @pdQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get pdQuantity;

  /// No description provided for @pdReference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get pdReference;

  /// No description provided for @pdBy.
  ///
  /// In en, this message translates to:
  /// **'By'**
  String get pdBy;

  /// No description provided for @pdInvoice.
  ///
  /// In en, this message translates to:
  /// **'Invoice'**
  String get pdInvoice;

  /// No description provided for @pdUnitPrice.
  ///
  /// In en, this message translates to:
  /// **'Unit price'**
  String get pdUnitPrice;

  /// No description provided for @pdAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get pdAmount;

  /// No description provided for @pdDeliveryNote.
  ///
  /// In en, this message translates to:
  /// **'Delivery note'**
  String get pdDeliveryNote;

  /// No description provided for @pdCounterparty.
  ///
  /// In en, this message translates to:
  /// **'Counterparty'**
  String get pdCounterparty;

  /// No description provided for @pdEmpty.
  ///
  /// In en, this message translates to:
  /// **'No history yet.'**
  String get pdEmpty;

  /// No description provided for @quoteFormUsdPerUnit.
  ///
  /// In en, this message translates to:
  /// **'USD per 1 unit'**
  String get quoteFormUsdPerUnit;

  /// No description provided for @authEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address, for example name@example.com.'**
  String get authEmailInvalid;

  /// No description provided for @authNameShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least 2 characters.'**
  String get authNameShort;

  /// No description provided for @authPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid 10-digit US mobile number.'**
  String get authPhoneInvalid;

  /// No description provided for @authPasswordRules.
  ///
  /// In en, this message translates to:
  /// **'Password must have at least 8 characters, with an uppercase letter, a lowercase letter and a number.'**
  String get authPasswordRules;

  /// No description provided for @authRuleLength.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get authRuleLength;

  /// No description provided for @authRuleUpper.
  ///
  /// In en, this message translates to:
  /// **'One uppercase letter'**
  String get authRuleUpper;

  /// No description provided for @authRuleLower.
  ///
  /// In en, this message translates to:
  /// **'One lowercase letter'**
  String get authRuleLower;

  /// No description provided for @authRuleDigit.
  ///
  /// In en, this message translates to:
  /// **'One number'**
  String get authRuleDigit;

  /// No description provided for @authVerifyTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your contact details'**
  String get authVerifyTitle;

  /// No description provided for @authVerifySub.
  ///
  /// In en, this message translates to:
  /// **'We send a 6-digit code to your email and to your mobile. Enter each code to continue.'**
  String get authVerifySub;

  /// No description provided for @authVerifyEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authVerifyEmailLabel;

  /// No description provided for @authVerifySmsLabel.
  ///
  /// In en, this message translates to:
  /// **'Mobile'**
  String get authVerifySmsLabel;

  /// No description provided for @authVerifySendEmail.
  ///
  /// In en, this message translates to:
  /// **'Send email code'**
  String get authVerifySendEmail;

  /// No description provided for @authVerifySendSms.
  ///
  /// In en, this message translates to:
  /// **'Send SMS code'**
  String get authVerifySendSms;

  /// No description provided for @authVerifyResend.
  ///
  /// In en, this message translates to:
  /// **'Send a new code'**
  String get authVerifyResend;

  /// No description provided for @authVerifyCode.
  ///
  /// In en, this message translates to:
  /// **'6-digit code'**
  String get authVerifyCode;

  /// No description provided for @authVerifyConfirm.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get authVerifyConfirm;

  /// No description provided for @authVerifySent.
  ///
  /// In en, this message translates to:
  /// **'Code sent. It expires in 10 minutes.'**
  String get authVerifySent;

  /// No description provided for @authVerifyNotDelivered.
  ///
  /// In en, this message translates to:
  /// **'We could not deliver the code right now. Try again in a few minutes.'**
  String get authVerifyNotDelivered;

  /// No description provided for @authVerifyWrongCode.
  ///
  /// In en, this message translates to:
  /// **'The code is wrong or has expired. Request a new one.'**
  String get authVerifyWrongCode;

  /// No description provided for @authVerifyDone.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get authVerifyDone;

  /// No description provided for @authVerifyContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get authVerifyContinue;

  /// No description provided for @authVerifyNeedBoth.
  ///
  /// In en, this message translates to:
  /// **'Verify both your email and mobile to continue.'**
  String get authVerifyNeedBoth;

  /// No description provided for @authEmailTaken.
  ///
  /// In en, this message translates to:
  /// **'This email already has an account. Sign in instead.'**
  String get authEmailTaken;

  /// No description provided for @authMobileTaken.
  ///
  /// In en, this message translates to:
  /// **'This mobile number already has an account. Sign in instead.'**
  String get authMobileTaken;

  /// No description provided for @authCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'We could not check this now. Leave the field again to retry.'**
  String get authCheckFailed;

  /// No description provided for @authRuleMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords match'**
  String get authRuleMatch;

  /// No description provided for @gsAgreeAccuracyText.
  ///
  /// In en, this message translates to:
  /// **'I certify that the company information I entered is accurate and that I am authorised to act for this organisation.'**
  String get gsAgreeAccuracyText;

  /// No description provided for @gsAgreeCommLink.
  ///
  /// In en, this message translates to:
  /// **'Electronic Communications Consent'**
  String get gsAgreeCommLink;

  /// No description provided for @gsAgreeCommText.
  ///
  /// In en, this message translates to:
  /// **'I agree to receive email, text message and in-app notices from Ayanlab about my account and my tax filings.'**
  String get gsAgreeCommText;

  /// No description provided for @gsAgreeEsignLink.
  ///
  /// In en, this message translates to:
  /// **'E-Sign Consent'**
  String get gsAgreeEsignLink;

  /// No description provided for @gsAgreeEsignText.
  ///
  /// In en, this message translates to:
  /// **'I agree to receive and sign records electronically, as described in the E-Sign Consent.'**
  String get gsAgreeEsignText;

  /// No description provided for @gsAgreementsSub.
  ///
  /// In en, this message translates to:
  /// **'Read each document and tick it to continue. The button opens when all five are ticked.'**
  String get gsAgreementsSub;

  /// No description provided for @gsAgreementsTitle.
  ///
  /// In en, this message translates to:
  /// **'One last step'**
  String get gsAgreementsTitle;

  /// No description provided for @gsAgreePrivacyLink.
  ///
  /// In en, this message translates to:
  /// **'Privacy Notice'**
  String get gsAgreePrivacyLink;

  /// No description provided for @gsAgreePrivacyText.
  ///
  /// In en, this message translates to:
  /// **'I have read the Privacy Notice and consent to the processing and sharing of my personal information as described in it.'**
  String get gsAgreePrivacyText;

  /// No description provided for @gsAgreeTermsLink.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get gsAgreeTermsLink;

  /// No description provided for @gsAgreeTermsText.
  ///
  /// In en, this message translates to:
  /// **'I have read and accept the Terms of Service.'**
  String get gsAgreeTermsText;

  /// No description provided for @gsBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get gsBack;

  /// No description provided for @gsCheckApproval.
  ///
  /// In en, this message translates to:
  /// **'Organisation approved'**
  String get gsCheckApproval;

  /// No description provided for @gsCheckCompany.
  ///
  /// In en, this message translates to:
  /// **'Company profile saved'**
  String get gsCheckCompany;

  /// No description provided for @gsCheckDocuments.
  ///
  /// In en, this message translates to:
  /// **'Required documents uploaded'**
  String get gsCheckDocuments;

  /// No description provided for @gsCheckEmail.
  ///
  /// In en, this message translates to:
  /// **'Email verified'**
  String get gsCheckEmail;

  /// No description provided for @gsCheckMobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile verified'**
  String get gsCheckMobile;

  /// No description provided for @gsCompanySub.
  ///
  /// In en, this message translates to:
  /// **'Enter your legal business details as they appear on your IRS and state filings.'**
  String get gsCompanySub;

  /// No description provided for @gsCompanyTitle.
  ///
  /// In en, this message translates to:
  /// **'Company information'**
  String get gsCompanyTitle;

  /// No description provided for @gsContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get gsContinue;

  /// No description provided for @gsDocOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get gsDocOptional;

  /// No description provided for @gsDocRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get gsDocRequired;

  /// No description provided for @gsDocsWebOnly.
  ///
  /// In en, this message translates to:
  /// **'Documents are uploaded on the web app for now.'**
  String get gsDocsWebOnly;

  /// No description provided for @gsDocumentsNeedCompany.
  ///
  /// In en, this message translates to:
  /// **'Save your company information first.'**
  String get gsDocumentsNeedCompany;

  /// No description provided for @gsDocumentsSub.
  ///
  /// In en, this message translates to:
  /// **'Upload the required documents on the web app, then submit the organisation for review.'**
  String get gsDocumentsSub;

  /// No description provided for @gsDocumentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Documents & approval'**
  String get gsDocumentsTitle;

  /// No description provided for @gsEinLocked.
  ///
  /// In en, this message translates to:
  /// **'The EIN cannot be changed after approval.'**
  String get gsEinLocked;

  /// No description provided for @gsEntityCCorporation.
  ///
  /// In en, this message translates to:
  /// **'C corporation'**
  String get gsEntityCCorporation;

  /// No description provided for @gsEntityLLC.
  ///
  /// In en, this message translates to:
  /// **'Limited liability company (LLC)'**
  String get gsEntityLLC;

  /// No description provided for @gsEntityNonprofit.
  ///
  /// In en, this message translates to:
  /// **'Nonprofit organisation'**
  String get gsEntityNonprofit;

  /// No description provided for @gsEntityPartnership.
  ///
  /// In en, this message translates to:
  /// **'Partnership'**
  String get gsEntityPartnership;

  /// No description provided for @gsEntitySCorporation.
  ///
  /// In en, this message translates to:
  /// **'S corporation'**
  String get gsEntitySCorporation;

  /// No description provided for @gsEntitySoleProprietorship.
  ///
  /// In en, this message translates to:
  /// **'Sole proprietorship'**
  String get gsEntitySoleProprietorship;

  /// No description provided for @gsErrEin.
  ///
  /// In en, this message translates to:
  /// **'Enter a 9-digit EIN, for example 12-3456789.'**
  String get gsErrEin;

  /// No description provided for @gsErrEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get gsErrEmail;

  /// No description provided for @gsErrLength.
  ///
  /// In en, this message translates to:
  /// **'Enter {min} to {max} characters.'**
  String gsErrLength(int min, int max);

  /// No description provided for @gsErrPercent.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number from 1 to 100.'**
  String get gsErrPercent;

  /// No description provided for @gsErrPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid 10-digit US phone number.'**
  String get gsErrPhone;

  /// No description provided for @gsErrRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required.'**
  String get gsErrRequired;

  /// No description provided for @gsErrUrl.
  ///
  /// In en, this message translates to:
  /// **'Start with http:// or https://'**
  String get gsErrUrl;

  /// No description provided for @gsErrZip.
  ///
  /// In en, this message translates to:
  /// **'Enter a 5-digit ZIP code or ZIP+4.'**
  String get gsErrZip;

  /// No description provided for @gsFAddress1.
  ///
  /// In en, this message translates to:
  /// **'Street address'**
  String get gsFAddress1;

  /// No description provided for @gsFAddress2.
  ///
  /// In en, this message translates to:
  /// **'Suite / unit (optional)'**
  String get gsFAddress2;

  /// No description provided for @gsFBusinessEmail.
  ///
  /// In en, this message translates to:
  /// **'Business email (optional)'**
  String get gsFBusinessEmail;

  /// No description provided for @gsFCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get gsFCity;

  /// No description provided for @gsFDba.
  ///
  /// In en, this message translates to:
  /// **'DBA / trade name (optional)'**
  String get gsFDba;

  /// No description provided for @gsFEin.
  ///
  /// In en, this message translates to:
  /// **'EIN (Employer Identification Number)'**
  String get gsFEin;

  /// No description provided for @gsFEntityType.
  ///
  /// In en, this message translates to:
  /// **'Entity type'**
  String get gsFEntityType;

  /// No description provided for @gsFIndustry.
  ///
  /// In en, this message translates to:
  /// **'Industry (optional)'**
  String get gsFIndustry;

  /// No description provided for @gsFLegalName.
  ///
  /// In en, this message translates to:
  /// **'Legal business name'**
  String get gsFLegalName;

  /// No description provided for @gsFOwnerName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get gsFOwnerName;

  /// No description provided for @gsFOwnerPercent.
  ///
  /// In en, this message translates to:
  /// **'Ownership percentage'**
  String get gsFOwnerPercent;

  /// No description provided for @gsFOwnerTitle.
  ///
  /// In en, this message translates to:
  /// **'Title (for example Owner, CEO or Managing Member)'**
  String get gsFOwnerTitle;

  /// No description provided for @gsFPhone.
  ///
  /// In en, this message translates to:
  /// **'Business phone (US)'**
  String get gsFPhone;

  /// No description provided for @gsFState.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get gsFState;

  /// No description provided for @gsFStateFormed.
  ///
  /// In en, this message translates to:
  /// **'State of formation'**
  String get gsFStateFormed;

  /// No description provided for @gsFWebsite.
  ///
  /// In en, this message translates to:
  /// **'Website (optional)'**
  String get gsFWebsite;

  /// No description provided for @gsFZip.
  ///
  /// In en, this message translates to:
  /// **'ZIP code'**
  String get gsFZip;

  /// No description provided for @gsHomeOpening.
  ///
  /// In en, this message translates to:
  /// **'Everything is approved. The workspace opens on your next app start.'**
  String get gsHomeOpening;

  /// No description provided for @gsHomeSub.
  ///
  /// In en, this message translates to:
  /// **'Finish these steps. The other pages open when all of them are done.'**
  String get gsHomeSub;

  /// No description provided for @gsHomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome, {name}'**
  String gsHomeTitle(String name);

  /// No description provided for @gsHomeWaiting.
  ///
  /// In en, this message translates to:
  /// **'Your organisation is waiting for approval. You get access as soon as it is approved.'**
  String get gsHomeWaiting;

  /// No description provided for @gsLockedHint.
  ///
  /// In en, this message translates to:
  /// **'Opens after your email, mobile and company are verified and approved'**
  String get gsLockedHint;

  /// No description provided for @gsNavCompany.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get gsNavCompany;

  /// No description provided for @gsNavDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents & approval'**
  String get gsNavDocuments;

  /// No description provided for @gsNavHome.
  ///
  /// In en, this message translates to:
  /// **'Getting started'**
  String get gsNavHome;

  /// No description provided for @gsNavProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get gsNavProfile;

  /// No description provided for @gsNavVerifyEmail.
  ///
  /// In en, this message translates to:
  /// **'Verify email'**
  String get gsNavVerifyEmail;

  /// No description provided for @gsNavVerifyMobile.
  ///
  /// In en, this message translates to:
  /// **'Verify mobile'**
  String get gsNavVerifyMobile;

  /// No description provided for @gsNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get gsNo;

  /// No description provided for @gsOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get gsOpen;

  /// No description provided for @gsProfileName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get gsProfileName;

  /// No description provided for @gsProfileOrg.
  ///
  /// In en, this message translates to:
  /// **'Organisation'**
  String get gsProfileOrg;

  /// No description provided for @gsProfileSub.
  ///
  /// In en, this message translates to:
  /// **'Your account details and verification status.'**
  String get gsProfileSub;

  /// No description provided for @gsProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get gsProfileTitle;

  /// No description provided for @gsReviewStatus.
  ///
  /// In en, this message translates to:
  /// **'Review status: {status}'**
  String gsReviewStatus(String status);

  /// No description provided for @gsSaveContinue.
  ///
  /// In en, this message translates to:
  /// **'Save and continue'**
  String get gsSaveContinue;

  /// No description provided for @gsSectionAddress.
  ///
  /// In en, this message translates to:
  /// **'Business address'**
  String get gsSectionAddress;

  /// No description provided for @gsSectionContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get gsSectionContact;

  /// No description provided for @gsSectionOwner.
  ///
  /// In en, this message translates to:
  /// **'Owner or signatory'**
  String get gsSectionOwner;

  /// No description provided for @gsStepAgreements.
  ///
  /// In en, this message translates to:
  /// **'3. Agreements'**
  String get gsStepAgreements;

  /// No description provided for @gsStepCompany.
  ///
  /// In en, this message translates to:
  /// **'2. Company'**
  String get gsStepCompany;

  /// No description provided for @gsSubmitReview.
  ///
  /// In en, this message translates to:
  /// **'Submit for review'**
  String get gsSubmitReview;

  /// No description provided for @gsVerifyEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get gsVerifyEmailLabel;

  /// No description provided for @gsVerifyEmailSub.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code we sent to your email address.'**
  String get gsVerifyEmailSub;

  /// No description provided for @gsVerifyMobileLabel.
  ///
  /// In en, this message translates to:
  /// **'Mobile'**
  String get gsVerifyMobileLabel;

  /// No description provided for @gsVerifyMobileSub.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code we sent to your mobile phone.'**
  String get gsVerifyMobileSub;

  /// No description provided for @gsYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get gsYes;

  /// No description provided for @authEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authEmailLabel;

  /// No description provided for @gsStepOrg.
  ///
  /// In en, this message translates to:
  /// **'1. Organisation'**
  String get gsStepOrg;

  /// No description provided for @gsOrgTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your organisation'**
  String get gsOrgTitle;

  /// No description provided for @gsOrgSub.
  ///
  /// In en, this message translates to:
  /// **'Join a company that already uses Ayanlab, or create a new organisation. Joining needs the admin\'s approval.'**
  String get gsOrgSub;

  /// No description provided for @gsOrgJoinTitle.
  ///
  /// In en, this message translates to:
  /// **'Join an existing organisation'**
  String get gsOrgJoinTitle;

  /// No description provided for @gsOrgSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Organisation name or code'**
  String get gsOrgSearchHint;

  /// No description provided for @gsOrgSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get gsOrgSearch;

  /// No description provided for @gsOrgNone.
  ///
  /// In en, this message translates to:
  /// **'No approved organisation matches your search.'**
  String get gsOrgNone;

  /// No description provided for @gsOrgRequest.
  ///
  /// In en, this message translates to:
  /// **'Request to join'**
  String get gsOrgRequest;

  /// No description provided for @gsOrgCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Create a new organisation'**
  String get gsOrgCreateTitle;

  /// No description provided for @gsOrgCreateSub.
  ///
  /// In en, this message translates to:
  /// **'You become the organisation admin. Next you enter the company details.'**
  String get gsOrgCreateSub;

  /// No description provided for @gsOrgCreateButton.
  ///
  /// In en, this message translates to:
  /// **'Create organisation'**
  String get gsOrgCreateButton;

  /// No description provided for @gsJoinedPending.
  ///
  /// In en, this message translates to:
  /// **'Your request to join {name} was sent. Access opens once an admin approves it.'**
  String gsJoinedPending(String name);

  /// No description provided for @gsCompanyJoinedNote.
  ///
  /// In en, this message translates to:
  /// **'Only the admin of your organisation can edit its company details.'**
  String get gsCompanyJoinedNote;

  /// No description provided for @gsCompanyEditSub.
  ///
  /// In en, this message translates to:
  /// **'Update your legal business details. Changes are checked against the platform rules.'**
  String get gsCompanyEditSub;

  /// No description provided for @gsSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get gsSaveChanges;

  /// No description provided for @gsSignUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get gsSignUp;

  /// No description provided for @gsStepAccount.
  ///
  /// In en, this message translates to:
  /// **'User registration'**
  String get gsStepAccount;

  /// No description provided for @gsStepOrgV.
  ///
  /// In en, this message translates to:
  /// **'Choose organisation'**
  String get gsStepOrgV;

  /// No description provided for @gsStepCompanyV.
  ///
  /// In en, this message translates to:
  /// **'Company name'**
  String get gsStepCompanyV;

  /// No description provided for @gsStepAgreementsV.
  ///
  /// In en, this message translates to:
  /// **'Agreements'**
  String get gsStepAgreementsV;

  /// No description provided for @gsWizardSub.
  ///
  /// In en, this message translates to:
  /// **'Four short steps. Your answers are kept if you leave.'**
  String get gsWizardSub;

  /// No description provided for @gsAccountSub.
  ///
  /// In en, this message translates to:
  /// **'Your name, contact details and a password. We send codes to confirm the email and phone.'**
  String get gsAccountSub;

  /// No description provided for @gsAccountDone.
  ///
  /// In en, this message translates to:
  /// **'Account created for {email}.'**
  String gsAccountDone(String email);

  /// No description provided for @gsCompanyJoinSub.
  ///
  /// In en, this message translates to:
  /// **'You are joining this organisation. Its administrator manages the company details.'**
  String get gsCompanyJoinSub;

  /// No description provided for @gsBrandTagline.
  ///
  /// In en, this message translates to:
  /// **'Bookkeeping & stock for US small business'**
  String get gsBrandTagline;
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
