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

  @override
  String get customersColCompany => 'Компанія';

  @override
  String get customersColTaxId => 'EIN / SSN';

  @override
  String get customersColCurrency => 'Валюта';

  @override
  String get quotesConvertUsdOnly =>
      'Наразі можна конвертувати лише котирування доларів США';

  @override
  String get quoteFormNamePlaceholder => 'напр. Ціна річної ліцензії';

  @override
  String get quoteFormCustomer => 'Клієнт';

  @override
  String get quoteFormCustomerPlaceholder =>
      'Введіть принаймні 3 літери для пошуку клієнтів';

  @override
  String get quoteFormCustomerHint =>
      'Шукайте за назвою, компанією, електронною поштою чи податковим номером.';

  @override
  String get quoteFormTypeMore => 'Введіть принаймні 3 літери для пошуку.';

  @override
  String get quoteFormNoMatch =>
      'Відповідного клієнта не знайдено. Додати нове з панелі.';

  @override
  String get quoteFormAddNewCustomer => 'Додати нового клієнта';

  @override
  String get quoteFormChangeCustomer => 'Змінити';

  @override
  String get quoteFormTerms => 'Умови';

  @override
  String get quoteFormTermSameDay => 'Того ж дня';

  @override
  String quoteFormTermDays(String days) {
    return 'Net $days';
  }

  @override
  String get quoteFormCurrency => 'Валюта';

  @override
  String get quoteFormChangeCurrency => 'Змінити валюту';

  @override
  String quoteFormExchangeRate(String code) {
    return 'Курс обміну (USD за 1 $code)';
  }

  @override
  String get quoteFormNeedRate => 'Введіть курс обміну для цієї валюти.';

  @override
  String get quoteFormConditionsPlaceholder =>
      'Термін дії, умови оплати та інші примітки для клієнта.';

  @override
  String get quoteFormColAmount => 'Сума';

  @override
  String get quoteFormSubtotal => 'Проміжний підсумок';

  @override
  String get quoteFormTaxNote =>
      'Податок з продажів (розраховується за збереженням)\nЕквівалент ⟦17⟧USD';

  @override
  String get quoteFormUsdEquivalent => 'еквівалент у доларах США';

  @override
  String get customerDrawerTitle => 'Додайте інформацію про клієнта';

  @override
  String get customerDrawerType => 'Тип';

  @override
  String get customerDrawerTypeBusiness => 'Business';

  @override
  String get customerDrawerTypeIndividual => 'Індивідуальний';

  @override
  String get customerDrawerTypeBusinessNote =>
      'Включає ТОВ, корпорації, товариства та всі інші компанії.';

  @override
  String get customerDrawerTypeIndividualNote =>
      'Особа, яка діє від свого імені.';

  @override
  String get customerDrawerTaxIdEin => 'EIN';

  @override
  String get customerDrawerTaxIdSsn => 'SSN';

  @override
  String get customerDrawerTaxIdInvalid => 'Введіть 9 цифр.';

  @override
  String get customerDrawerCompanyName => 'Назва компанії';

  @override
  String get customerDrawerShortName => 'Відображуване ім\'\'я';

  @override
  String get customerDrawerFullName => 'ПІБ';

  @override
  String get customerDrawerPhone => 'Телефон';

  @override
  String get customerDrawerEmail => 'Електронна пошта';

  @override
  String get customerDrawerAddress => 'Address';

  @override
  String get customerDrawerForeignAddress => 'Адреса знаходиться за межами США';

  @override
  String get customerDrawerZip => 'Поштовий індекс';

  @override
  String get customerDrawerCity => 'City';

  @override
  String get customerDrawerStateCounty => 'Штат, округ';

  @override
  String get customerDrawerState => 'Держава';

  @override
  String get customerDrawerCounty => 'Повіт';

  @override
  String get customerDrawerExemption =>
      'Свідоцтво про звільнення від сплати податку з продажу';

  @override
  String get customerDrawerCurrency => 'Валюта';

  @override
  String get customerDrawerRateType => 'Курс обміну';

  @override
  String get customerDrawerRateBuy => 'Купити';

  @override
  String get customerDrawerRateSell => 'Продати';

  @override
  String get customerDrawerOk => 'ОК';

  @override
  String get commonLoading => 'Завантаження…';

  @override
  String get navTransferApprovals => 'Схвалення передачі';

  @override
  String get whTitle => 'Склади';

  @override
  String get whAdd => 'Додати склад';

  @override
  String get whSearch => 'Пошук за назвою або адресою';

  @override
  String get whColName => 'Склад';

  @override
  String get whColAddress => 'Address';

  @override
  String get whColProducts => 'Продукти';

  @override
  String get whColUnits => 'шт. в наявності';

  @override
  String get whColValue => 'Вартість продажу (без податку)';

  @override
  String get whEmpty => 'Складів ще немає.';

  @override
  String get whNoMatch => 'Немає складів, що відповідають вашому запиту.';

  @override
  String get whDefaultBadge => 'За замовчуванням';

  @override
  String get whInactiveBadge => 'Неактивний';

  @override
  String get whNewTitle => 'Новий склад';

  @override
  String get whEditTitle => 'Редагувати склад';

  @override
  String get whEdit => 'Редагувати';

  @override
  String get whBack => 'Back';

  @override
  String get whCancel => 'Скасувати';

  @override
  String get whSave => 'зберегти';

  @override
  String get whSectionInfo => 'Склад';

  @override
  String get whFieldName => 'Офіційна назва';

  @override
  String get whFieldDisplayName => 'Відображуване ім\'\'я';

  @override
  String get whFieldDisplayHint =>
      'Відображається в списках. Залиште пустим, щоб використовувати офіційну назву.';

  @override
  String get whSectionAddress => 'Address';

  @override
  String get whSearchLabel => 'Пошук адреси (Google)';

  @override
  String get whSearchPlaceholder => 'Почніть вводити адресу…';

  @override
  String get whSearchHint =>
      'Введіть щонайменше 3 символи. Виберіть результат для заповнення адресних полів.';

  @override
  String get whFieldAddress1 => 'Адреса, рядок 1';

  @override
  String get whFieldAddress2 => 'Адреса, рядок 2';

  @override
  String get whFieldAddress2Hint => 'Кімната, поверх, люкс тощо.';

  @override
  String get whFieldCity => 'City';

  @override
  String get whFieldState => 'Держава';

  @override
  String get whFieldZip => 'Поштовий індекс';

  @override
  String get whSectionMore => 'Реквізити складу';

  @override
  String get whFieldDescription => 'опис';

  @override
  String get whFieldDefault =>
      'Склад за замовчуванням (використовується, коли транзакція не має складу)';

  @override
  String get whFieldActive => 'Активний';

  @override
  String get whAddressHeading => 'Address';

  @override
  String get whNoAddress => 'Немає адреси у файлі.';

  @override
  String get whTabProducts => 'Продукти';

  @override
  String get whTabHistory => 'Історія акцій';

  @override
  String get whColProduct => 'Назва продукту';

  @override
  String get whColOnHand => 'Кількість на складі';

  @override
  String get whColCost => 'Купівля (без податку)';

  @override
  String get whColSale => 'Продаж (без податку)';

  @override
  String get whProductsEmpty => 'На цьому складі немає товарів.';

  @override
  String get whColDate => 'Date';

  @override
  String get whColMovement => 'Рух';

  @override
  String get whColQuantity => 'Кількість';

  @override
  String get whColReference => 'довідка';

  @override
  String get whHistoryEmpty => 'Біркові зміни ще відсутні.';

  @override
  String get trNew => 'Нова передача';

  @override
  String get trNewTitle => 'Перенесення нового складу';

  @override
  String get trEditTitle => 'Редагувати перенесення складу';

  @override
  String get trBack => 'Back';

  @override
  String get trEdit => 'Редагувати';

  @override
  String get trPrint => 'Друк';

  @override
  String get trSaveNew => 'Зберегти передачу';

  @override
  String get trSaveEdit => 'Зберегти зміни';

  @override
  String get trApprovalsTitle => 'Схвалення передачі';

  @override
  String get trFilterLabel => 'Фільтрувати перекази за статусом';

  @override
  String get trFilterAll => 'Все';

  @override
  String get trEmpty => 'Немає переказів, що відповідають цьому фільтру.';

  @override
  String get trColTitle => 'Назва';

  @override
  String get trColStatus => 'Статус';

  @override
  String get trFieldTitle => 'Перенести назву';

  @override
  String get trFieldIssueDate => 'Створено';

  @override
  String get trFieldShipAt => 'Відправлено о';

  @override
  String get trStatusInProgress => 'В процесі';

  @override
  String get trStatusChangesRequested => 'Потрібно внести зміни';

  @override
  String get trStatusApproved => 'Затверджено';

  @override
  String get trStatusCompleted => 'Виконано';

  @override
  String get trStatusRejected => 'Відхилено';

  @override
  String get trApprove => 'Схвалити';

  @override
  String get trRequestChanges => 'Подати запит на зміни';

  @override
  String get trReject => 'Відхилити';

  @override
  String get trComplete => 'Позначити як відправлене (виконано)';

  @override
  String get trCompleteHint =>
      'Затверджено. Коли товари покинуть вихідний склад, позначте передачу як завершену, щоб оновити запас.';

  @override
  String get trNoteLabel => 'Примітка (потрібна для змін або відхилення)';

  @override
  String get trNoteRequiredChanges => 'Опишіть, що потрібно виправити.';

  @override
  String get trNoteRequiredReject => 'Вкажіть причину відмови у передачі.';

  @override
  String get trLastNote => 'Остання нота';

  @override
  String get trResubmitHint =>
      'Відредагуйте та збережіть переказ, щоб надіслати його на затвердження.';

  @override
  String get trEventsHeading => 'Історія';

  @override
  String get trEventCreated => 'Створено';

  @override
  String get trEventUpdated => 'Відредаговано';

  @override
  String get trEventResubmitted => 'Повторно подано на затвердження';

  @override
  String get trEventApproved => 'Затверджено';

  @override
  String get trEventChangesRequested => 'Потрібно внести зміни';

  @override
  String get trEventRejected => 'Відхилено';

  @override
  String get trEventCompleted => 'Завершено (акції переміщено)';

  @override
  String get trSlipTitle => 'Напис про передачу складу';

  @override
  String get trApprovedBy => 'Затверджено';

  @override
  String get navDeliveryApprovals => 'Схвалення доставки';

  @override
  String get whFieldCode => 'Код складу';

  @override
  String get whFieldCodeHint =>
      'Короткий унікальний код, наприклад WH-001. Залиште пустим, щоб створити його.';

  @override
  String get whFieldType => 'Тип складу';

  @override
  String get whFieldContactName => 'Контактна особа';

  @override
  String get whFieldContactPhone => 'Контактний телефон';

  @override
  String get whFieldNegative =>
      'Дозволити запаси стати негативними (доставки не блокуються)';

  @override
  String get whNegativeAllowed => 'Дозволено негативний запас';

  @override
  String get whTypeOwn => 'Власний склад';

  @override
  String get whTypeWarehouseOnly => 'Лише склад';

  @override
  String get whTypeThirdParty => 'Сторонні (3PL)';

  @override
  String get whTypeTransit => 'Транзит / консигнація';

  @override
  String get dlApprovalsTitle => 'Затвердження накладної';

  @override
  String get dlNewOut => 'Нова вихідна накладна';

  @override
  String get dlNewIn => 'Нова вхідна накладна';

  @override
  String get dlColDirection => 'Напрямок';

  @override
  String get dlDirOut => 'Вихідні';

  @override
  String get dlDirIn => 'Вхідні';

  @override
  String get dlFormOut => 'Вихідна накладна';

  @override
  String get dlFormIn => 'Вхідна накладна';

  @override
  String get dlSaveNew => 'Зберегти накладну';

  @override
  String get dlSaveEdit => 'Зберегти зміни';

  @override
  String get dlCompletedHint => 'Завершено. Рухи акцій були зафіксовані.';

  @override
  String get dlCompleteHintOut =>
      'Затверджено. Коли товар залишив склад, позначте примітку виконаною, щоб зменшити запас.';

  @override
  String get dlCompleteHintIn =>
      'Затверджено. Коли товар прибув, позначте примітку як завершену, щоб додати запас.';

  @override
  String get dlCompleteOut => 'Позначити як відправлене (виконано)';

  @override
  String get dlCompleteIn => 'Позначити як отримане (виконане)';

  @override
  String get dlSlipTitle => 'Накладна';

  @override
  String get dlSignSender => 'Надіслано';

  @override
  String get dlSignReceiver => 'Отримано';

  @override
  String get navGroupExpenses => 'Витрати';

  @override
  String get navGroupCash => 'Готівка';

  @override
  String get navStockCount => 'Облік запасів';

  @override
  String get navExpenses => 'Витрати';

  @override
  String get navSuppliers => 'Постачальники';

  @override
  String get navEmployees => 'Співробітники';

  @override
  String get navExpenseReport => 'Звіт про витрати';

  @override
  String get navPaymentReport => 'Звіт про платежі';

  @override
  String get navChecks => 'Чеки';

  @override
  String get navCashBankReport => 'Грошовий і банківський звіт';

  @override
  String get navCashFlow => 'Звіт про рух грошових коштів';

  @override
  String get commonEdit => 'Редагувати';

  @override
  String get supTitle => 'Постачальники';

  @override
  String get supSearch => 'Search name, company or EIN';

  @override
  String get supEdit => 'Редагувати постачальника';

  @override
  String get supNew => 'Новий постачальник';

  @override
  String get supName => 'Ім\'\'я';

  @override
  String get supCompanyName => 'Назва компанії';

  @override
  String get supType => 'Тип';

  @override
  String get supTypeBusiness => 'Business';

  @override
  String get supTypeIndividual => 'Індивідуальний';

  @override
  String get supEin => 'EIN';

  @override
  String get supSsn => 'SSN';

  @override
  String get supEmail => 'Електронна пошта';

  @override
  String get supPhone => 'Телефон';

  @override
  String get supFax => 'Факс';

  @override
  String get supAddress => 'Address';

  @override
  String get supCity => 'City';

  @override
  String get supState => 'Держава';

  @override
  String get supZip => 'ZIP';

  @override
  String get supRouting => 'Номер маршруту';

  @override
  String get supAccount => 'Номер рахунку';

  @override
  String get supCurrency => 'Валюта';

  @override
  String get supPriceList => 'Прайс лист';

  @override
  String get supPriceListBuy => 'Купити (КУПИТИ)';

  @override
  String get supPriceListSell => 'Розпродаж (ПРОДАЄТЬСЯ)';

  @override
  String get supOpeningBalance => 'Початковий баланс';

  @override
  String get supContacts => 'Контакти';

  @override
  String get supContactName => 'Ім\'\'я контактної особи';

  @override
  String get supAddContact => 'Додати контакт';

  @override
  String get supEmpty => 'No suppliers yet.';

  @override
  String get empTitle => 'Співробітники';

  @override
  String get empEdit => 'Редагувати співробітника';

  @override
  String get empNew => 'Новий співробітник';

  @override
  String get empFullName => 'ПІБ';

  @override
  String get empEmail => 'Електронна пошта';

  @override
  String get empSsn => 'SSN';

  @override
  String get empSsnHint => 'Only the last 4 digits are stored.';

  @override
  String get empRouting => 'Номер маршруту';

  @override
  String get empAccount => 'Номер рахунку';

  @override
  String get empCategory => 'Категорія';

  @override
  String get empActive => 'Активний';

  @override
  String get empInactive => 'неактивний';

  @override
  String get empEmpty => 'No employees yet.';

  @override
  String get expTitle => 'Витрати';

  @override
  String get expNew => 'Нові витрати';

  @override
  String get expEdit => 'Редагувати витрати';

  @override
  String get expFilter => 'Фільтрувати за статусом платежу';

  @override
  String get expFilterAll => 'Все';

  @override
  String get expTitleField => 'Назва';

  @override
  String get expSupplier => 'Постачальник';

  @override
  String get expEmployee => 'Співробітник (оплата з кишені)';

  @override
  String get expCategory => 'Категорія';

  @override
  String get expTags => 'Теги';

  @override
  String get expDate => 'Дата витрат';

  @override
  String get expDueDate => 'Дата виконання';

  @override
  String get expTotalWithTax => 'Усього (включаючи податок)';

  @override
  String get expTaxRate => 'Ставка податку з продажу %';

  @override
  String expPreview(String subtotal, String tax) {
    return 'Проміжний підсумок $subtotal · Податок $tax';
  }

  @override
  String get expPaymentStatus => 'Статус платежу';

  @override
  String get expPayAccount => 'Оплачено з рахунку';

  @override
  String get expPayMethod => 'Спосіб';

  @override
  String get expPayDate => 'Дата платежу';

  @override
  String get expPayAmount => 'Сума';

  @override
  String get expRecordPayment => 'Рекордна оплата';

  @override
  String get expNumber => 'Ні.';

  @override
  String get expPayee => 'Постачальник / співробітник';

  @override
  String get expStatus => 'Статус';

  @override
  String get expTotal => 'Усього';

  @override
  String get expOpen => 'Відкрита сума';

  @override
  String get expSubtotal => 'Проміжний підсумок';

  @override
  String get expTax => 'Податок з продажу';

  @override
  String get expPayments => 'Платежі';

  @override
  String get expNoPayments => 'Платежів ще немає.';

  @override
  String get expEmpty => 'У цьому режимі немає витрат.';

  @override
  String get expStatusUnpaid => 'Оплатити';

  @override
  String get expStatusPaid => 'Оплачено';

  @override
  String get expStatusEmployeePaid => 'Оплачується працівником';

  @override
  String get chkTitle => 'Чеки';

  @override
  String get chkDirection => 'Напрямок';

  @override
  String get chkDirReceived => 'Отримано';

  @override
  String get chkDirIssued => 'Випущено';

  @override
  String get chkNumber => 'Перевірте номер.';

  @override
  String get chkBank => 'Банк';

  @override
  String get chkFrom => 'Отримано від';

  @override
  String get chkTo => 'Видано';

  @override
  String get chkAmount => 'Сума';

  @override
  String get chkDueDate => 'Дата виконання';

  @override
  String get chkAccount => 'Обліковий запис';

  @override
  String get chkAdd => 'Додати чек';

  @override
  String get chkStatus => 'Статус';

  @override
  String get chkActions => 'Дії';

  @override
  String get chkClear => 'Очистити';

  @override
  String get chkBounce => 'Відскочив';

  @override
  String get chkChooseAccount =>
      'Виберіть грошовий рахунок, на який буде перераховано чек.';

  @override
  String get chkEmpty => 'Немає перевірок у цьому перегляді.';

  @override
  String get chkStatusPending => 'В очікуванні';

  @override
  String get chkStatusCleared => 'Очищено';

  @override
  String get chkStatusBounced => 'Відскочив';

  @override
  String get cashMovementsTitle => 'Переміщення готівки вручну';

  @override
  String get cashAccount => 'Обліковий запис';

  @override
  String get cashDirection => 'Напрямок';

  @override
  String get cashDirIn => 'дюйм';

  @override
  String get cashDirOut => 'Вийшов';

  @override
  String get cashAmount => 'Сума';

  @override
  String get cashDate => 'Date';

  @override
  String get cashDescription => 'опис';

  @override
  String get cashAddMovement => 'Додайте руху';

  @override
  String get cashNoMovements => 'Немає рухів для цього рахунку.';

  @override
  String get rptExpenseTitle => 'Звіт про витрати';

  @override
  String get rptPaymentTitle => 'Звіт про платежі';

  @override
  String get rptCashBankTitle => 'Грошовий і банківський звіт';

  @override
  String get rptCashFlowTitle => 'Прогноз грошових потоків';

  @override
  String get rptCashFlowMode => 'Період прогнозу';

  @override
  String get rptCategory => 'Категорія';

  @override
  String get rptCount => 'Порахувати';

  @override
  String get rptPaid => 'Оплачено';

  @override
  String get rptOpen => 'Open';

  @override
  String get rptTotal => 'Усього';

  @override
  String get rptTotalPaid => 'Всього сплачено';

  @override
  String get rptMethod => 'Спосіб';

  @override
  String get rptInflow => 'Приплив';

  @override
  String get rptOutflow => 'Відтік';

  @override
  String get rptNet => 'Мережа';

  @override
  String get rptEmpty => 'Немає даних за цей період.';

  @override
  String get rptTodayBalance => 'Баланс сьогодні';

  @override
  String get rptOverdueReceipts => 'Прострочені квитанції';

  @override
  String get rptOverduePayments => 'Прострочені платежі';

  @override
  String get rptTwelveWeeks => '12 тижнів';

  @override
  String get rptTwelveMonths => '12 місяців';

  @override
  String get rptPeriod => 'Крапка';

  @override
  String get rptReceipts => 'Квитанції';

  @override
  String get rptPayments => 'Платежі';

  @override
  String get rptClosing => 'Сальдо на кінець';

  @override
  String get scTitle => 'Облік запасів';

  @override
  String get scWarehouse => 'Склад';

  @override
  String get scNote => 'Записка (необов\'\'язково)';

  @override
  String get scSave => 'Зберегти кількість';

  @override
  String get scSystem => 'Кількість системи';

  @override
  String get scCounted => 'Порахована кількість';

  @override
  String get scDifference => 'Різниця';

  @override
  String get scEmpty => 'Немає відстежених продуктів.';

  @override
  String scSaved(String lines, String net) {
    return 'Кількість збережених: $lines скоригованих рядків, чиста зміна $net.';
  }

  @override
  String get pdOpen => 'Подробиці';

  @override
  String get pdTabStock => 'Історія акцій';

  @override
  String get pdTabPrices => 'Історія цін';

  @override
  String get pdTabSales => 'Продажі';

  @override
  String get pdTabPurchases => 'Покупки';

  @override
  String get pdWhen => 'Date';

  @override
  String get pdWarehouse => 'Склад';

  @override
  String get pdType => 'Тип';

  @override
  String get pdQuantity => 'Кількість';

  @override
  String get pdReference => 'довідка';

  @override
  String get pdBy => 'Автор';

  @override
  String get pdInvoice => 'Рахунок';

  @override
  String get pdUnitPrice => 'Ціна за одиницю';

  @override
  String get pdAmount => 'Сума';

  @override
  String get pdDeliveryNote => 'Накладна';

  @override
  String get pdCounterparty => 'Контрагент';

  @override
  String get pdEmpty => 'Історії ще немає.';

  @override
  String get quoteFormUsdPerUnit => 'USD за 1 одиницю';

  @override
  String get authEmailInvalid =>
      'Введіть коректну адресу е-пошти, наприклад name@example.com.';

  @override
  String get authNameShort => 'Використовуйте щонайменше 2 символи.';

  @override
  String get authPhoneInvalid =>
      'Введіть коректний 10-значний американський номер мобільного.';

  @override
  String get authPasswordRules =>
      'Пароль має містити щонайменше 8 символів, одну велику літеру, одну малу літеру та одну цифру.';

  @override
  String get authRuleLength => 'Щонайменше 8 символів';

  @override
  String get authRuleUpper => 'Одна велика літера';

  @override
  String get authRuleLower => 'Одна мала літера';

  @override
  String get authRuleDigit => 'Одна цифра';

  @override
  String get authVerifyTitle => 'Підтвердіть контактні дані';

  @override
  String get authVerifySub =>
      'Ми надішлемо 6-значний код на е-пошту та мобільний. Введіть кожен код, щоб продовжити.';

  @override
  String get authVerifyEmailLabel => 'Е-пошта';

  @override
  String get authVerifySmsLabel => 'Мобільний';

  @override
  String get authVerifySendEmail => 'Надіслати код на пошту';

  @override
  String get authVerifySendSms => 'Надіслати код SMS';

  @override
  String get authVerifyResend => 'Надіслати новий код';

  @override
  String get authVerifyCode => '6-значний код';

  @override
  String get authVerifyConfirm => 'Підтвердити';

  @override
  String get authVerifySent => 'Код надіслано. Він дійсний 10 хвилин.';

  @override
  String get authVerifyNotDelivered =>
      'Зараз не вдалося надіслати код. Спробуйте за кілька хвилин.';

  @override
  String get authVerifyWrongCode =>
      'Код неправильний або минув. Запросіть новий.';

  @override
  String get authVerifyDone => 'Підтверджено';

  @override
  String get authVerifyContinue => 'Продовжити';

  @override
  String get authVerifyNeedBoth =>
      'Підтвердіть е-пошту та мобільний, щоб продовжити.';

  @override
  String get authEmailTaken =>
      'Обліковий запис із цією поштою вже є. Увійдіть.';

  @override
  String get authMobileTaken =>
      'Обліковий запис із цим номером уже є. Увійдіть.';

  @override
  String get authCheckFailed =>
      'Зараз перевірити не вдалося. Вийдіть з поля і спробуйте знову.';

  @override
  String get authRuleMatch => 'Паролі збігаються';

  @override
  String get gsAgreeAccuracyText =>
      'Я підтверджую, що введені дані про компанію є точними і що я маю повноваження діяти від імені цієї організації.';

  @override
  String get gsAgreeCommLink => 'Згода на електронні комунікації';

  @override
  String get gsAgreeCommText =>
      'Я погоджуюся отримувати від Ayanlab е-листи, SMS і повідомлення в застосунку щодо мого облікового запису та податкових декларацій.';

  @override
  String get gsAgreeEsignLink => 'Згода на електронний підпис';

  @override
  String get gsAgreeEsignText =>
      'Я погоджуюся отримувати та підписувати документи в електронному вигляді, як описано в Згоді E-Sign.';

  @override
  String get gsAgreementsSub =>
      'Прочитайте кожен документ і позначте його, щоб продовжити. Кнопка стане активною, коли позначено всі п\'ять.';

  @override
  String get gsAgreementsTitle => 'Останній крок';

  @override
  String get gsAgreePrivacyLink => 'Повідомлення про конфіденційність';

  @override
  String get gsAgreePrivacyText =>
      'Я прочитав(ла) Повідомлення про конфіденційність і погоджуюся на обробку та передачу моїх персональних даних, як описано в ньому.';

  @override
  String get gsAgreeTermsLink => 'Умови використання';

  @override
  String get gsAgreeTermsText =>
      'Я прочитав(ла) Умови використання і приймаю їх.';

  @override
  String get gsBack => 'Назад';

  @override
  String get gsCheckApproval => 'Організацію схвалено';

  @override
  String get gsCheckCompany => 'Профіль компанії збережено';

  @override
  String get gsCheckDocuments => 'Обов\'язкові документи завантажено';

  @override
  String get gsCheckEmail => 'E-mail підтверджено';

  @override
  String get gsCheckMobile => 'Телефон підтверджено';

  @override
  String get gsCompanySub =>
      'Вкажіть юридичні дані вашого бізнесу так, як вони зазначені в документах IRS і штату.';

  @override
  String get gsCompanyTitle => 'Інформація про компанію';

  @override
  String get gsContinue => 'Продовжити';

  @override
  String get gsDocOptional => 'Необов\'язково';

  @override
  String get gsDocRequired => 'Обов\'язково';

  @override
  String get gsDocsWebOnly =>
      'Наразі документи можна завантажити лише у веб-застосунку.';

  @override
  String get gsDocumentsNeedCompany => 'Спочатку збережіть дані компанії.';

  @override
  String get gsDocumentsSub =>
      'Завантажте обов\'язкові документи у веб-застосунку, а потім надішліть організацію на перевірку.';

  @override
  String get gsDocumentsTitle => 'Документи та схвалення';

  @override
  String get gsEinLocked => 'EIN не можна змінити після схвалення.';

  @override
  String get gsEntityCCorporation => 'C-корпорація';

  @override
  String get gsEntityLLC => 'Товариство з обмеженою відповідальністю (LLC)';

  @override
  String get gsEntityNonprofit => 'Некомерційна організація';

  @override
  String get gsEntityPartnership => 'Партнерство';

  @override
  String get gsEntitySCorporation => 'S-корпорація';

  @override
  String get gsEntitySoleProprietorship => 'Фізична особа-підприємець';

  @override
  String get gsErrEin => 'Введіть 9-значний EIN, наприклад 12-3456789.';

  @override
  String get gsErrEmail => 'Введіть коректну е-пошту.';

  @override
  String gsErrLength(int min, int max) {
    return 'Введіть від $min до $max символів.';
  }

  @override
  String get gsErrPercent => 'Введіть ціле число від 1 до 100.';

  @override
  String get gsErrPhone =>
      'Введіть коректний 10-значний американський номер телефону.';

  @override
  String get gsErrRequired => 'Це поле обов\'язкове.';

  @override
  String get gsErrUrl => 'Починається з http:// або https://';

  @override
  String get gsErrZip => 'Введіть 5-значний поштовий індекс або ZIP+4.';

  @override
  String get gsFAddress1 => 'Вулиця';

  @override
  String get gsFAddress2 => 'Офіс / квартира (необов\'язково)';

  @override
  String get gsFBusinessEmail => 'Робоча е-пошта (необов\'язково)';

  @override
  String get gsFCity => 'Місто';

  @override
  String get gsFDba => 'DBA / торгова назва (необов\'язково)';

  @override
  String get gsFEin => 'EIN (ідентифікаційний номер роботодавця)';

  @override
  String get gsFEntityType => 'Тип організації';

  @override
  String get gsFIndustry => 'Галузь (необов\'язково)';

  @override
  String get gsFLegalName => 'Юридична назва';

  @override
  String get gsFOwnerName => 'Повне ім\'я';

  @override
  String get gsFOwnerPercent => 'Відсоток володіння';

  @override
  String get gsFOwnerTitle =>
      'Посада (наприклад Owner, CEO або Managing Member)';

  @override
  String get gsFPhone => 'Робочий телефон (США)';

  @override
  String get gsFState => 'Штат';

  @override
  String get gsFStateFormed => 'Штат реєстрації';

  @override
  String get gsFWebsite => 'Веб-сайт (необов\'язково)';

  @override
  String get gsFZip => 'Поштовий індекс';

  @override
  String get gsHomeOpening =>
      'Все схвалено. Робочий простір відкриється під час наступного запуску застосунку.';

  @override
  String get gsHomeSub =>
      'Виконайте ці кроки. Решта розділів відкриється, коли все буде готово.';

  @override
  String gsHomeTitle(String name) {
    return 'Ласкаво просимо, $name';
  }

  @override
  String get gsHomeWaiting =>
      'Ваша організація очікує схвалення. Доступ з\'явиться одразу після схвалення.';

  @override
  String get gsLockedHint =>
      'Відкриється, коли e-mail, телефон і компанію буде підтверджено й схвалено';

  @override
  String get gsNavCompany => 'Компанія';

  @override
  String get gsNavDocuments => 'Документи та схвалення';

  @override
  String get gsNavHome => 'Початок роботи';

  @override
  String get gsNavProfile => 'Профіль';

  @override
  String get gsNavVerifyEmail => 'Підтвердити e-mail';

  @override
  String get gsNavVerifyMobile => 'Підтвердити телефон';

  @override
  String get gsNo => 'Ні';

  @override
  String get gsOpen => 'Відкрити';

  @override
  String get gsProfileName => 'Ім\'я';

  @override
  String get gsProfileOrg => 'Організація';

  @override
  String get gsProfileSub =>
      'Дані вашого облікового запису та статус підтвердження.';

  @override
  String get gsProfileTitle => 'Профіль';

  @override
  String gsReviewStatus(String status) {
    return 'Статус перевірки: $status';
  }

  @override
  String get gsSaveContinue => 'Зберегти і продовжити';

  @override
  String get gsSectionAddress => 'Адреса бізнесу';

  @override
  String get gsSectionContact => 'Контакти';

  @override
  String get gsSectionOwner => 'Власник або підписант';

  @override
  String get gsStepAgreements => '3. Угоди';

  @override
  String get gsStepCompany => '2. Компанія';

  @override
  String get gsSubmitReview => 'Надіслати на перевірку';

  @override
  String get gsVerifyEmailLabel => 'E-mail';

  @override
  String get gsVerifyEmailSub =>
      'Введіть 6-значний код, надісланий на вашу е-пошту.';

  @override
  String get gsVerifyMobileLabel => 'Телефон';

  @override
  String get gsVerifyMobileSub =>
      'Введіть 6-значний код, надісланий на ваш телефон.';

  @override
  String get gsYes => 'Так';

  @override
  String get authEmailLabel => 'E-mail';

  @override
  String get gsStepOrg => '1. Організація';

  @override
  String get gsOrgTitle => 'Оберіть організацію';

  @override
  String get gsOrgSub =>
      'Приєднайтеся до компанії, яка вже користується Ayanlab, або створіть нову організацію. Для приєднання потрібне схвалення адміністратора.';

  @override
  String get gsOrgJoinTitle => 'Приєднатися до наявної організації';

  @override
  String get gsOrgSearchHint => 'Назва або код організації';

  @override
  String get gsOrgSearch => 'Пошук';

  @override
  String get gsOrgNone =>
      'Жодна схвалена організація не відповідає вашому запиту.';

  @override
  String get gsOrgRequest => 'Надіслати запит на приєднання';

  @override
  String get gsOrgCreateTitle => 'Створити нову організацію';

  @override
  String get gsOrgCreateSub =>
      'Ви станете адміністратором організації. Далі вкажете дані компанії.';

  @override
  String get gsOrgCreateButton => 'Створити організацію';

  @override
  String gsJoinedPending(String name) {
    return 'Ваш запит на приєднання до $name надіслано. Доступ відкриється, коли адміністратор його схвалить.';
  }

  @override
  String get gsCompanyJoinedNote =>
      'Лише адміністратор вашої організації може змінювати її дані компанії.';

  @override
  String get gsCompanyEditSub =>
      'Оновіть юридичні дані вашого бізнесу. Зміни перевіряються за правилами платформи.';

  @override
  String get gsSaveChanges => 'Зберегти зміни';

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
