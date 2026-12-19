// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appName => 'Księgowość Ayanlab';

  @override
  String get appTagline => 'Podatek od sprzedaży dla małych firm w USA';

  @override
  String get commonLanguage => 'Język';

  @override
  String get commonUnexpectedError => 'Coś poszło nie tak. Spróbuj ponownie.';

  @override
  String get commonSave => 'Zapisz';

  @override
  String get commonCancel => 'Anuluj';

  @override
  String get commonRemove => 'Usuń';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonSelect => 'Wybierz';

  @override
  String get commonYes => 'Tak';

  @override
  String get commonNo => 'Nie';

  @override
  String get commonNone => '—';

  @override
  String get commonOnFile => 'W aktach';

  @override
  String get navDashboard => 'Pulpit nawigacyjny';

  @override
  String get navInvoices => 'Faktury';

  @override
  String get navCustomers => 'Klienci';

  @override
  String get navProducts => 'Produkty';

  @override
  String get navReports => 'Podatek od sprzedaży';

  @override
  String get navSettings => 'Ustawienia';

  @override
  String get dashboardTitle => 'Pulpit nawigacyjny';

  @override
  String get dashboardOpenReceivable => 'Nierozliczone należności';

  @override
  String get dashboardOpenInvoices => 'Niezapłacone faktury';

  @override
  String get dashboardTaxCollected => 'Pobrany podatek (wszystkie faktury)';

  @override
  String get statusDraft => 'Projekt';

  @override
  String get statusSent => 'Wysłane';

  @override
  String get statusPartiallyPaid => 'Częściowo płatne';

  @override
  String get statusPaid => 'Płatne';

  @override
  String get statusVoid => 'Pustka';

  @override
  String get invoicesTitle => 'Faktury';

  @override
  String get invoicesNew => 'Nowa faktura';

  @override
  String get invoicesColNumber => 'Nie.';

  @override
  String get invoicesColDate => 'Date';

  @override
  String get invoicesColState => 'Stan';

  @override
  String get invoicesColStatus => 'Stan';

  @override
  String get invoicesColTax => 'Podatek';

  @override
  String get invoicesColTotal => 'Razem';

  @override
  String get invoicesColBalance => 'Równowaga';

  @override
  String get invoicesEmpty => 'Nie ma jeszcze faktur.';

  @override
  String get invoicesSend => 'Wyślij';

  @override
  String get invoicesRecordPayment => 'Zarejestruj płatność';

  @override
  String get invoicesPaymentAmountPrompt => 'Kwota płatności';

  @override
  String get invoiceFormTitle => 'Nowa faktura';

  @override
  String get invoiceFormCustomer => 'Klient';

  @override
  String get invoiceFormIssueDate => 'Data faktury';

  @override
  String get invoiceFormColProduct => 'Produkt';

  @override
  String get invoiceFormColDescription => 'Opis';

  @override
  String get invoiceFormColQty => 'Ilość';

  @override
  String get invoiceFormColUnitPrice => 'Cena jednostkowa';

  @override
  String get invoiceFormColTaxable => 'Podlega opodatkowaniu';

  @override
  String get invoiceFormAddLine => 'Dodaj linię';

  @override
  String get invoiceFormRemoveLine => 'Usuń';

  @override
  String get invoiceFormSubtotal => 'Suma częściowa';

  @override
  String get invoiceFormStateTax => 'Podatek państwowy';

  @override
  String get invoiceFormLocalTax => 'Podatek lokalny';

  @override
  String get invoiceFormTotal => 'Razem';

  @override
  String get invoiceFormTaxHint => 'Wybierz klienta, aby obliczyć podatek.';

  @override
  String get invoiceFormSaveDraft => 'Zapisz jako wersję roboczą';

  @override
  String get invoiceFormDiscard => 'Odrzuć';

  @override
  String get customersTitle => 'Klienci';

  @override
  String get customersAdd => 'Dodaj klienta';

  @override
  String get customersFieldName => 'Imię';

  @override
  String get customersFieldEmail => 'E-mail';

  @override
  String get customersFieldShipState => 'Stan wysyłki';

  @override
  String get customersFieldShipCity => 'Miasto wysyłki';

  @override
  String get customersFieldShipZip => 'Kod pocztowy';

  @override
  String get customersFieldExemption => 'Zaświadczenie o zwolnieniu';

  @override
  String get customersColName => 'Imię';

  @override
  String get customersColEmail => 'E-mail';

  @override
  String get customersColShipState => 'Stan wysyłki';

  @override
  String get customersColExempt => 'Zwolnione';

  @override
  String get productsTitle => 'Produkty';

  @override
  String get productsAdd => 'Dodaj produkt';

  @override
  String get productsFieldName => 'Imię';

  @override
  String get productsFieldUnitPrice => 'Cena jednostkowa';

  @override
  String get productsFieldTaxable => 'Podlega opodatkowaniu';

  @override
  String get productsColName => 'Imię';

  @override
  String get productsColUnitPrice => 'Cena jednostkowa';

  @override
  String get productsColTaxable => 'Podlega opodatkowaniu';

  @override
  String get reportsTitle => 'Raport dotyczący podatku od sprzedaży';

  @override
  String get reportsFrom => 'Od';

  @override
  String get reportsTo => 'Do';

  @override
  String get reportsRun => 'Uzyskaj raport';

  @override
  String get reportsColState => 'Stan';

  @override
  String get reportsColInvoices => 'Faktury';

  @override
  String get reportsColSales => 'Wyprzedaż';

  @override
  String get reportsColStateTax => 'Podatek państwowy';

  @override
  String get reportsColLocalTax => 'Podatek lokalny';

  @override
  String get reportsColTotalTax => 'Podatek całkowity';

  @override
  String get reportsEmpty => 'Brak danych za ten okres.';

  @override
  String get settingsTitle => 'Ustawienia biznesowe';

  @override
  String get settingsNote =>
      'Wybierz stany, w których musisz pobierać podatek od sprzedaży.';

  @override
  String get settingsFieldName => 'Nazwa firmy';

  @override
  String get settingsFieldState => 'Stan domowy (2 litery)';

  @override
  String get settingsFieldNexus => 'Stany podatku (oddzielone przecinkami)';

  @override
  String settingsSaved(String name, String nexus, String state) {
    return 'Zapisano: $name · $state · Stany podatku od sprzedaży: $nexus';
  }

  @override
  String get invoiceFormProductOptional => 'Produkt (opcjonalnie)';

  @override
  String get invoiceFormSaving => 'Zapisywanie…';

  @override
  String mobilePaymentRecorded(String amount, String number) {
    return '$number: $amount zebrane';
  }

  @override
  String mobileLoadFailed(String error) {
    return 'Nie można załadować: $error';
  }

  @override
  String mobileInvoiceSubtitle(String date, String state, String tax) {
    return '$date · $state · podatek $tax';
  }

  @override
  String get dashboardPanelReceivables => 'Należności';

  @override
  String get dashboardPanelTax => 'Podatek od sprzedaży';

  @override
  String get dashboardGaugeCollected => 'Zebrane';

  @override
  String get dashboardGaugeOverdue => 'Overdue';

  @override
  String get dashboardStatUnpaid => 'Niespłacone saldo';

  @override
  String get dashboardStatOverdue => 'Saldo zaległości';

  @override
  String get dashboardStatInvoices => 'Wystawione faktury';

  @override
  String get dashboardStatTax => 'Podatek od wystawionych faktur';

  @override
  String get dashboardPanelCollections => 'Oczekiwane kolekcje';

  @override
  String get dashboardPanelMonthly => 'Zafakturowane a pobrane';

  @override
  String get dashboardPanelTaxStates => 'Podatek od sprzedaży według stanu';

  @override
  String get dashboardKpiOverdue => 'Overdue';

  @override
  String get dashboardKpiCollected => 'Zebrane';

  @override
  String get dashboardKpiUnpaid => 'Niezapłacone';

  @override
  String get dashboardChartWeekTitle => 'Następne 12 tygodni, do terminu';

  @override
  String get dashboardChartOverdueBucket => 'Overdue';

  @override
  String get dashboardLegendInvoiced => 'Zafakturowane';

  @override
  String get dashboardLegendCollected => 'Zebrane';

  @override
  String get dashboardLegendExpected => 'Oczekiwano';

  @override
  String get dashboardNoData => 'Brak jeszcze danych.';

  @override
  String get dashboardStateUnknown => 'Brak stanu';

  @override
  String get settingsAccountTitle => 'Konto';

  @override
  String get settingsAccountNote =>
      'Profil Workspace dla tego konta. Logowanie nie zostało jeszcze połączone.';

  @override
  String get settingsBusinessTitle => 'Szczegóły biznesowe';

  @override
  String get notificationsTitle => 'Powiadomienia';

  @override
  String get notificationsOpen => 'Otwórz powiadomienia';

  @override
  String get notificationsEmpty => 'Brak zaległych faktur.';

  @override
  String notificationsOverdue(String amount, String number) {
    return '$number jest spóźnione: $amount z powodu';
  }

  @override
  String get navStockGroup => 'Zapas';

  @override
  String get navWarehouses => 'Magazyny';

  @override
  String get navTransfers => 'Transfery';

  @override
  String get navDeliveriesOut => 'Dostawy wychodzące';

  @override
  String get navDeliveriesIn => 'Dostawy przychodzące';

  @override
  String get navPriceLists => 'Cenniki';

  @override
  String get navMovements => 'Historia zapasów';

  @override
  String get navStockReport => 'Raport giełdowy';

  @override
  String get stockProductsTitle => 'Produkty i usługi';

  @override
  String get stockWarehousesTitle => 'Magazyny';

  @override
  String get stockTransfersTitle => 'Przesunięcia magazynowe';

  @override
  String get stockDeliveriesOutTitle => 'Dowody dostawy wychodzącej';

  @override
  String get stockDeliveriesInTitle => 'Przychodzące dowody dostawy';

  @override
  String get stockPriceListsTitle => 'Cenniki';

  @override
  String get stockHistoryTitle => 'Historia zapasów';

  @override
  String get stockReportTitle => 'Magazyn pod ręką';

  @override
  String get stockHistoryEmpty => 'Brak jeszcze ruchów zapasów.';

  @override
  String get stockFieldSku => 'SKU';

  @override
  String get stockFieldBarcode => 'Kod kreskowy';

  @override
  String get stockFieldCategory => 'Kategoria';

  @override
  String get stockFieldUnit => 'Jednostka miary';

  @override
  String get stockFieldPurchasePrice => 'Cena zakupu';

  @override
  String get stockFieldTrack => 'Śledź stan zapasów';

  @override
  String get stockFieldOpeningStock => 'Otwarcie zapasów';

  @override
  String get stockFieldOpeningWarehouse => 'Otwarcie magazynu towarowego';

  @override
  String get stockFieldCritical => 'Krytyczny poziom zapasów';

  @override
  String get stockFieldCriticalAlert => 'Powiadomienie o niskim stanie zapasów';

  @override
  String get stockChooseWarehouse => 'Wybierz magazyn';

  @override
  String get stockChooseCustomer => 'Wybierz klienta';

  @override
  String get stockChooseProduct => 'Wybierz produkt';

  @override
  String get stockAddWarehouse => 'Dodaj magazyn';

  @override
  String get stockFieldWarehouseName => 'Nazwa magazynu';

  @override
  String get stockFieldAddress => 'Address';

  @override
  String get stockFieldState => 'Stan';

  @override
  String get stockFieldFromWarehouse => 'Z magazynu';

  @override
  String get stockFieldToWarehouse => 'Do magazynu';

  @override
  String get stockFieldDeliveredBy => 'Dostarczone przez';

  @override
  String get stockFieldReceivedBy => 'Odebrano przez';

  @override
  String get stockFieldIssueDate => 'Date';

  @override
  String get stockCreateTransfer => 'Utwórz przelew';

  @override
  String get stockFieldShipFrom => 'Wysyłka z magazynu';

  @override
  String get stockFieldReceiveInto => 'Odbiór do magazynu';

  @override
  String get stockFieldCustomer => 'Klient';

  @override
  String get stockFieldCounterpartyOut => 'Nazwa klienta';

  @override
  String get stockFieldCounterpartyIn => 'Nazwa dostawcy';

  @override
  String get stockFieldTitle => 'Tytuł';

  @override
  String get stockFieldShipAddress => 'Adres do wysyłki';

  @override
  String get stockFieldCity => 'City';

  @override
  String get stockFieldZip => 'Kod pocztowy';

  @override
  String get stockFieldDeliveryMethod => 'Metoda wysyłki';

  @override
  String get stockMethodCarrier => 'Przewoźnik';

  @override
  String get stockMethodCourier => 'Kurier';

  @override
  String get stockFieldDriver => 'Nazwisko kierowcy';

  @override
  String get stockFieldVehiclePlate => 'Tablica pojazdu';

  @override
  String get stockCreateDeliveryOut => 'Utwórz wychodzący dowód dostawy';

  @override
  String get stockCreateDeliveryIn => 'Utwórz dowód dostawy przychodzącej';

  @override
  String get stockFieldListName => 'Nazwa cennika';

  @override
  String get stockFieldScope => 'Rabat dotyczy';

  @override
  String get stockScopeAll => 'Wszystkie produkty';

  @override
  String get stockScopeCategory => 'Kategoria';

  @override
  String get stockScopeSelected => 'Wybrane produkty';

  @override
  String get stockFieldBulkDiscount => 'Rabat%';

  @override
  String get stockColSelect => 'Wybierz';

  @override
  String get stockColDiscount => 'Rabat%';

  @override
  String get stockColNewPrice => 'Nowa cena';

  @override
  String get stockCreatePriceList => 'Utwórz cennik';

  @override
  String get stockColProduct => 'Produkt';

  @override
  String get stockColQuantity => 'Ilość';

  @override
  String get stockAddLine => 'Dodaj linię';

  @override
  String get stockColNumber => 'Numer';

  @override
  String get stockColDate => 'Date';

  @override
  String get stockColFrom => 'Od';

  @override
  String get stockColTo => 'Do';

  @override
  String get stockColMovement => 'Ruch';

  @override
  String get stockColWarehouse => 'Magazyn';

  @override
  String get stockColCounterparty => 'Klient / dostawca';

  @override
  String get stockColSku => 'SKU';

  @override
  String get stockColProductCode => 'Produkt';

  @override
  String get stockColOnHand => 'Pod ręką';

  @override
  String get stockColCostValue => 'Wartość kosztu';

  @override
  String get stockColSaleValue => 'Wartość sprzedaży';

  @override
  String get stockColProfit => 'Potencjalny zysk';

  @override
  String get stockTotalSaleValue => 'Szacowana wartość sprzedaży';

  @override
  String get stockTotalCostValue => 'Szacowana wartość kosztu';

  @override
  String get stockTotalProfit => 'Potencjalny zysk';

  @override
  String get stockUnitEach => 'Każdy';

  @override
  String get stockUnitBox => 'Pudełko';

  @override
  String get stockUnitPair => 'Para';

  @override
  String get stockUnitPound => 'Funt';

  @override
  String get stockUnitKilogram => 'Kilogram';

  @override
  String get stockUnitLiter => 'Litr';

  @override
  String get stockUnitHour => 'Godzina';

  @override
  String get stockTypeOpening => 'Otwarcie zapasów';

  @override
  String get stockTypeDeliveryOut => 'Dostawa wychodząca';

  @override
  String get stockTypeDeliveryIn => 'Dostawa przychodząca';

  @override
  String get stockTypeTransferOut => 'Przeniesienie';

  @override
  String get stockTypeTransferIn => 'Przenieś się';

  @override
  String get navCash => 'Gotówka i banki';

  @override
  String get navTemplates => 'Szablony';

  @override
  String get cashTitle => 'Gotówka i banki';

  @override
  String get cashReportTitle => 'Raport kasowy/bankowy';

  @override
  String get cashAccountsTitle => 'Konta';

  @override
  String get cashPeriodDay => 'Dzień';

  @override
  String get cashPeriodWeek => 'Tydzień';

  @override
  String get cashPeriodMonth => 'Miesiąc';

  @override
  String get cashPeriodYear => 'Rok';

  @override
  String get cashTotalInflow => 'Całkowita wpłata w gotówce';

  @override
  String get cashTotalBalance => 'Saldo całkowite';

  @override
  String get cashColName => 'Konto';

  @override
  String get cashColType => 'Wpisz';

  @override
  String get cashColInflow => 'Wpłać gotówkę';

  @override
  String get cashColBalance => 'Równowaga';

  @override
  String get cashReportEmpty => 'Nie ma jeszcze kont.';

  @override
  String get cashTypeCash => 'Gotówka';

  @override
  String get cashTypeBank => 'Bank';

  @override
  String get cashFieldName => 'Nazwa konta';

  @override
  String get cashFieldType => 'Wpisz';

  @override
  String get cashFieldCurrency => 'Waluta';

  @override
  String get cashFieldOpeningBalance => 'Bilans otwarcia';

  @override
  String get cashFieldOpeningDate => 'Data otwarcia';

  @override
  String get cashAdd => 'Zapisz konto';

  @override
  String get cashColCurrency => 'Waluta';

  @override
  String get cashColOpening => 'Bilans otwarcia';

  @override
  String get cashColOpeningDate => 'Data otwarcia';

  @override
  String get cashColActive => 'Aktywny';

  @override
  String get cashDeactivate => 'Dezaktywuj';

  @override
  String get cashActivate => 'Aktywuj';

  @override
  String get cashEmpty => 'Nie ma jeszcze kont.';

  @override
  String get templatesTitle => 'Szablony dokumentów';

  @override
  String get templatesTypeInvoice => 'Wzory faktur';

  @override
  String get templatesTypeQuote => 'Szablony ofert';

  @override
  String get templatesFieldName => 'Nazwa szablonu';

  @override
  String get templatesFieldTitle => 'Tytuł dokumentu';

  @override
  String get templatesFieldHeader => 'Notatka w nagłówku';

  @override
  String get templatesFieldFooter => 'Notatka w stopce';

  @override
  String get templatesFieldTaxBreakdown => 'Pokaż podział podatku';

  @override
  String get templatesFieldDefault => 'Ustaw jako domyślne';

  @override
  String get templatesAdd => 'Zapisz szablon';

  @override
  String get templatesColName => 'Szablon';

  @override
  String get templatesColTitle => 'Tytuł';

  @override
  String get templatesColFooter => 'Notatka w stopce';

  @override
  String get templatesColTaxBreakdown => 'Podział podatków';

  @override
  String get templatesColDefault => 'Domyślnie';

  @override
  String get templatesDefaultBadge => 'Domyślnie';

  @override
  String get templatesMakeDefault => 'Ustaw jako domyślny';

  @override
  String get templatesEmpty => 'Nie ma jeszcze szablonów.';

  @override
  String get navQuotes => 'Cytaty';

  @override
  String get quotesTitle => 'Cytaty';

  @override
  String get quotesNew => 'Nowy cytat';

  @override
  String get quotesFormTitle => 'Nowy cytat';

  @override
  String get quotesEmpty => 'Brak jeszcze cytatów.';

  @override
  String get quotesColNumber => 'Cytuj';

  @override
  String get quotesColCustomer => 'Klient';

  @override
  String get quotesColDate => 'Date';

  @override
  String get quotesColStatus => 'Stan';

  @override
  String get quotesColTotal => 'Razem';

  @override
  String get quotesColProduct => 'Produkt';

  @override
  String get quotesColDescription => 'Opis';

  @override
  String get quotesColQty => 'Ilość';

  @override
  String get quotesColUnitPrice => 'Cena jednostkowa';

  @override
  String get quotesColTaxable => 'Podlega opodatkowaniu';

  @override
  String get quotesStatusDraft => 'Projekt';

  @override
  String get quotesStatusSent => 'Wysłane';

  @override
  String get quotesStatusAccepted => 'Zaakceptowano';

  @override
  String get quotesStatusRejected => 'Odrzucony';

  @override
  String get quotesStatusConverted => 'Konwertowano na fakturę';

  @override
  String get quotesSend => 'Wyślij';

  @override
  String get quotesAccept => 'Zaakceptuj';

  @override
  String get quotesReject => 'Odrzuć';

  @override
  String get quotesConvert => 'Konwertuj na fakturę';

  @override
  String get quotesConvertedNote => 'Zafakturowane';

  @override
  String get quotesFieldCustomer => 'Klient';

  @override
  String get quotesFieldTitle => 'Tytuł cytatu';

  @override
  String get quotesFieldIssueDate => 'Data wydania';

  @override
  String get quotesFieldValidUntil => 'Ważne do';

  @override
  String get quotesFieldConditions => 'Warunki';

  @override
  String get quotesAddLine => 'Dodaj linię';

  @override
  String get quotesTotalEstimate => 'Szacowana suma';

  @override
  String get quotesSave => 'Zapisz wycenę';

  @override
  String get quotesConvertedMsg => 'Konwertowano na fakturę';

  @override
  String get navSalesReport => 'Raport sprzedaży';

  @override
  String get navCollectionsReport => 'Raport o zbiorach';

  @override
  String get navIncomeReport => 'Dochody i wydatki';

  @override
  String get salesReportTitle => 'Raport sprzedaży';

  @override
  String get salesReportWithTax => 'Podatki wliczone w cenę';

  @override
  String get salesReportWithoutTax => 'Bez podatków';

  @override
  String get salesReportColAmount => 'Kwota';

  @override
  String get salesReportEmpty => 'Brak faktur w tym okresie.';

  @override
  String get salesReportTotal => 'Razem';

  @override
  String get collectionsTitle => 'Raport o zbiorach';

  @override
  String get collectionsUnplanned => 'Nieplanowane';

  @override
  String get collectionsOverdue => 'Overdue';

  @override
  String get collectionsCollected => 'Zebrane w okresie';

  @override
  String get collectionsAvgOverdue => 'Śr. spóźnione';

  @override
  String get collectionsDays => 'dni';

  @override
  String get collectionsColBucket => 'Wiadro';

  @override
  String get collectionsColCount => 'Faktury';

  @override
  String get collectionsColAmount => 'Otwarte saldo';

  @override
  String get collectionsBucketUnplanned => 'Nieplanowane (bez terminu)';

  @override
  String get collectionsBucketCurrent => 'Bieżące';

  @override
  String get collectionsBucketDays130 => '1–30 dni opóźnienia';

  @override
  String get collectionsBucketDays3160 => '31–60 dni opóźnienia';

  @override
  String get collectionsBucketDays6190 => '61–90 dni opóźnienia';

  @override
  String get collectionsBucketDays91120 => '91–120 dni opóźnienia';

  @override
  String get collectionsBucketDays120Plus => '120+ dni opóźnienia';

  @override
  String get incomeReportTitle => 'Raport przychodów i wydatków';

  @override
  String get incomeReportIncome => 'Dochód (fakturowany)';

  @override
  String get incomeReportCollected => 'Zebrane';

  @override
  String get incomeReportExpenses => 'Wydatki';

  @override
  String get incomeReportNoExpenseModule =>
      'Śledzenie wydatków nie jest jeszcze dostępne, więc wydatki nie są uwzględnione.';

  @override
  String get navReportsHub => 'Raporty';

  @override
  String get navGroupSales => 'Wyprzedaż';

  @override
  String get navGroupFinance => 'Finanse';

  @override
  String get navGroupStock => 'Zapas';

  @override
  String get loginTitle => 'Zaloguj się';

  @override
  String get loginSubtitle => 'Użyj swojego konta na platformie Ayanlab.';

  @override
  String get loginEmail => 'E-mail';

  @override
  String get loginPassword => 'Hasło';

  @override
  String get loginSubmit => 'Zaloguj się';

  @override
  String get loginSigningIn => 'Logowanie…';

  @override
  String get loginFailed => 'Nieprawidłowy adres e-mail lub hasło.';

  @override
  String get loginLoadingPermissions => 'Ładowanie dostępu…';

  @override
  String get navLogout => 'Wyloguj się';

  @override
  String get authCreateAccount => 'Utwórz konto';

  @override
  String get authHaveAccount => 'Masz już konto? Zaloguj się';

  @override
  String get authForgotPassword => 'Zapomniałeś hasła?';

  @override
  String get authForgotUsername => 'Zapomniałeś nazwy użytkownika?';

  @override
  String get authSignupTitle => 'Utwórz swoje konto';

  @override
  String get authSignupSub =>
      'Twój administrator przydziela Ci dostęp po dołączeniu.';

  @override
  String get authFirstName => 'Imię';

  @override
  String get authLastName => 'Nazwisko';

  @override
  String get authPhone => 'Telefon komórkowy (USA)';

  @override
  String get authConfirmPassword => 'Potwierdź hasło';

  @override
  String get authPasswordShort => 'Użyj co najmniej 8 znaków.';

  @override
  String get authPasswordMismatch => 'Hasła nie pasują.';

  @override
  String get authSignupDone =>
      'Konto utworzone. Sprawdź swoją pocztę e-mail, aby ją potwierdzić, a następnie zaloguj się.';

  @override
  String get authForgotTitle => 'Zresetuj swoje hasło';

  @override
  String get authForgotSub =>
      'Wpisz swój adres e-mail lub telefon komórkowy. Jeśli konto istnieje, wyślemy link resetujący.';

  @override
  String get authSendLink => 'Wyślij link resetujący';

  @override
  String get authSentGeneric =>
      'Jeśli konto istnieje, wysłaliśmy na niego instrukcje. Otwórz link w e-mailu lub wklej poniższy kod.';

  @override
  String get authEmailOrPhone => 'E-mail lub telefon komórkowy';

  @override
  String get authBackToLogin => 'Wróć do logowania';

  @override
  String get authResetTitle => 'Wybierz nowe hasło';

  @override
  String get authResetSub => 'Wklej kod z emaila i wybierz nowe hasło.';

  @override
  String get authResetToken => 'Zresetuj kod';

  @override
  String get authNewPassword => 'Nowe hasło';

  @override
  String get authResetSubmit => 'Ustaw nowe hasło';

  @override
  String get authResetDone =>
      'Hasło zaktualizowane. Zaloguj się przy użyciu nowego hasła.';

  @override
  String get authUsernameTitle => 'Zapomniałeś swojej nazwy użytkownika?';

  @override
  String get authUsernameSub =>
      'Wpisz swój adres e-mail lub telefon komórkowy. Wyślemy Twój adres e-mail logowania na adres podany w pliku.';

  @override
  String get authUsernameSubmit => 'Wyślij nazwę użytkownika';

  @override
  String get authUsernameSent =>
      'Jeśli konto istnieje, wysłaliśmy do niego nazwę użytkownika.';

  @override
  String get authPendingAccess =>
      'Twoje konto nie ma jeszcze dostępu. Poproś administratora organizacji o przypisanie roli.';
}
