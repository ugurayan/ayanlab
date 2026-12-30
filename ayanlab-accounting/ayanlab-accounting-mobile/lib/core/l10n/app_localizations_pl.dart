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

  @override
  String get customersColCompany => 'Firma';

  @override
  String get customersColTaxId => 'EIN/SSN';

  @override
  String get customersColCurrency => 'Waluta';

  @override
  String get quotesConvertUsdOnly =>
      'Na razie można przeliczać tylko notowania w USD';

  @override
  String get quoteFormNamePlaceholder => 'np. Roczna wycena licencji';

  @override
  String get quoteFormCustomer => 'Klient';

  @override
  String get quoteFormCustomerPlaceholder =>
      'Wpisz co najmniej 3 litery, aby wyszukać klientów';

  @override
  String get quoteFormCustomerHint =>
      'Wyszukiwanie według nazwy, firmy, adresu e-mail lub identyfikatora podatkowego.';

  @override
  String get quoteFormTypeMore => 'Wpisz co najmniej 3 litery, aby wyszukać.';

  @override
  String get quoteFormNoMatch =>
      'Nie znaleziono pasującego klienta. Dodaj nowy z panelu.';

  @override
  String get quoteFormAddNewCustomer => 'Dodaj nowego klienta';

  @override
  String get quoteFormChangeCustomer => 'Zmień';

  @override
  String get quoteFormTerms => 'Warunki';

  @override
  String get quoteFormTermSameDay => 'Tego samego dnia';

  @override
  String quoteFormTermDays(String days) {
    return 'Sieć $days';
  }

  @override
  String get quoteFormCurrency => 'Waluta';

  @override
  String get quoteFormChangeCurrency => 'Zmień walutę';

  @override
  String quoteFormExchangeRate(String code) {
    return 'Kurs wymiany (USD za 1 $code)';
  }

  @override
  String get quoteFormNeedRate => 'Wprowadź kurs wymiany tej waluty.';

  @override
  String get quoteFormConditionsPlaceholder =>
      'Okres ważności, warunki płatności i inne uwagi dla klienta.';

  @override
  String get quoteFormColAmount => 'Kwota';

  @override
  String get quoteFormSubtotal => 'Suma częściowa';

  @override
  String get quoteFormTaxNote =>
      'Podatek od sprzedaży (obliczony przy zapisie)\nOdpowiednik ⟦17⟧USD';

  @override
  String get quoteFormUsdEquivalent => 'Odpowiednik w USD';

  @override
  String get customerDrawerTitle => 'Dodaj informacje o kliencie';

  @override
  String get customerDrawerType => 'Wpisz';

  @override
  String get customerDrawerTypeBusiness => 'Business';

  @override
  String get customerDrawerTypeIndividual => 'Indywidualnie';

  @override
  String get customerDrawerTypeBusinessNote =>
      'Obejmuje spółki z oo, korporacje, spółki osobowe i wszystkie inne spółki.';

  @override
  String get customerDrawerTypeIndividualNote =>
      'Osoba działająca we własnym imieniu.';

  @override
  String get customerDrawerTaxIdEin => 'EIN';

  @override
  String get customerDrawerTaxIdSsn => 'SSN';

  @override
  String get customerDrawerTaxIdInvalid => 'Wprowadź 9 cyfr.';

  @override
  String get customerDrawerCompanyName => 'Nazwa firmy';

  @override
  String get customerDrawerShortName => 'Wyświetlana nazwa';

  @override
  String get customerDrawerFullName => 'Pełne imię i nazwisko';

  @override
  String get customerDrawerPhone => 'Telefon';

  @override
  String get customerDrawerEmail => 'E-mail';

  @override
  String get customerDrawerAddress => 'Address';

  @override
  String get customerDrawerForeignAddress =>
      'Adres znajduje się poza Stanami Zjednoczonymi';

  @override
  String get customerDrawerZip => 'Kod pocztowy';

  @override
  String get customerDrawerCity => 'City';

  @override
  String get customerDrawerStateCounty => 'Stan, hrabstwo';

  @override
  String get customerDrawerState => 'Stan';

  @override
  String get customerDrawerCounty => 'Powiat';

  @override
  String get customerDrawerExemption =>
      'Zaświadczenie o zwolnieniu z podatku od sprzedaży';

  @override
  String get customerDrawerCurrency => 'Waluta';

  @override
  String get customerDrawerRateType => 'Kurs wymiany';

  @override
  String get customerDrawerRateBuy => 'Kup';

  @override
  String get customerDrawerRateSell => 'Sprzedaj';

  @override
  String get customerDrawerOk => 'OK';

  @override
  String get commonLoading => 'Ładowanie…';

  @override
  String get navTransferApprovals => 'Zgody na transfer';

  @override
  String get whTitle => 'Magazyny';

  @override
  String get whAdd => 'Dodaj magazyn';

  @override
  String get whSearch => 'Wyszukiwanie według nazwy lub adresu';

  @override
  String get whColName => 'Magazyn';

  @override
  String get whColAddress => 'Address';

  @override
  String get whColProducts => 'Produkty';

  @override
  String get whColUnits => 'Jednostki w magazynie';

  @override
  String get whColValue => 'Wartość sprzedaży (bez podatku)';

  @override
  String get whEmpty => 'Nie ma jeszcze magazynów.';

  @override
  String get whNoMatch => 'Żaden magazyn nie pasuje do Twojego wyszukiwania.';

  @override
  String get whDefaultBadge => 'Domyślnie';

  @override
  String get whInactiveBadge => 'Nieaktywny';

  @override
  String get whNewTitle => 'Nowy magazyn';

  @override
  String get whEditTitle => 'Edytuj magazyn';

  @override
  String get whEdit => 'Edytuj';

  @override
  String get whBack => 'Back';

  @override
  String get whCancel => 'Anuluj';

  @override
  String get whSave => 'Zapisz';

  @override
  String get whSectionInfo => 'Magazyn';

  @override
  String get whFieldName => 'Oficjalna nazwa';

  @override
  String get whFieldDisplayName => 'Wyświetlana nazwa';

  @override
  String get whFieldDisplayHint =>
      'Pokazane na listach. Pozostaw puste, aby użyć oficjalnej nazwy.';

  @override
  String get whSectionAddress => 'Address';

  @override
  String get whSearchLabel => 'Adres wyszukiwania (Google)';

  @override
  String get whSearchPlaceholder => 'Zacznij wpisywać adres…';

  @override
  String get whSearchHint =>
      'Wpisz co najmniej 3 znaki. Wybierz wynik, aby wypełnić pola adresu.';

  @override
  String get whFieldAddress1 => 'Linia adresu 1';

  @override
  String get whFieldAddress2 => 'Linia adresu 2';

  @override
  String get whFieldAddress2Hint => 'Pokój, piętro, apartament itp.';

  @override
  String get whFieldCity => 'City';

  @override
  String get whFieldState => 'Stan';

  @override
  String get whFieldZip => 'Kod pocztowy';

  @override
  String get whSectionMore => 'Szczegóły magazynu';

  @override
  String get whFieldDescription => 'Opis';

  @override
  String get whFieldDefault =>
      'Magazyn domyślny (używany, gdy transakcja nie ma magazynu)';

  @override
  String get whFieldActive => 'Aktywny';

  @override
  String get whAddressHeading => 'Address';

  @override
  String get whNoAddress => 'Brak adresu w aktach.';

  @override
  String get whTabProducts => 'Produkty';

  @override
  String get whTabHistory => 'Historia zapasów';

  @override
  String get whColProduct => 'Nazwa produktu';

  @override
  String get whColOnHand => 'Ilość zapasów';

  @override
  String get whColCost => 'Zakup (bez podatku)';

  @override
  String get whColSale => 'Wyprzedaż (bez podatku)';

  @override
  String get whProductsEmpty => 'W tym magazynie nie ma żadnych produktów.';

  @override
  String get whColDate => 'Date';

  @override
  String get whColMovement => 'Ruch';

  @override
  String get whColQuantity => 'Ilość';

  @override
  String get whColReference => 'Odniesienie';

  @override
  String get whHistoryEmpty => 'Brak jeszcze ruchów zapasów.';

  @override
  String get trNew => 'Nowy transfer';

  @override
  String get trNewTitle => 'Nowy transfer magazynu';

  @override
  String get trEditTitle => 'Edytuj przesunięcie magazynowe';

  @override
  String get trBack => 'Back';

  @override
  String get trEdit => 'Edytuj';

  @override
  String get trPrint => 'Drukuj';

  @override
  String get trSaveNew => 'Zapisz przelew';

  @override
  String get trSaveEdit => 'Zapisz zmiany';

  @override
  String get trApprovalsTitle => 'Zgody na transfer';

  @override
  String get trFilterLabel => 'Filtruj przelewy według statusu';

  @override
  String get trFilterAll => 'Wszystkie';

  @override
  String get trEmpty => 'Żaden transfer nie pasuje do tego filtra.';

  @override
  String get trColTitle => 'Tytuł';

  @override
  String get trColStatus => 'Stan';

  @override
  String get trFieldTitle => 'Nazwa transferu';

  @override
  String get trFieldIssueDate => 'Utworzono dnia';

  @override
  String get trFieldShipAt => 'Wysłano o godz';

  @override
  String get trStatusInProgress => 'W toku';

  @override
  String get trStatusChangesRequested => 'Zażądano zmian';

  @override
  String get trStatusApproved => 'Zatwierdzono';

  @override
  String get trStatusCompleted => 'Ukończono';

  @override
  String get trStatusRejected => 'Odrzucony';

  @override
  String get trApprove => 'Zatwierdź';

  @override
  String get trRequestChanges => 'Poproś o zmiany';

  @override
  String get trReject => 'Odrzuć';

  @override
  String get trComplete => 'Oznacz jako wysłane (ukończone)';

  @override
  String get trCompleteHint =>
      'Zatwierdzono. Gdy towar opuści magazyn źródłowy, zaznacz transfer jako zakończony, aby zaktualizować stany magazynowe.';

  @override
  String get trNoteLabel =>
      'Notatka (wymagana w przypadku zmian lub odrzucenia)';

  @override
  String get trNoteRequiredChanges => 'Opisz, co należy poprawić.';

  @override
  String get trNoteRequiredReject => 'Podaj powód odrzucenia przelewu.';

  @override
  String get trLastNote => 'Ostatnia notatka';

  @override
  String get trResubmitHint =>
      'Edytuj i zapisz przelew, aby odesłać go do zatwierdzenia.';

  @override
  String get trEventsHeading => 'Historia';

  @override
  String get trEventCreated => 'Utworzono';

  @override
  String get trEventUpdated => 'Edytowano';

  @override
  String get trEventResubmitted => 'Przesłano ponownie do zatwierdzenia';

  @override
  String get trEventApproved => 'Zatwierdzono';

  @override
  String get trEventChangesRequested => 'Zażądano zmian';

  @override
  String get trEventRejected => 'Odrzucony';

  @override
  String get trEventCompleted => 'Zakończono (przeniesiono zapasy)';

  @override
  String get trSlipTitle => 'Dowód przeniesienia magazynu';

  @override
  String get trApprovedBy => 'Zatwierdzono dnia';

  @override
  String get navDeliveryApprovals => 'Zatwierdzenia dostawy';

  @override
  String get whFieldCode => 'Kod magazynu';

  @override
  String get whFieldCodeHint =>
      'Krótki unikalny kod, np. WH-001. Pozostaw puste, aby je wygenerować.';

  @override
  String get whFieldType => 'Typ magazynu';

  @override
  String get whFieldContactName => 'Osoba kontaktowa';

  @override
  String get whFieldContactPhone => 'Telefon kontaktowy';

  @override
  String get whFieldNegative =>
      'Pozwól, aby zapasy spadły do wartości ujemnej (wysyłki nie są blokowane)';

  @override
  String get whNegativeAllowed => 'Dopuszczalne zapasy ujemne';

  @override
  String get whTypeOwn => 'Własny magazyn';

  @override
  String get whTypeWarehouseOnly => 'Tylko magazyn';

  @override
  String get whTypeThirdParty => 'Firma trzecia (3PL)';

  @override
  String get whTypeTransit => 'Transport/przesyłka';

  @override
  String get dlApprovalsTitle => 'Zatwierdzenie listu przewozowego';

  @override
  String get dlNewOut => 'Nowy dowód dostawy wychodzącej';

  @override
  String get dlNewIn => 'Nowy dowód dostawy przychodzącej';

  @override
  String get dlColDirection => 'Kierunek';

  @override
  String get dlDirOut => 'Wychodzące';

  @override
  String get dlDirIn => 'Przychodzące';

  @override
  String get dlFormOut => 'Dowód dostawy wychodzącej';

  @override
  String get dlFormIn => 'Przychodzący dowód dostawy';

  @override
  String get dlSaveNew => 'Zapisz dowód dostawy';

  @override
  String get dlSaveEdit => 'Zapisz zmiany';

  @override
  String get dlCompletedHint => 'Zakończono. Zarejestrowano ruchy zapasów.';

  @override
  String get dlCompleteHintOut =>
      'Zatwierdzono. Gdy towar opuści magazyn, oznacz notatkę jako zakończoną, aby zmniejszyć stan magazynowy.';

  @override
  String get dlCompleteHintIn =>
      'Zatwierdzono. Gdy towar dotrze, zaznacz notatkę jako ukończoną, aby dodać zapasy.';

  @override
  String get dlCompleteOut => 'Oznacz jako wysłane (ukończone)';

  @override
  String get dlCompleteIn => 'Oznacz jako otrzymane (ukończone)';

  @override
  String get dlSlipTitle => 'Dowód dostawy';

  @override
  String get dlSignSender => 'Wysłane przez';

  @override
  String get dlSignReceiver => 'Odebrano przez';

  @override
  String get navGroupExpenses => 'Wydatki';

  @override
  String get navGroupCash => 'Gotówka';

  @override
  String get navStockCount => 'Ilość zapasów';

  @override
  String get navExpenses => 'Wydatki';

  @override
  String get navSuppliers => 'Dostawcy';

  @override
  String get navEmployees => 'Pracownicy';

  @override
  String get navExpenseReport => 'Raport wydatków';

  @override
  String get navPaymentReport => 'Raport płatności';

  @override
  String get navChecks => 'czeki';

  @override
  String get navCashBankReport => 'Raport kasowy i bankowy';

  @override
  String get navCashFlow => 'Raport przepływów pieniężnych';

  @override
  String get commonEdit => 'Edytuj';

  @override
  String get supTitle => 'Dostawcy';

  @override
  String get supSearch => 'Wyszukaj nazwę, firmę lub numer EIN';

  @override
  String get supEdit => 'Edytuj dostawcę';

  @override
  String get supNew => 'Nowy dostawca';

  @override
  String get supName => 'Imię';

  @override
  String get supCompanyName => 'Nazwa firmy';

  @override
  String get supType => 'Wpisz';

  @override
  String get supTypeBusiness => 'Business';

  @override
  String get supTypeIndividual => 'Indywidualnie';

  @override
  String get supEin => 'EIN';

  @override
  String get supSsn => 'SSN';

  @override
  String get supEmail => 'E-mail';

  @override
  String get supPhone => 'Telefon';

  @override
  String get supFax => 'Faks';

  @override
  String get supAddress => 'Address';

  @override
  String get supCity => 'City';

  @override
  String get supState => 'Stan';

  @override
  String get supZip => 'ZIP';

  @override
  String get supRouting => 'Numer rozliczeniowy';

  @override
  String get supAccount => 'Numer konta';

  @override
  String get supCurrency => 'Waluta';

  @override
  String get supPriceList => 'Cennik';

  @override
  String get supPriceListBuy => 'Kup (KUP)';

  @override
  String get supPriceListSell => 'Wyprzedaż (SPRZEDAJ)';

  @override
  String get supOpeningBalance => 'Bilans otwarcia';

  @override
  String get supContacts => 'Kontakty';

  @override
  String get supContactName => 'Nazwa kontaktu';

  @override
  String get supAddContact => 'Dodaj kontakt';

  @override
  String get supEmpty => 'Nie ma jeszcze dostawców.';

  @override
  String get empTitle => 'Pracownicy';

  @override
  String get empEdit => 'Edytuj pracownika';

  @override
  String get empNew => 'Nowy pracownik';

  @override
  String get empFullName => 'Pełne imię i nazwisko';

  @override
  String get empEmail => 'E-mail';

  @override
  String get empSsn => 'SSN';

  @override
  String get empSsnHint => 'Zapisywane są tylko 4 ostatnie cyfry.';

  @override
  String get empRouting => 'Numer rozliczeniowy';

  @override
  String get empAccount => 'Numer konta';

  @override
  String get empCategory => 'Kategoria';

  @override
  String get empActive => 'Aktywny';

  @override
  String get empInactive => 'nieaktywny';

  @override
  String get empEmpty => 'Nie ma jeszcze pracowników.';

  @override
  String get expTitle => 'Wydatki';

  @override
  String get expNew => 'Nowy wydatek';

  @override
  String get expEdit => 'Edytuj wydatek';

  @override
  String get expFilter => 'Filtruj według statusu płatności';

  @override
  String get expFilterAll => 'Wszystkie';

  @override
  String get expTitleField => 'Tytuł';

  @override
  String get expSupplier => 'Dostawca';

  @override
  String get expEmployee => 'Pracownik (płatny z kieszeni)';

  @override
  String get expCategory => 'Kategoria';

  @override
  String get expTags => 'Tagi';

  @override
  String get expDate => 'Data wydatku';

  @override
  String get expDueDate => 'Termin';

  @override
  String get expTotalWithTax => 'Razem (z podatkiem)';

  @override
  String get expTaxRate => 'Stawka podatku od sprzedaży%';

  @override
  String expPreview(String subtotal, String tax) {
    return 'Suma częściowa $subtotal · Podatek $tax';
  }

  @override
  String get expPaymentStatus => 'Stan płatności';

  @override
  String get expPayAccount => 'Zapłacone z konta';

  @override
  String get expPayMethod => 'Metoda';

  @override
  String get expPayDate => 'Data płatności';

  @override
  String get expPayAmount => 'Kwota';

  @override
  String get expRecordPayment => 'Zarejestruj płatność';

  @override
  String get expNumber => 'Nie.';

  @override
  String get expPayee => 'Dostawca / pracownik';

  @override
  String get expStatus => 'Stan';

  @override
  String get expTotal => 'Razem';

  @override
  String get expOpen => 'Otwarta kwota';

  @override
  String get expSubtotal => 'Suma częściowa';

  @override
  String get expTax => 'Podatek od sprzedaży';

  @override
  String get expPayments => 'Płatności';

  @override
  String get expNoPayments => 'Brak jeszcze płatności.';

  @override
  String get expEmpty => 'Brak wydatków w tym widoku.';

  @override
  String get expStatusUnpaid => 'Aby zapłacić';

  @override
  String get expStatusPaid => 'Płatne';

  @override
  String get expStatusEmployeePaid => 'Płacone przez pracownika';

  @override
  String get chkTitle => 'czeki';

  @override
  String get chkDirection => 'Kierunek';

  @override
  String get chkDirReceived => 'Otrzymano';

  @override
  String get chkDirIssued => 'Wydano';

  @override
  String get chkNumber => 'Sprawdź nr.';

  @override
  String get chkBank => 'Bank';

  @override
  String get chkFrom => 'Odebrano od';

  @override
  String get chkTo => 'Wydano dla';

  @override
  String get chkAmount => 'Kwota';

  @override
  String get chkDueDate => 'Termin';

  @override
  String get chkAccount => 'Konto';

  @override
  String get chkAdd => 'Dodaj czek';

  @override
  String get chkStatus => 'Stan';

  @override
  String get chkActions => 'Działania';

  @override
  String get chkClear => 'Wyczyść';

  @override
  String get chkBounce => 'Odbicie';

  @override
  String get chkChooseAccount =>
      'Wybierz rachunek pieniężny, na który zostanie przelany czek.';

  @override
  String get chkEmpty => 'Brak kontroli w tym widoku.';

  @override
  String get chkStatusPending => 'Oczekujące';

  @override
  String get chkStatusCleared => 'Wyczyszczono';

  @override
  String get chkStatusBounced => 'Odbicie';

  @override
  String get cashMovementsTitle => 'Ręczne przepływy pieniężne';

  @override
  String get cashAccount => 'Konto';

  @override
  String get cashDirection => 'Kierunek';

  @override
  String get cashDirIn => 'W';

  @override
  String get cashDirOut => 'Out';

  @override
  String get cashAmount => 'Kwota';

  @override
  String get cashDate => 'Date';

  @override
  String get cashDescription => 'Opis';

  @override
  String get cashAddMovement => 'Dodaj ruch';

  @override
  String get cashNoMovements => 'Brak ruchów na tym koncie.';

  @override
  String get rptExpenseTitle => 'Raport wydatków';

  @override
  String get rptPaymentTitle => 'Raport płatności';

  @override
  String get rptCashBankTitle => 'Raport kasowy i bankowy';

  @override
  String get rptCashFlowTitle => 'Prognoza przepływów pieniężnych';

  @override
  String get rptCashFlowMode => 'Okres prognozy';

  @override
  String get rptCategory => 'Kategoria';

  @override
  String get rptCount => 'Policz';

  @override
  String get rptPaid => 'Płatne';

  @override
  String get rptOpen => 'Open';

  @override
  String get rptTotal => 'Razem';

  @override
  String get rptTotalPaid => 'Całkowita zapłata';

  @override
  String get rptMethod => 'Metoda';

  @override
  String get rptInflow => 'Napływ';

  @override
  String get rptOutflow => 'Odpływ';

  @override
  String get rptNet => 'Sieć';

  @override
  String get rptEmpty => 'Brak danych za ten okres.';

  @override
  String get rptTodayBalance => 'Saldo dzisiaj';

  @override
  String get rptOverdueReceipts => 'Zaległe wpływy';

  @override
  String get rptOverduePayments => 'Zaległe płatności';

  @override
  String get rptTwelveWeeks => '12 tygodni';

  @override
  String get rptTwelveMonths => '12 miesięcy';

  @override
  String get rptPeriod => 'Kropka';

  @override
  String get rptReceipts => 'Potwierdzenia';

  @override
  String get rptPayments => 'Płatności';

  @override
  String get rptClosing => 'Saldo zamknięcia';

  @override
  String get scTitle => 'Ilość zapasów';

  @override
  String get scWarehouse => 'Magazyn';

  @override
  String get scNote => 'Notatka licznikowa (opcjonalnie)';

  @override
  String get scSave => 'Zapisz liczbę';

  @override
  String get scSystem => 'Ilość systemu';

  @override
  String get scCounted => 'Liczona ilość';

  @override
  String get scDifference => 'Różnica';

  @override
  String get scEmpty => 'Brak śledzonych produktów.';

  @override
  String scSaved(String lines, String net) {
    return 'Zapisana liczba: $lines skorygowana linia(e), zmiana netto $net.';
  }

  @override
  String get pdOpen => 'Szczegóły';

  @override
  String get pdTabStock => 'Historia zapasów';

  @override
  String get pdTabPrices => 'Historia cen';

  @override
  String get pdTabSales => 'Wyprzedaż';

  @override
  String get pdTabPurchases => 'Zakupy';

  @override
  String get pdWhen => 'Date';

  @override
  String get pdWarehouse => 'Magazyn';

  @override
  String get pdType => 'Wpisz';

  @override
  String get pdQuantity => 'Ilość';

  @override
  String get pdReference => 'Odniesienie';

  @override
  String get pdBy => 'Do';

  @override
  String get pdInvoice => 'Faktura';

  @override
  String get pdUnitPrice => 'Cena jednostkowa';

  @override
  String get pdAmount => 'Kwota';

  @override
  String get pdDeliveryNote => 'Dowód dostawy';

  @override
  String get pdCounterparty => 'Kontrahent';

  @override
  String get pdEmpty => 'Nie ma jeszcze historii.';

  @override
  String get quoteFormUsdPerUnit => 'USD za 1 jednostkę';

  @override
  String get authEmailInvalid =>
      'Wpisz prawidłowy adres e-mail, np. imie@przyklad.pl.';

  @override
  String get authNameShort => 'Użyj co najmniej 2 znaków.';

  @override
  String get authPhoneInvalid =>
      'Wpisz prawidłowy 10-cyfrowy amerykański numer komórkowy.';

  @override
  String get authPasswordRules =>
      'Hasło musi mieć co najmniej 8 znaków, w tym wielką literę, małą literę i cyfrę.';

  @override
  String get authRuleLength => 'Co najmniej 8 znaków';

  @override
  String get authRuleUpper => 'Jedna wielka litera';

  @override
  String get authRuleLower => 'Jedna mała litera';

  @override
  String get authRuleDigit => 'Jedna cyfra';

  @override
  String get authVerifyTitle => 'Zweryfikuj dane kontaktowe';

  @override
  String get authVerifySub =>
      'Wysyłamy 6-cyfrowy kod na e-mail i numer komórkowy. Wpisz każdy kod, aby kontynuować.';

  @override
  String get authVerifyEmailLabel => 'E-mail';

  @override
  String get authVerifySmsLabel => 'Komórka';

  @override
  String get authVerifySendEmail => 'Wyślij kod e-mailem';

  @override
  String get authVerifySendSms => 'Wyślij kod SMS';

  @override
  String get authVerifyResend => 'Wyślij nowy kod';

  @override
  String get authVerifyCode => '6-cyfrowy kod';

  @override
  String get authVerifyConfirm => 'Zweryfikuj';

  @override
  String get authVerifySent => 'Kod wysłany. Wygasa za 10 minut.';

  @override
  String get authVerifyNotDelivered =>
      'Nie udało się teraz wysłać kodu. Spróbuj ponownie za kilka minut.';

  @override
  String get authVerifyWrongCode =>
      'Kod jest nieprawidłowy lub wygasł. Poproś o nowy.';

  @override
  String get authVerifyDone => 'Zweryfikowano';

  @override
  String get authVerifyContinue => 'Dalej';

  @override
  String get authVerifyNeedBoth =>
      'Zweryfikuj e-mail i numer komórkowy, aby kontynuować.';

  @override
  String get authEmailTaken =>
      'Konto z tym e-mailem już istnieje. Zaloguj się zamiast tego.';

  @override
  String get authMobileTaken =>
      'Konto z tym numerem już istnieje. Zaloguj się zamiast tego.';

  @override
  String get authCheckFailed =>
      'Nie udało się teraz sprawdzić. Opuść pole i spróbuj ponownie.';

  @override
  String get authRuleMatch => 'Hasła są takie same';

  @override
  String get gsAgreeAccuracyText =>
      'Oświadczam, że podane dane firmy są prawidłowe i że jestem upoważniony/a do działania w imieniu tej organizacji.';

  @override
  String get gsAgreeCommLink => 'Zgoda na komunikację elektroniczną';

  @override
  String get gsAgreeCommText =>
      'Wyrażam zgodę na otrzymywanie od Ayanlab wiadomości e-mail, SMS-ów i powiadomień w aplikacji dotyczących mojego konta i rozliczeń podatkowych.';

  @override
  String get gsAgreeEsignLink => 'Zgoda na podpis elektroniczny';

  @override
  String get gsAgreeEsignText =>
      'Wyrażam zgodę na elektroniczne otrzymywanie i podpisywanie dokumentów, zgodnie z Zgodą E-Sign.';

  @override
  String get gsAgreementsSub =>
      'Przeczytaj każdy dokument i zaznacz go, aby kontynuować. Przycisk aktywuje się, gdy zaznaczysz wszystkie pięć.';

  @override
  String get gsAgreementsTitle => 'Ostatni krok';

  @override
  String get gsAgreePrivacyLink => 'Informacja o prywatności';

  @override
  String get gsAgreePrivacyText =>
      'Przeczytałem/am Informację o prywatności i wyrażam zgodę na przetwarzanie i udostępnianie moich danych osobowych zgodnie z jej treścią.';

  @override
  String get gsAgreeTermsLink => 'Regulamin usługi';

  @override
  String get gsAgreeTermsText =>
      'Przeczytałem/am Regulamin usługi i go akceptuję.';

  @override
  String get gsBack => 'Wstecz';

  @override
  String get gsCheckApproval => 'Organizacja zatwierdzona';

  @override
  String get gsCheckCompany => 'Profil firmy zapisany';

  @override
  String get gsCheckDocuments => 'Wymagane dokumenty przesłane';

  @override
  String get gsCheckEmail => 'E-mail zweryfikowany';

  @override
  String get gsCheckMobile => 'Telefon zweryfikowany';

  @override
  String get gsCompanySub =>
      'Podaj dane prawne firmy tak, jak są w dokumentach IRS i stanowych.';

  @override
  String get gsCompanyTitle => 'Dane firmy';

  @override
  String get gsContinue => 'Dalej';

  @override
  String get gsDocOptional => 'Opcjonalne';

  @override
  String get gsDocRequired => 'Wymagane';

  @override
  String get gsDocsWebOnly =>
      'Na razie dokumenty przesyła się tylko w aplikacji internetowej.';

  @override
  String get gsDocumentsNeedCompany => 'Najpierw zapisz dane firmy.';

  @override
  String get gsDocumentsSub =>
      'Prześlij wymagane dokumenty w aplikacji internetowej, a następnie wyślij organizację do weryfikacji.';

  @override
  String get gsDocumentsTitle => 'Dokumenty i zatwierdzenie';

  @override
  String get gsEinLocked => 'EIN nie można zmienić po zatwierdzeniu.';

  @override
  String get gsEntityCCorporation => 'Spółka C';

  @override
  String get gsEntityLLC => 'Spółka z ograniczoną odpowiedzialnością (LLC)';

  @override
  String get gsEntityNonprofit => 'Organizacja non-profit';

  @override
  String get gsEntityPartnership => 'Spółka osobowa';

  @override
  String get gsEntitySCorporation => 'Spółka S';

  @override
  String get gsEntitySoleProprietorship => 'Jednoosobowa działalność';

  @override
  String get gsErrEin => 'Wpisz 9-cyfrowy EIN, np. 12-3456789.';

  @override
  String get gsErrEmail => 'Wpisz poprawny adres e-mail.';

  @override
  String gsErrLength(int min, int max) {
    return 'Wpisz od $min do $max znaków.';
  }

  @override
  String get gsErrPercent => 'Wpisz liczbę całkowitą od 1 do 100.';

  @override
  String get gsErrPhone =>
      'Wpisz poprawny 10-cyfrowy amerykański numer telefonu.';

  @override
  String get gsErrRequired => 'To pole jest wymagane.';

  @override
  String get gsErrUrl => 'Zacznij od http:// lub https://';

  @override
  String get gsErrZip => 'Wpisz 5-cyfrowy kod pocztowy lub ZIP+4.';

  @override
  String get gsFAddress1 => 'Adres';

  @override
  String get gsFAddress2 => 'Lokal / numer (opcjonalnie)';

  @override
  String get gsFBusinessEmail => 'E-mail firmowy (opcjonalnie)';

  @override
  String get gsFCity => 'Miasto';

  @override
  String get gsFDba => 'DBA / nazwa handlowa (opcjonalnie)';

  @override
  String get gsFEin => 'EIN (numer identyfikacyjny pracodawcy)';

  @override
  String get gsFEntityType => 'Typ podmiotu';

  @override
  String get gsFIndustry => 'Branża (opcjonalnie)';

  @override
  String get gsFLegalName => 'Nazwa prawna firmy';

  @override
  String get gsFOwnerName => 'Imię i nazwisko';

  @override
  String get gsFOwnerPercent => 'Procent udziałów';

  @override
  String get gsFOwnerTitle => 'Stanowisko (np. Owner, CEO lub Managing Member)';

  @override
  String get gsFPhone => 'Telefon firmowy (USA)';

  @override
  String get gsFState => 'Stan';

  @override
  String get gsFStateFormed => 'Stan rejestracji';

  @override
  String get gsFWebsite => 'Strona internetowa (opcjonalnie)';

  @override
  String get gsFZip => 'Kod pocztowy';

  @override
  String get gsHomeOpening =>
      'Wszystko zatwierdzone. Przestrzeń robocza otworzy się przy kolejnym uruchomieniu aplikacji.';

  @override
  String get gsHomeSub =>
      'Wykonaj te kroki. Pozostałe strony otworzą się, gdy wszystkie będą gotowe.';

  @override
  String gsHomeTitle(String name) {
    return 'Witaj, $name';
  }

  @override
  String get gsHomeWaiting =>
      'Twoja organizacja czeka na zatwierdzenie. Dostęp otrzymasz od razu po zatwierdzeniu.';

  @override
  String get gsLockedHint =>
      'Otworzy się, gdy e-mail, telefon i firma zostaną zweryfikowane i zatwierdzone';

  @override
  String get gsNavCompany => 'Firma';

  @override
  String get gsNavDocuments => 'Dokumenty i zatwierdzenie';

  @override
  String get gsNavHome => 'Pierwsze kroki';

  @override
  String get gsNavProfile => 'Profil';

  @override
  String get gsNavVerifyEmail => 'Weryfikacja e-mail';

  @override
  String get gsNavVerifyMobile => 'Weryfikacja telefonu';

  @override
  String get gsNo => 'Nie';

  @override
  String get gsOpen => 'Otwórz';

  @override
  String get gsProfileName => 'Imię i nazwisko';

  @override
  String get gsProfileOrg => 'Organizacja';

  @override
  String get gsProfileSub => 'Dane konta i status weryfikacji.';

  @override
  String get gsProfileTitle => 'Profil';

  @override
  String gsReviewStatus(String status) {
    return 'Status weryfikacji: $status';
  }

  @override
  String get gsSaveContinue => 'Zapisz i kontynuuj';

  @override
  String get gsSectionAddress => 'Adres firmy';

  @override
  String get gsSectionContact => 'Kontakt';

  @override
  String get gsSectionOwner => 'Właściciel lub osoba podpisująca';

  @override
  String get gsStepAgreements => '3. Zgody';

  @override
  String get gsStepCompany => '2. Firma';

  @override
  String get gsSubmitReview => 'Wyślij do weryfikacji';

  @override
  String get gsVerifyEmailLabel => 'E-mail';

  @override
  String get gsVerifyEmailSub => 'Wpisz 6-cyfrowy kod wysłany na Twój e-mail.';

  @override
  String get gsVerifyMobileLabel => 'Telefon';

  @override
  String get gsVerifyMobileSub =>
      'Wpisz 6-cyfrowy kod wysłany na Twój telefon.';

  @override
  String get gsYes => 'Tak';

  @override
  String get authEmailLabel => 'E-mail';

  @override
  String get gsStepOrg => '1. Organizacja';

  @override
  String get gsOrgTitle => 'Wybierz swoją organizację';

  @override
  String get gsOrgSub =>
      'Dołącz do firmy, która już korzysta z Ayanlab, lub utwórz nową organizację. Dołączenie wymaga zgody administratora.';

  @override
  String get gsOrgJoinTitle => 'Dołącz do istniejącej organizacji';

  @override
  String get gsOrgSearchHint => 'Nazwa lub kod organizacji';

  @override
  String get gsOrgSearch => 'Szukaj';

  @override
  String get gsOrgNone =>
      'Żadna zatwierdzona organizacja nie pasuje do wyszukiwania.';

  @override
  String get gsOrgRequest => 'Poproś o dołączenie';

  @override
  String get gsOrgCreateTitle => 'Utwórz nową organizację';

  @override
  String get gsOrgCreateSub =>
      'Zostaniesz administratorem organizacji. Następnie wpiszesz dane firmy.';

  @override
  String get gsOrgCreateButton => 'Utwórz organizację';

  @override
  String gsJoinedPending(String name) {
    return 'Twoja prośba o dołączenie do $name została wysłana. Dostęp otworzy się, gdy administrator ją zatwierdzi.';
  }

  @override
  String get gsCompanyJoinedNote =>
      'Tylko administrator Twojej organizacji może edytować jej dane firmy.';

  @override
  String get gsCompanyEditSub =>
      'Zaktualizuj swoje dane prawne. Zmiany są sprawdzane zgodnie z zasadami platformy.';

  @override
  String get gsSaveChanges => 'Zapisz zmiany';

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
