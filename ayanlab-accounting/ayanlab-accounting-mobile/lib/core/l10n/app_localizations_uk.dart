// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appName => 'Бухгалтерія Ayanlab';

  @override
  String get appTagline => 'Податок з продажу для малого бізнесу США';

  @override
  String get commonLanguage => 'Мова';

  @override
  String get commonUnexpectedError => 'Щось пішло не так. Спробуйте ще раз.';

  @override
  String get commonSave => 'зберегти';

  @override
  String get commonCancel => 'Скасувати';

  @override
  String get commonRemove => 'Видалити';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonSelect => 'Виберіть';

  @override
  String get commonYes => 'Так';

  @override
  String get commonNo => 'Ні';

  @override
  String get commonNone => '—';

  @override
  String get commonOnFile => 'У файлі';

  @override
  String get navDashboard => 'Приладова панель';

  @override
  String get navInvoices => 'Рахунки-фактури';

  @override
  String get navCustomers => 'Клієнти';

  @override
  String get navProducts => 'Продукти';

  @override
  String get navReports => 'Податок з продажу';

  @override
  String get navSettings => 'Налаштування';

  @override
  String get dashboardTitle => 'Приладова панель';

  @override
  String get dashboardOpenReceivable => 'Відкрита дебіторська заборгованість';

  @override
  String get dashboardOpenInvoices => 'Неоплачені рахунки';

  @override
  String get dashboardTaxCollected => 'Податок зібрано (усі рахунки-фактури)';

  @override
  String get statusDraft => 'Чернетка';

  @override
  String get statusSent => 'Надіслано';

  @override
  String get statusPartiallyPaid => 'Частково оплачено';

  @override
  String get statusPaid => 'Оплачено';

  @override
  String get statusVoid => 'Пустота';

  @override
  String get invoicesTitle => 'Рахунки-фактури';

  @override
  String get invoicesNew => 'Новий рахунок';

  @override
  String get invoicesColNumber => 'Ні.';

  @override
  String get invoicesColDate => 'Date';

  @override
  String get invoicesColState => 'Держава';

  @override
  String get invoicesColStatus => 'Статус';

  @override
  String get invoicesColTax => 'Податок';

  @override
  String get invoicesColTotal => 'Усього';

  @override
  String get invoicesColBalance => 'Баланс';

  @override
  String get invoicesEmpty => 'Рахунки-фактури ще відсутні.';

  @override
  String get invoicesSend => 'Надіслати';

  @override
  String get invoicesRecordPayment => 'Рекордна оплата';

  @override
  String get invoicesPaymentAmountPrompt => 'Сума платежу';

  @override
  String get invoiceFormTitle => 'Новий рахунок';

  @override
  String get invoiceFormCustomer => 'Клієнт';

  @override
  String get invoiceFormIssueDate => 'Дата рахунку';

  @override
  String get invoiceFormColProduct => 'Продукт';

  @override
  String get invoiceFormColDescription => 'опис';

  @override
  String get invoiceFormColQty => 'шт';

  @override
  String get invoiceFormColUnitPrice => 'Ціна за одиницю';

  @override
  String get invoiceFormColTaxable => 'Підлягає оподаткуванню';

  @override
  String get invoiceFormAddLine => 'Додати рядок';

  @override
  String get invoiceFormRemoveLine => 'Видалити';

  @override
  String get invoiceFormSubtotal => 'Проміжний підсумок';

  @override
  String get invoiceFormStateTax => 'Державне мито';

  @override
  String get invoiceFormLocalTax => 'Місцевий податок';

  @override
  String get invoiceFormTotal => 'Усього';

  @override
  String get invoiceFormTaxHint => 'Виберіть клієнта для розрахунку податку.';

  @override
  String get invoiceFormSaveDraft => 'Зберегти як чернетку';

  @override
  String get invoiceFormDiscard => 'Відкинути';

  @override
  String get customersTitle => 'Клієнти';

  @override
  String get customersAdd => 'Додати клієнта';

  @override
  String get customersFieldName => 'Ім\'\'я';

  @override
  String get customersFieldEmail => 'Електронна пошта';

  @override
  String get customersFieldShipState => 'Стан доставки';

  @override
  String get customersFieldShipCity => 'Місто доставки';

  @override
  String get customersFieldShipZip => 'Поштовий індекс';

  @override
  String get customersFieldExemption => 'Довідка про звільнення';

  @override
  String get customersColName => 'Ім\'\'я';

  @override
  String get customersColEmail => 'Електронна пошта';

  @override
  String get customersColShipState => 'Стан доставки';

  @override
  String get customersColExempt => 'Звільнено';

  @override
  String get productsTitle => 'Продукти';

  @override
  String get productsAdd => 'Додати продукт';

  @override
  String get productsFieldName => 'Ім\'\'я';

  @override
  String get productsFieldUnitPrice => 'Ціна за одиницю';

  @override
  String get productsFieldTaxable => 'Підлягає оподаткуванню';

  @override
  String get productsColName => 'Ім\'\'я';

  @override
  String get productsColUnitPrice => 'Ціна за одиницю';

  @override
  String get productsColTaxable => 'Підлягає оподаткуванню';

  @override
  String get reportsTitle => 'Звіт про податок з продажу';

  @override
  String get reportsFrom => 'Від';

  @override
  String get reportsTo => 'до';

  @override
  String get reportsRun => 'Отримати звіт';

  @override
  String get reportsColState => 'Держава';

  @override
  String get reportsColInvoices => 'Рахунки-фактури';

  @override
  String get reportsColSales => 'Продажі';

  @override
  String get reportsColStateTax => 'Державне мито';

  @override
  String get reportsColLocalTax => 'Місцевий податок';

  @override
  String get reportsColTotalTax => 'Загальний податок';

  @override
  String get reportsEmpty => 'Немає даних за цей період.';

  @override
  String get settingsTitle => 'Бізнес налаштування';

  @override
  String get settingsNote =>
      'Виберіть штати, де ви повинні стягувати податок з продажу.';

  @override
  String get settingsFieldName => 'Назва підприємства';

  @override
  String get settingsFieldState => 'Рідний штат (2 літери)';

  @override
  String get settingsFieldNexus => 'Податок із продажів (через кому)';

  @override
  String settingsSaved(String name, String nexus, String state) {
    return 'Збережено: $name · $state · податок із продажів: $nexus';
  }

  @override
  String get invoiceFormProductOptional => 'Продукт (необов\'\'язково)';

  @override
  String get invoiceFormSaving => 'Збереження…';

  @override
  String mobilePaymentRecorded(String amount, String number) {
    return '$number: $amount зібрано';
  }

  @override
  String mobileLoadFailed(String error) {
    return 'Не вдалося завантажити: $error';
  }

  @override
  String mobileInvoiceSubtitle(String date, String state, String tax) {
    return '$date · $state · податок $tax';
  }

  @override
  String get dashboardPanelReceivables => 'Дебіторська заборгованість';

  @override
  String get dashboardPanelTax => 'Податок з продажу';

  @override
  String get dashboardGaugeCollected => 'Зібрано';

  @override
  String get dashboardGaugeOverdue => 'Overdue';

  @override
  String get dashboardStatUnpaid => 'Невиплачений залишок';

  @override
  String get dashboardStatOverdue => 'Прострочена заборгованість';

  @override
  String get dashboardStatInvoices => 'Виставлені рахунки';

  @override
  String get dashboardStatTax => 'Податок на виставлені рахунки';

  @override
  String get dashboardPanelCollections => 'Очікувані колекції';

  @override
  String get dashboardPanelMonthly => 'Виставлено чи отримано';

  @override
  String get dashboardPanelTaxStates => 'Податок з продажів штату';

  @override
  String get dashboardKpiOverdue => 'Overdue';

  @override
  String get dashboardKpiCollected => 'Зібрано';

  @override
  String get dashboardKpiUnpaid => 'Не оплачується';

  @override
  String get dashboardChartWeekTitle => 'Наступні 12 тижнів, до дати пологів';

  @override
  String get dashboardChartOverdueBucket => 'Overdue';

  @override
  String get dashboardLegendInvoiced => 'Виставлено рахунок';

  @override
  String get dashboardLegendCollected => 'Зібрано';

  @override
  String get dashboardLegendExpected => 'Очікується';

  @override
  String get dashboardNoData => 'Поки немає даних.';

  @override
  String get dashboardStateUnknown => 'Немає стану';

  @override
  String get settingsAccountTitle => 'Обліковий запис';

  @override
  String get settingsAccountNote =>
      'Профіль робочої області для цього облікового запису. Вхід ще не підключено.';

  @override
  String get settingsBusinessTitle => 'Деталі компанії';

  @override
  String get notificationsTitle => 'Сповіщення';

  @override
  String get notificationsOpen => 'Відкрити сповіщення';

  @override
  String get notificationsEmpty => 'Без прострочених рахунків.';

  @override
  String notificationsOverdue(String amount, String number) {
    return '$number прострочено: $amount термін';
  }

  @override
  String get navStockGroup => 'Запас';

  @override
  String get navWarehouses => 'Склади';

  @override
  String get navTransfers => 'Трансфери';

  @override
  String get navDeliveriesOut => 'Вихідні поставки';

  @override
  String get navDeliveriesIn => 'Вхідні доставки';

  @override
  String get navPriceLists => 'Прайс-листи';

  @override
  String get navMovements => 'Історія акцій';

  @override
  String get navStockReport => 'Звіт про запаси';

  @override
  String get stockProductsTitle => 'Продукція та послуги';

  @override
  String get stockWarehousesTitle => 'Склади';

  @override
  String get stockTransfersTitle => 'Складські переміщення';

  @override
  String get stockDeliveriesOutTitle => 'Вихідні накладні';

  @override
  String get stockDeliveriesInTitle => 'Вхідні накладні';

  @override
  String get stockPriceListsTitle => 'Прайс-листи';

  @override
  String get stockHistoryTitle => 'Історія акцій';

  @override
  String get stockReportTitle => 'Наявність';

  @override
  String get stockHistoryEmpty => 'Біркові зміни ще відсутні.';

  @override
  String get stockFieldSku => 'SKU';

  @override
  String get stockFieldBarcode => 'Штрих-код';

  @override
  String get stockFieldCategory => 'Категорія';

  @override
  String get stockFieldUnit => 'Одиниця вимірювання';

  @override
  String get stockFieldPurchasePrice => 'Ціна покупки';

  @override
  String get stockFieldTrack => 'Трековий запас';

  @override
  String get stockFieldOpeningStock => 'Початковий запас';

  @override
  String get stockFieldOpeningWarehouse => 'Відкритий склад';

  @override
  String get stockFieldCritical => 'Критичний рівень запасів';

  @override
  String get stockFieldCriticalAlert => 'Повідомлення, коли запасів мало';

  @override
  String get stockChooseWarehouse => 'Оберіть склад';

  @override
  String get stockChooseCustomer => 'Виберіть клієнта';

  @override
  String get stockChooseProduct => 'Виберіть продукт';

  @override
  String get stockAddWarehouse => 'Додати склад';

  @override
  String get stockFieldWarehouseName => 'Назва складу';

  @override
  String get stockFieldAddress => 'Address';

  @override
  String get stockFieldState => 'Держава';

  @override
  String get stockFieldFromWarehouse => 'Зі складу';

  @override
  String get stockFieldToWarehouse => 'На склад';

  @override
  String get stockFieldDeliveredBy => 'Доставлено';

  @override
  String get stockFieldReceivedBy => 'Отримано';

  @override
  String get stockFieldIssueDate => 'Date';

  @override
  String get stockCreateTransfer => 'Створити передачу';

  @override
  String get stockFieldShipFrom => 'Відправити зі складу';

  @override
  String get stockFieldReceiveInto => 'Прийняти на склад';

  @override
  String get stockFieldCustomer => 'Клієнт';

  @override
  String get stockFieldCounterpartyOut => 'Ім\'\'я клієнта';

  @override
  String get stockFieldCounterpartyIn => 'Назва постачальника';

  @override
  String get stockFieldTitle => 'Назва';

  @override
  String get stockFieldShipAddress => 'Адреса доставки';

  @override
  String get stockFieldCity => 'City';

  @override
  String get stockFieldZip => 'Поштовий індекс';

  @override
  String get stockFieldDeliveryMethod => 'Спосіб доставки';

  @override
  String get stockMethodCarrier => 'Перевізник';

  @override
  String get stockMethodCourier => 'Кур\'\'єр';

  @override
  String get stockFieldDriver => 'Ім\'\'я драйвера';

  @override
  String get stockFieldVehiclePlate => 'Номери автомобіля';

  @override
  String get stockCreateDeliveryOut => 'Створити вихідну накладну';

  @override
  String get stockCreateDeliveryIn => 'Створити вхідну накладну';

  @override
  String get stockFieldListName => 'Назва прайс-листа';

  @override
  String get stockFieldScope => 'Знижка поширюється на';

  @override
  String get stockScopeAll => 'Всі продукти';

  @override
  String get stockScopeCategory => 'А категорія';

  @override
  String get stockScopeSelected => 'Вибрані продукти';

  @override
  String get stockFieldBulkDiscount => 'Знижка %';

  @override
  String get stockColSelect => 'Виберіть';

  @override
  String get stockColDiscount => 'Знижка %';

  @override
  String get stockColNewPrice => 'Нова ціна';

  @override
  String get stockCreatePriceList => 'Створення прайс-листа';

  @override
  String get stockColProduct => 'Продукт';

  @override
  String get stockColQuantity => 'Кількість';

  @override
  String get stockAddLine => 'Додати рядок';

  @override
  String get stockColNumber => 'Число';

  @override
  String get stockColDate => 'Date';

  @override
  String get stockColFrom => 'Від';

  @override
  String get stockColTo => 'до';

  @override
  String get stockColMovement => 'Рух';

  @override
  String get stockColWarehouse => 'Склад';

  @override
  String get stockColCounterparty => 'Клієнт / постачальник';

  @override
  String get stockColSku => 'SKU';

  @override
  String get stockColProductCode => 'Продукт';

  @override
  String get stockColOnHand => 'Під рукою';

  @override
  String get stockColCostValue => 'Собівартість';

  @override
  String get stockColSaleValue => 'Вартість продажу';

  @override
  String get stockColProfit => 'Потенційний прибуток';

  @override
  String get stockTotalSaleValue => 'Оціночна вартість продажу';

  @override
  String get stockTotalCostValue => 'Орієнтовна вартість';

  @override
  String get stockTotalProfit => 'Потенційний прибуток';

  @override
  String get stockUnitEach => 'Кожен';

  @override
  String get stockUnitBox => 'Коробка';

  @override
  String get stockUnitPair => 'Пара';

  @override
  String get stockUnitPound => 'Фунт';

  @override
  String get stockUnitKilogram => 'Кілограм';

  @override
  String get stockUnitLiter => 'Літр';

  @override
  String get stockUnitHour => 'година';

  @override
  String get stockTypeOpening => 'Початковий запас';

  @override
  String get stockTypeDeliveryOut => 'Вихідна доставка';

  @override
  String get stockTypeDeliveryIn => 'Вхідна доставка';

  @override
  String get stockTypeTransferOut => 'Трансфер';

  @override
  String get stockTypeTransferIn => 'Трансфер';

  @override
  String get navCash => 'Готівка та банки';

  @override
  String get navTemplates => 'Шаблони';

  @override
  String get cashTitle => 'Готівка та банки';

  @override
  String get cashReportTitle => 'Грошовий / банківський звіт';

  @override
  String get cashAccountsTitle => 'Облікові записи';

  @override
  String get cashPeriodDay => 'День';

  @override
  String get cashPeriodWeek => 'Тиждень';

  @override
  String get cashPeriodMonth => 'Місяць';

  @override
  String get cashPeriodYear => 'Рік';

  @override
  String get cashTotalInflow => 'Загальна готівка';

  @override
  String get cashTotalBalance => 'Загальний баланс';

  @override
  String get cashColName => 'Обліковий запис';

  @override
  String get cashColType => 'Тип';

  @override
  String get cashColInflow => 'Готівка';

  @override
  String get cashColBalance => 'Баланс';

  @override
  String get cashReportEmpty => 'Ще немає облікових записів.';

  @override
  String get cashTypeCash => 'Готівка';

  @override
  String get cashTypeBank => 'Банк';

  @override
  String get cashFieldName => 'Назва облікового запису';

  @override
  String get cashFieldType => 'Тип';

  @override
  String get cashFieldCurrency => 'Валюта';

  @override
  String get cashFieldOpeningBalance => 'Початковий баланс';

  @override
  String get cashFieldOpeningDate => 'Дата відкриття';

  @override
  String get cashAdd => 'Зберегти обліковий запис';

  @override
  String get cashColCurrency => 'Валюта';

  @override
  String get cashColOpening => 'Початковий баланс';

  @override
  String get cashColOpeningDate => 'Дата відкриття';

  @override
  String get cashColActive => 'Активний';

  @override
  String get cashDeactivate => 'Дезактивувати';

  @override
  String get cashActivate => 'Активувати';

  @override
  String get cashEmpty => 'Ще немає облікових записів.';

  @override
  String get templatesTitle => 'Шаблони документів';

  @override
  String get templatesTypeInvoice => 'Шаблони рахунків-фактур';

  @override
  String get templatesTypeQuote => 'Шаблони пропозицій';

  @override
  String get templatesFieldName => 'Назва шаблону';

  @override
  String get templatesFieldTitle => 'Назва документа';

  @override
  String get templatesFieldHeader => 'Заголовок';

  @override
  String get templatesFieldFooter => 'Нижній колонтитул';

  @override
  String get templatesFieldTaxBreakdown => 'Показати розбивку податків';

  @override
  String get templatesFieldDefault => 'Установити за умовчанням';

  @override
  String get templatesAdd => 'Зберегти шаблон';

  @override
  String get templatesColName => 'Шаблон';

  @override
  String get templatesColTitle => 'Назва';

  @override
  String get templatesColFooter => 'Нижній колонтитул';

  @override
  String get templatesColTaxBreakdown => 'Податковий розподіл';

  @override
  String get templatesColDefault => 'За замовчуванням';

  @override
  String get templatesDefaultBadge => 'За замовчуванням';

  @override
  String get templatesMakeDefault => 'Зробити за умовчанням';

  @override
  String get templatesEmpty => 'Ще немає шаблонів.';

  @override
  String get navQuotes => 'Цитати';

  @override
  String get quotesTitle => 'Цитати';

  @override
  String get quotesNew => 'Нова цитата';

  @override
  String get quotesFormTitle => 'Нова цитата';

  @override
  String get quotesEmpty => 'Поки немає лапок.';

  @override
  String get quotesColNumber => 'Цитата';

  @override
  String get quotesColCustomer => 'Клієнт';

  @override
  String get quotesColDate => 'Date';

  @override
  String get quotesColStatus => 'Статус';

  @override
  String get quotesColTotal => 'Усього';

  @override
  String get quotesColProduct => 'Продукт';

  @override
  String get quotesColDescription => 'опис';

  @override
  String get quotesColQty => 'шт';

  @override
  String get quotesColUnitPrice => 'Ціна за одиницю';

  @override
  String get quotesColTaxable => 'Підлягає оподаткуванню';

  @override
  String get quotesStatusDraft => 'Чернетка';

  @override
  String get quotesStatusSent => 'Надіслано';

  @override
  String get quotesStatusAccepted => 'Прийнято';

  @override
  String get quotesStatusRejected => 'Відхилено';

  @override
  String get quotesStatusConverted => 'Перетворено на рахунок-фактуру';

  @override
  String get quotesSend => 'Надіслати';

  @override
  String get quotesAccept => 'Прийняти';

  @override
  String get quotesReject => 'Відхилити';

  @override
  String get quotesConvert => 'Перетворити на рахунок-фактуру';

  @override
  String get quotesConvertedNote => 'Виставлено рахунок';

  @override
  String get quotesFieldCustomer => 'Клієнт';

  @override
  String get quotesFieldTitle => 'Заголовок цитати';

  @override
  String get quotesFieldIssueDate => 'Дата випуску';

  @override
  String get quotesFieldValidUntil => 'Дійсно до';

  @override
  String get quotesFieldConditions => 'Умови';

  @override
  String get quotesAddLine => 'Додати рядок';

  @override
  String get quotesTotalEstimate => 'Очікувана сума';

  @override
  String get quotesSave => 'Зберегти цитату';

  @override
  String get quotesConvertedMsg => 'Перетворено на рахунок-фактуру';

  @override
  String get navSalesReport => 'Звіт про продажі';

  @override
  String get navCollectionsReport => 'Звіт про колекції';

  @override
  String get navIncomeReport => 'Доходи та витрати';

  @override
  String get salesReportTitle => 'Звіт про продажі';

  @override
  String get salesReportWithTax => 'Включено податки';

  @override
  String get salesReportWithoutTax => 'Без податків';

  @override
  String get salesReportColAmount => 'Сума';

  @override
  String get salesReportEmpty => 'Жодних рахунків у цей період.';

  @override
  String get salesReportTotal => 'Усього';

  @override
  String get collectionsTitle => 'Звіт про колекції';

  @override
  String get collectionsUnplanned => 'Незаплановано';

  @override
  String get collectionsOverdue => 'Overdue';

  @override
  String get collectionsCollected => 'Зібрані в період';

  @override
  String get collectionsAvgOverdue => 'Сер. прострочений';

  @override
  String get collectionsDays => 'днів';

  @override
  String get collectionsColBucket => 'Відро';

  @override
  String get collectionsColCount => 'Рахунки-фактури';

  @override
  String get collectionsColAmount => 'Відкритий баланс';

  @override
  String get collectionsBucketUnplanned => 'Незаплановано (без дати виконання)';

  @override
  String get collectionsBucketCurrent => 'Поточний';

  @override
  String get collectionsBucketDays130 => 'Прострочення на 1–30 днів';

  @override
  String get collectionsBucketDays3160 => '31–60 днів прострочення';

  @override
  String get collectionsBucketDays6190 => '61–90 днів прострочення';

  @override
  String get collectionsBucketDays91120 => '91–120 днів прострочення';

  @override
  String get collectionsBucketDays120Plus => '120+ днів прострочення';

  @override
  String get incomeReportTitle => 'Звіт про доходи та витрати';

  @override
  String get incomeReportIncome => 'Дохід (виставлений рахунок)';

  @override
  String get incomeReportCollected => 'Зібрано';

  @override
  String get incomeReportExpenses => 'Витрати';

  @override
  String get incomeReportNoExpenseModule =>
      'Відстеження витрат ще не доступне, тому витрати не включені.';

  @override
  String get navReportsHub => 'Звіти';

  @override
  String get navGroupSales => 'Продажі';

  @override
  String get navGroupFinance => 'Фінанси';

  @override
  String get navGroupStock => 'Запас';

  @override
  String get loginTitle => 'Увійдіть';

  @override
  String get loginSubtitle =>
      'Використовуйте свій обліковий запис на платформі Ayanlab.';

  @override
  String get loginEmail => 'Електронна пошта';

  @override
  String get loginPassword => 'Пароль';

  @override
  String get loginSubmit => 'Увійдіть';

  @override
  String get loginSigningIn => 'Вхід…';

  @override
  String get loginFailed => 'Недійсна адреса електронної пошти або пароль.';

  @override
  String get loginLoadingPermissions => 'Завантаження доступу…';

  @override
  String get navLogout => 'Вийти';

  @override
  String get authCreateAccount => 'Створити акаунт';

  @override
  String get authHaveAccount => 'Уже є акаунт? Увійдіть';

  @override
  String get authForgotPassword => 'Забули пароль?';

  @override
  String get authForgotUsername => 'Забули ім\'\'я користувача?';

  @override
  String get authSignupTitle => 'Створіть свій обліковий запис';

  @override
  String get authSignupSub =>
      'Ваш адміністратор надає вам доступ після того, як ви приєднаєтесь.';

  @override
  String get authFirstName => 'ім\'\'я';

  @override
  String get authLastName => 'Прізвище';

  @override
  String get authPhone => 'Мобільний телефон (США)';

  @override
  String get authConfirmPassword => 'Підтвердьте пароль';

  @override
  String get authPasswordShort => 'Використовуйте щонайменше 8 символів.';

  @override
  String get authPasswordMismatch => 'Паролі не збігаються.';

  @override
  String get authSignupDone =>
      'Акаунт створено. Перевірте свою електронну пошту, щоб підтвердити це, а потім увійдіть.';

  @override
  String get authForgotTitle => 'Скинути свій пароль';

  @override
  String get authForgotSub =>
      'Введіть свою електронну адресу або мобільний телефон. Якщо обліковий запис існує, ми надсилаємо посилання для скидання.';

  @override
  String get authSendLink => 'Надіслати посилання для скидання';

  @override
  String get authSentGeneric =>
      'Якщо обліковий запис існує, ми надсилаємо йому інструкції. Відкрийте посилання у своєму електронному листі або вставте код нижче.';

  @override
  String get authEmailOrPhone => 'Електронна пошта або мобільний';

  @override
  String get authBackToLogin => 'Повернутися до входу';

  @override
  String get authResetTitle => 'Виберіть новий пароль';

  @override
  String get authResetSub =>
      'Вставте код зі своєї електронної пошти та виберіть новий пароль.';

  @override
  String get authResetToken => 'Скинути код';

  @override
  String get authNewPassword => 'Новий пароль';

  @override
  String get authResetSubmit => 'Установіть новий пароль';

  @override
  String get authResetDone =>
      'Пароль оновлено. Увійдіть за допомогою нового пароля.';

  @override
  String get authUsernameTitle => 'Забули своє ім\'\'я користувача?';

  @override
  String get authUsernameSub =>
      'Введіть свою електронну адресу або мобільний телефон. Ми надсилаємо вашу електронну адресу для входу на зареєстровану адресу.';

  @override
  String get authUsernameSubmit => 'Надіслати ім\'\'я користувача';

  @override
  String get authUsernameSent =>
      'Якщо обліковий запис існує, ми надсилаємо йому ім’я користувача.';

  @override
  String get authPendingAccess =>
      'До вашого облікового запису ще немає доступу. Попросіть адміністратора організації призначити роль.';
}
