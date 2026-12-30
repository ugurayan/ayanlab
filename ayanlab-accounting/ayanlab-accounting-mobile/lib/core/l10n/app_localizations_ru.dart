// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'Аянлаб Бухгалтерский учет';

  @override
  String get appTagline => 'Налог с продаж для малого бизнеса в США';

  @override
  String get commonLanguage => 'Язык';

  @override
  String get commonUnexpectedError =>
      'Что-то пошло не так. Пожалуйста, попробуйте еще раз.';

  @override
  String get commonSave => 'Сохранять';

  @override
  String get commonCancel => 'Отмена';

  @override
  String get commonRemove => 'Удалить';

  @override
  String get commonAdd => 'Добавить';

  @override
  String get commonSelect => 'Выбрать';

  @override
  String get commonYes => 'Да';

  @override
  String get commonNo => 'Нет';

  @override
  String get commonNone => '—';

  @override
  String get commonOnFile => 'В файле';

  @override
  String get navDashboard => 'Панель управления';

  @override
  String get navInvoices => 'Счета-фактуры';

  @override
  String get navCustomers => 'Клиенты';

  @override
  String get navProducts => 'Продукты';

  @override
  String get navReports => 'Налог с продаж';

  @override
  String get navSettings => 'Настройки';

  @override
  String get dashboardTitle => 'Панель управления';

  @override
  String get dashboardOpenReceivable => 'Открытая дебиторская задолженность';

  @override
  String get dashboardOpenInvoices => 'Неоплаченные счета';

  @override
  String get dashboardTaxCollected => 'Взимаются налоги (все счета)';

  @override
  String get statusDraft => 'Черновик';

  @override
  String get statusSent => 'Отправлено';

  @override
  String get statusPartiallyPaid => 'Частично оплачено';

  @override
  String get statusPaid => 'Платный';

  @override
  String get statusVoid => 'Пустота';

  @override
  String get invoicesTitle => 'Счета-фактуры';

  @override
  String get invoicesNew => 'Новый счет';

  @override
  String get invoicesColNumber => 'Нет.';

  @override
  String get invoicesColDate => 'Дата';

  @override
  String get invoicesColState => 'Государство';

  @override
  String get invoicesColStatus => 'Статус';

  @override
  String get invoicesColTax => 'Налог';

  @override
  String get invoicesColTotal => 'Всего';

  @override
  String get invoicesColBalance => 'Баланс';

  @override
  String get invoicesEmpty => 'Счетов-фактур пока нет.';

  @override
  String get invoicesSend => 'Отправить';

  @override
  String get invoicesRecordPayment => 'Записать платеж';

  @override
  String get invoicesPaymentAmountPrompt => 'Сумма платежа';

  @override
  String get invoiceFormTitle => 'Новый счет';

  @override
  String get invoiceFormCustomer => 'Клиент';

  @override
  String get invoiceFormIssueDate => 'Дата выставления счета';

  @override
  String get invoiceFormColProduct => 'Продукт';

  @override
  String get invoiceFormColDescription => 'Описание';

  @override
  String get invoiceFormColQty => 'Кол-во';

  @override
  String get invoiceFormColUnitPrice => 'Цена за единицу';

  @override
  String get invoiceFormColTaxable => 'Облагается налогом';

  @override
  String get invoiceFormAddLine => 'Добавить строку';

  @override
  String get invoiceFormRemoveLine => 'Удалить';

  @override
  String get invoiceFormSubtotal => 'Промежуточный итог';

  @override
  String get invoiceFormStateTax => 'Государственный налог';

  @override
  String get invoiceFormLocalTax => 'Местный налог';

  @override
  String get invoiceFormTotal => 'Всего';

  @override
  String get invoiceFormTaxHint => 'Выберите клиента для расчета налога.';

  @override
  String get invoiceFormSaveDraft => 'Сохранить как черновик';

  @override
  String get invoiceFormDiscard => 'Сбросить';

  @override
  String get customersTitle => 'Клиенты';

  @override
  String get customersAdd => 'Добавить клиента';

  @override
  String get customersFieldName => 'Имя';

  @override
  String get customersFieldEmail => 'Электронная почта';

  @override
  String get customersFieldShipState => 'Состояние доставки';

  @override
  String get customersFieldShipCity => 'Город доставки';

  @override
  String get customersFieldShipZip => 'Почтовый индекс';

  @override
  String get customersFieldExemption => 'Свидетельство об освобождении';

  @override
  String get customersColName => 'Имя';

  @override
  String get customersColEmail => 'Электронная почта';

  @override
  String get customersColShipState => 'Состояние доставки';

  @override
  String get customersColExempt => 'Освобождено';

  @override
  String get productsTitle => 'Продукты';

  @override
  String get productsAdd => 'Добавить товар';

  @override
  String get productsFieldName => 'Имя';

  @override
  String get productsFieldUnitPrice => 'Цена за единицу';

  @override
  String get productsFieldTaxable => 'Облагается налогом';

  @override
  String get productsColName => 'Имя';

  @override
  String get productsColUnitPrice => 'Цена за единицу';

  @override
  String get productsColTaxable => 'Облагается налогом';

  @override
  String get reportsTitle => 'Отчет по налогу с продаж';

  @override
  String get reportsFrom => 'From';

  @override
  String get reportsTo => 'To';

  @override
  String get reportsRun => 'Получить отчет';

  @override
  String get reportsColState => 'Государство';

  @override
  String get reportsColInvoices => 'Счета-фактуры';

  @override
  String get reportsColSales => 'Продажи';

  @override
  String get reportsColStateTax => 'Государственный налог';

  @override
  String get reportsColLocalTax => 'Местный налог';

  @override
  String get reportsColTotalTax => 'Общий налог';

  @override
  String get reportsEmpty => 'Нет данных за этот период.';

  @override
  String get settingsTitle => 'Бизнес-настройки';

  @override
  String get settingsNote =>
      'Выберите штаты, в которых вы должны собирать налог с продаж.';

  @override
  String get settingsFieldName => 'Название компании';

  @override
  String get settingsFieldState => 'Домашний штат (2 буквы)';

  @override
  String get settingsFieldNexus => 'Состояния налога с продаж (через запятую)';

  @override
  String settingsSaved(String name, String nexus, String state) {
    return 'Сохранено: $name · $state · состояния налога с продаж: $nexus';
  }

  @override
  String get invoiceFormProductOptional => 'Продукт (необязательно)';

  @override
  String get invoiceFormSaving => 'Сохранение…';

  @override
  String mobilePaymentRecorded(String amount, String number) {
    return '$number: $amount собрано';
  }

  @override
  String mobileLoadFailed(String error) {
    return 'Не удалось загрузить: $error';
  }

  @override
  String mobileInvoiceSubtitle(String date, String state, String tax) {
    return '$date · $state · налог $tax';
  }

  @override
  String get dashboardPanelReceivables => 'Дебиторская задолженность';

  @override
  String get dashboardPanelTax => 'Налог с продаж';

  @override
  String get dashboardGaugeCollected => 'Собрано';

  @override
  String get dashboardGaugeOverdue => 'Overdue';

  @override
  String get dashboardStatUnpaid => 'Неоплаченный остаток';

  @override
  String get dashboardStatOverdue => 'Просроченный остаток';

  @override
  String get dashboardStatInvoices => 'Счета-фактуры выставлены';

  @override
  String get dashboardStatTax => 'Налог на выставленные счета-фактуры';

  @override
  String get dashboardPanelCollections => 'Ожидаемые коллекции';

  @override
  String get dashboardPanelMonthly => 'Выставленный счет против полученного';

  @override
  String get dashboardPanelTaxStates => 'Налог с продаж по штатам';

  @override
  String get dashboardKpiOverdue => 'Overdue';

  @override
  String get dashboardKpiCollected => 'Собрано';

  @override
  String get dashboardKpiUnpaid => 'Неоплачиваемый';

  @override
  String get dashboardChartWeekTitle => 'Следующие 12 недель до даты родов';

  @override
  String get dashboardChartOverdueBucket => 'Overdue';

  @override
  String get dashboardLegendInvoiced => 'Счет выставлен';

  @override
  String get dashboardLegendCollected => 'Собрано';

  @override
  String get dashboardLegendExpected => 'Ожидается';

  @override
  String get dashboardNoData => 'Данных пока нет.';

  @override
  String get dashboardStateUnknown => 'Нет состояния';

  @override
  String get settingsAccountTitle => 'Счет';

  @override
  String get settingsAccountNote =>
      'Профиль рабочей области для этой учетной записи. Вход еще не подключен.';

  @override
  String get settingsBusinessTitle => 'Детали бизнеса';

  @override
  String get notificationsTitle => 'Уведомления';

  @override
  String get notificationsOpen => 'Открыть уведомления';

  @override
  String get notificationsEmpty => 'Нет просроченных счетов.';

  @override
  String notificationsOverdue(String amount, String number) {
    return '$number просрочено: $amount просрочено';
  }

  @override
  String get navStockGroup => 'Акции';

  @override
  String get navWarehouses => 'Склады';

  @override
  String get navTransfers => 'Трансферы';

  @override
  String get navDeliveriesOut => 'Исходящие поставки';

  @override
  String get navDeliveriesIn => 'Входящие поставки';

  @override
  String get navPriceLists => 'Прайсы';

  @override
  String get navMovements => 'История акций';

  @override
  String get navStockReport => 'Отчет о запасах';

  @override
  String get stockProductsTitle => 'Продукты и услуги';

  @override
  String get stockWarehousesTitle => 'Склады';

  @override
  String get stockTransfersTitle => 'Складские переезды';

  @override
  String get stockDeliveriesOutTitle => 'Исходящие накладные';

  @override
  String get stockDeliveriesInTitle => 'Входящие накладные';

  @override
  String get stockPriceListsTitle => 'Прайсы';

  @override
  String get stockHistoryTitle => 'История акций';

  @override
  String get stockReportTitle => 'В наличии';

  @override
  String get stockHistoryEmpty => 'Движения акций пока нет.';

  @override
  String get stockFieldSku => 'Артикул';

  @override
  String get stockFieldBarcode => 'Штрих-код';

  @override
  String get stockFieldCategory => 'Категория';

  @override
  String get stockFieldUnit => 'Единица измерения';

  @override
  String get stockFieldPurchasePrice => 'Цена покупки';

  @override
  String get stockFieldTrack => 'Отслеживать запасы';

  @override
  String get stockFieldOpeningStock => 'Первоначальный запас';

  @override
  String get stockFieldOpeningWarehouse => 'Открытие склада';

  @override
  String get stockFieldCritical => 'Критический уровень запасов';

  @override
  String get stockFieldCriticalAlert => 'Оповещение о низком уровне запасов';

  @override
  String get stockChooseWarehouse => 'Выбрать склад';

  @override
  String get stockChooseCustomer => 'Выберите клиента';

  @override
  String get stockChooseProduct => 'Выберите продукт';

  @override
  String get stockAddWarehouse => 'Добавить склад';

  @override
  String get stockFieldWarehouseName => 'Название склада';

  @override
  String get stockFieldAddress => 'Адрес';

  @override
  String get stockFieldState => 'Государство';

  @override
  String get stockFieldFromWarehouse => 'Со склада';

  @override
  String get stockFieldToWarehouse => 'На склад';

  @override
  String get stockFieldDeliveredBy => 'Доставлено';

  @override
  String get stockFieldReceivedBy => 'Получено';

  @override
  String get stockFieldIssueDate => 'Дата';

  @override
  String get stockCreateTransfer => 'Создать перевод';

  @override
  String get stockFieldShipFrom => 'Отправка со склада.';

  @override
  String get stockFieldReceiveInto => 'Получение на склад';

  @override
  String get stockFieldCustomer => 'Клиент';

  @override
  String get stockFieldCounterpartyOut => 'Имя клиента';

  @override
  String get stockFieldCounterpartyIn => 'Название поставщика';

  @override
  String get stockFieldTitle => 'Название';

  @override
  String get stockFieldShipAddress => 'Адрес доставки';

  @override
  String get stockFieldCity => 'Город';

  @override
  String get stockFieldZip => 'Почтовый индекс';

  @override
  String get stockFieldDeliveryMethod => 'Способ доставки';

  @override
  String get stockMethodCarrier => 'Перевозчик';

  @override
  String get stockMethodCourier => 'Курьер';

  @override
  String get stockFieldDriver => 'Имя водителя';

  @override
  String get stockFieldVehiclePlate => 'Табличка автомобиля';

  @override
  String get stockCreateDeliveryOut => 'Создать исходящую накладную';

  @override
  String get stockCreateDeliveryIn => 'Создать входящую накладную';

  @override
  String get stockFieldListName => 'Название прайс-листа';

  @override
  String get stockFieldScope => 'Скидка распространяется на';

  @override
  String get stockScopeAll => 'Все товары';

  @override
  String get stockScopeCategory => 'Категория';

  @override
  String get stockScopeSelected => 'Выбранные товары';

  @override
  String get stockFieldBulkDiscount => '% скидки';

  @override
  String get stockColSelect => 'Выбрать';

  @override
  String get stockColDiscount => '% скидки';

  @override
  String get stockColNewPrice => 'Новая цена';

  @override
  String get stockCreatePriceList => 'Создать прайс-лист';

  @override
  String get stockColProduct => 'Продукт';

  @override
  String get stockColQuantity => 'Количество';

  @override
  String get stockAddLine => 'Добавить строку';

  @override
  String get stockColNumber => 'Номер';

  @override
  String get stockColDate => 'Дата';

  @override
  String get stockColFrom => 'From';

  @override
  String get stockColTo => 'To';

  @override
  String get stockColMovement => 'Движение';

  @override
  String get stockColWarehouse => 'Склад';

  @override
  String get stockColCounterparty => 'Клиент/поставщик';

  @override
  String get stockColSku => 'Артикул';

  @override
  String get stockColProductCode => 'Продукт';

  @override
  String get stockColOnHand => 'Под рукой';

  @override
  String get stockColCostValue => 'Себестоимость';

  @override
  String get stockColSaleValue => 'Цена продажи';

  @override
  String get stockColProfit => 'Потенциальная прибыль';

  @override
  String get stockTotalSaleValue => 'Ориентировочная стоимость продажи';

  @override
  String get stockTotalCostValue => 'Оценочная себестоимость';

  @override
  String get stockTotalProfit => 'Потенциальная прибыль';

  @override
  String get stockUnitEach => 'Каждый';

  @override
  String get stockUnitBox => 'Коробка';

  @override
  String get stockUnitPair => 'Пара';

  @override
  String get stockUnitPound => 'фунт';

  @override
  String get stockUnitKilogram => 'Килограмм';

  @override
  String get stockUnitLiter => 'Литр';

  @override
  String get stockUnitHour => 'Час';

  @override
  String get stockTypeOpening => 'Первоначальный запас';

  @override
  String get stockTypeDeliveryOut => 'Исходящая доставка';

  @override
  String get stockTypeDeliveryIn => 'Входящая поставка';

  @override
  String get stockTypeTransferOut => 'Трансфер';

  @override
  String get stockTypeTransferIn => 'Трансфер';

  @override
  String get navCash => 'Наличные и банки';

  @override
  String get navTemplates => 'Шаблоны';

  @override
  String get cashTitle => 'Наличные и банки';

  @override
  String get cashReportTitle => 'Кассовый / банковский отчет';

  @override
  String get cashAccountsTitle => 'Аккаунты';

  @override
  String get cashPeriodDay => 'День';

  @override
  String get cashPeriodWeek => 'Неделя';

  @override
  String get cashPeriodMonth => 'Месяц';

  @override
  String get cashPeriodYear => 'Год';

  @override
  String get cashTotalInflow => 'Общая сумма поступления денежных средств';

  @override
  String get cashTotalBalance => 'Общий баланс';

  @override
  String get cashColName => 'Счет';

  @override
  String get cashColType => 'Тип';

  @override
  String get cashColInflow => 'Выплата наличными';

  @override
  String get cashColBalance => 'Баланс';

  @override
  String get cashReportEmpty => 'Нет аккаунтов.';

  @override
  String get cashTypeCash => 'Наличные';

  @override
  String get cashTypeBank => 'Банк';

  @override
  String get cashFieldName => 'Имя учетной записи';

  @override
  String get cashFieldType => 'Тип';

  @override
  String get cashFieldCurrency => 'Валюта';

  @override
  String get cashFieldOpeningBalance => 'Вступительный баланс';

  @override
  String get cashFieldOpeningDate => 'Дата открытия';

  @override
  String get cashAdd => 'Сохранить аккаунт';

  @override
  String get cashColCurrency => 'Валюта';

  @override
  String get cashColOpening => 'Вступительный баланс';

  @override
  String get cashColOpeningDate => 'Дата открытия';

  @override
  String get cashColActive => 'Активный';

  @override
  String get cashDeactivate => 'Деактивировать';

  @override
  String get cashActivate => 'Активировать';

  @override
  String get cashEmpty => 'Нет аккаунтов.';

  @override
  String get templatesTitle => 'Шаблоны документов';

  @override
  String get templatesTypeInvoice => 'Шаблоны счетов-фактур';

  @override
  String get templatesTypeQuote => 'Шаблоны цитат';

  @override
  String get templatesFieldName => 'Название шаблона';

  @override
  String get templatesFieldTitle => 'Название документа';

  @override
  String get templatesFieldHeader => 'Примечание к заголовку';

  @override
  String get templatesFieldFooter => 'Нижний примечание';

  @override
  String get templatesFieldTaxBreakdown => 'Показать разбивку налогов';

  @override
  String get templatesFieldDefault => 'Установить по умолчанию';

  @override
  String get templatesAdd => 'Сохранить шаблон';

  @override
  String get templatesColName => 'Шаблон';

  @override
  String get templatesColTitle => 'Название';

  @override
  String get templatesColFooter => 'Нижний примечание';

  @override
  String get templatesColTaxBreakdown => 'Разбивка налогов';

  @override
  String get templatesColDefault => 'По умолчанию';

  @override
  String get templatesDefaultBadge => 'По умолчанию';

  @override
  String get templatesMakeDefault => 'Сделать по умолчанию';

  @override
  String get templatesEmpty => 'Шаблонов пока нет.';

  @override
  String get navQuotes => 'Цитаты';

  @override
  String get quotesTitle => 'Цитаты';

  @override
  String get quotesNew => 'Новая цитата';

  @override
  String get quotesFormTitle => 'Новая цитата';

  @override
  String get quotesEmpty => 'Цитаций пока нет.';

  @override
  String get quotesColNumber => 'Цитата';

  @override
  String get quotesColCustomer => 'Клиент';

  @override
  String get quotesColDate => 'Дата';

  @override
  String get quotesColStatus => 'Статус';

  @override
  String get quotesColTotal => 'Всего';

  @override
  String get quotesColProduct => 'Продукт';

  @override
  String get quotesColDescription => 'Описание';

  @override
  String get quotesColQty => 'Кол-во';

  @override
  String get quotesColUnitPrice => 'Цена за единицу';

  @override
  String get quotesColTaxable => 'Облагается налогом';

  @override
  String get quotesStatusDraft => 'Черновик';

  @override
  String get quotesStatusSent => 'Отправлено';

  @override
  String get quotesStatusAccepted => 'Принято';

  @override
  String get quotesStatusRejected => 'Отклонено';

  @override
  String get quotesStatusConverted => 'Преобразовано в счет-фактуру';

  @override
  String get quotesSend => 'Отправить';

  @override
  String get quotesAccept => 'Принять';

  @override
  String get quotesReject => 'Отклонить';

  @override
  String get quotesConvert => 'Преобразовать в счет-фактуру';

  @override
  String get quotesConvertedNote => 'Счет выставлен';

  @override
  String get quotesFieldCustomer => 'Клиент';

  @override
  String get quotesFieldTitle => 'Заголовок цитаты';

  @override
  String get quotesFieldIssueDate => 'Дата выпуска';

  @override
  String get quotesFieldValidUntil => 'Действительно до';

  @override
  String get quotesFieldConditions => 'Условия';

  @override
  String get quotesAddLine => 'Добавить строку';

  @override
  String get quotesTotalEstimate => 'Приблизительная общая сумма';

  @override
  String get quotesSave => 'Сохранить цитату';

  @override
  String get quotesConvertedMsg => 'Преобразовано в счет-фактуру';

  @override
  String get navSalesReport => 'Отчет о продажах';

  @override
  String get navCollectionsReport => 'Отчет о коллекциях';

  @override
  String get navIncomeReport => 'Доходы и расходы';

  @override
  String get salesReportTitle => 'Отчет о продажах';

  @override
  String get salesReportWithTax => 'Налоги включены';

  @override
  String get salesReportWithoutTax => 'Налоги не включены';

  @override
  String get salesReportColAmount => 'Amount';

  @override
  String get salesReportEmpty => 'За этот период счетов-фактур не было.';

  @override
  String get salesReportTotal => 'Всего';

  @override
  String get collectionsTitle => 'Отчет о коллекциях';

  @override
  String get collectionsUnplanned => 'Незапланировано';

  @override
  String get collectionsOverdue => 'Overdue';

  @override
  String get collectionsCollected => 'Собрано за период';

  @override
  String get collectionsAvgOverdue => 'Ср. просроченный';

  @override
  String get collectionsDays => 'дней';

  @override
  String get collectionsColBucket => 'Ведро';

  @override
  String get collectionsColCount => 'Счета-фактуры';

  @override
  String get collectionsColAmount => 'Открытый баланс';

  @override
  String get collectionsBucketUnplanned => 'Незапланировано (без срока сдачи)';

  @override
  String get collectionsBucketCurrent => 'Текущий';

  @override
  String get collectionsBucketDays130 => '1–30 дней просрочки';

  @override
  String get collectionsBucketDays3160 => '31–60 дней просрочки';

  @override
  String get collectionsBucketDays6190 => '61–90 дней просрочки';

  @override
  String get collectionsBucketDays91120 => '91–120 дней просрочки';

  @override
  String get collectionsBucketDays120Plus => '120+ дней просрочки';

  @override
  String get incomeReportTitle => 'Отчет о доходах и расходах';

  @override
  String get incomeReportIncome => 'Доход (выставленный по счету)';

  @override
  String get incomeReportCollected => 'Собрано';

  @override
  String get incomeReportExpenses => 'Расходы';

  @override
  String get incomeReportNoExpenseModule =>
      'Отслеживание расходов пока недоступно, поэтому расходы не включены.';

  @override
  String get navReportsHub => 'Отчеты';

  @override
  String get navGroupSales => 'Продажи';

  @override
  String get navGroupFinance => 'Финансы';

  @override
  String get navGroupStock => 'Акции';

  @override
  String get loginTitle => 'Войти';

  @override
  String get loginSubtitle =>
      'Используйте свою учетную запись на платформе Ayanlab.';

  @override
  String get loginEmail => 'Электронная почта';

  @override
  String get loginPassword => 'Пароль';

  @override
  String get loginSubmit => 'Войти';

  @override
  String get loginSigningIn => 'Вход в систему…';

  @override
  String get loginFailed => 'Неверный адрес электронной почты или пароль.';

  @override
  String get loginLoadingPermissions => 'Загрузка доступа…';

  @override
  String get navLogout => 'выход';

  @override
  String get authCreateAccount => 'Зарегистрироваться';

  @override
  String get authHaveAccount => 'У вас уже есть аккаунт? Войти';

  @override
  String get authForgotPassword => 'Забыли пароль?';

  @override
  String get authForgotUsername => 'Забыли имя пользователя?';

  @override
  String get authSignupTitle => 'Создайте свою учетную запись';

  @override
  String get authSignupSub =>
      'Ваш администратор назначает вам доступ после того, как вы присоединитесь.';

  @override
  String get authFirstName => 'Имя';

  @override
  String get authLastName => 'Фамилия';

  @override
  String get authPhone => 'Мобильный телефон (США)';

  @override
  String get authConfirmPassword => 'Подтвердите пароль';

  @override
  String get authPasswordShort => 'Используйте не менее 8 символов.';

  @override
  String get authPasswordMismatch => 'Пароли не совпадают.';

  @override
  String get authSignupDone =>
      'Аккаунт создан. Проверьте свою электронную почту, чтобы подтвердить ее, а затем войдите в систему.';

  @override
  String get authForgotTitle => 'Сбросить пароль';

  @override
  String get authForgotSub =>
      'Введите свой адрес электронной почты или мобильный телефон. Если учетная запись существует, мы отправляем ссылку для сброса.';

  @override
  String get authSendLink => 'Отправить ссылку для сброса';

  @override
  String get authSentGeneric =>
      'Если аккаунт существует, мы отправили ему инструкции. Откройте ссылку в своем электронном письме или вставьте код ниже.';

  @override
  String get authEmailOrPhone => 'Электронная почта или мобильный телефон';

  @override
  String get authBackToLogin => 'Назад для входа в систему';

  @override
  String get authResetTitle => 'Выберите новый пароль.';

  @override
  String get authResetSub =>
      'Вставьте код из своей электронной почты и выберите новый пароль.';

  @override
  String get authResetToken => 'Код сброса';

  @override
  String get authNewPassword => 'Новый пароль';

  @override
  String get authResetSubmit => 'Установить новый пароль';

  @override
  String get authResetDone =>
      'Пароль обновлен. Войдите в систему, используя новый пароль.';

  @override
  String get authUsernameTitle => 'Забыли свое имя пользователя?';

  @override
  String get authUsernameSub =>
      'Введите свой адрес электронной почты или мобильный телефон. Мы отправим вам электронное письмо для входа на адрес, указанный в файле.';

  @override
  String get authUsernameSubmit => 'Отправить имя пользователя';

  @override
  String get authUsernameSent =>
      'Если учетная запись существует, мы отправили ей имя пользователя.';

  @override
  String get authPendingAccess =>
      'К вашей учетной записи пока нет доступа. Попросите администратора вашей организации назначить роль.';

  @override
  String get customersColCompany => 'Компания';

  @override
  String get customersColTaxId => 'EIN/SSN';

  @override
  String get customersColCurrency => 'Валюта';

  @override
  String get quotesConvertUsdOnly =>
      'На данный момент конвертировать можно только котировки долларов США.';

  @override
  String get quoteFormNamePlaceholder => 'напр. Стоимость годовой лицензии';

  @override
  String get quoteFormCustomer => 'Клиент';

  @override
  String get quoteFormCustomerPlaceholder =>
      'Введите не менее 3 букв для поиска клиентов.';

  @override
  String get quoteFormCustomerHint =>
      'Поиск по имени, компании, адресу электронной почты или налоговому идентификатору.';

  @override
  String get quoteFormTypeMore => 'Введите не менее 3 букв для поиска.';

  @override
  String get quoteFormNoMatch =>
      'Нет подходящего клиента. Добавьте новый из панели.';

  @override
  String get quoteFormAddNewCustomer => 'Добавить нового клиента';

  @override
  String get quoteFormChangeCustomer => 'Изменить';

  @override
  String get quoteFormTerms => 'Условия';

  @override
  String get quoteFormTermSameDay => 'В тот же день';

  @override
  String quoteFormTermDays(String days) {
    return 'Сеть $days';
  }

  @override
  String get quoteFormCurrency => 'Валюта';

  @override
  String get quoteFormChangeCurrency => 'Изменить валюту';

  @override
  String quoteFormExchangeRate(String code) {
    return 'Курс обмена (долларов США за 1 $code)';
  }

  @override
  String get quoteFormNeedRate => 'Введите курс обмена этой валюты.';

  @override
  String get quoteFormConditionsPlaceholder =>
      'Срок действия, условия оплаты и другие примечания для клиента.';

  @override
  String get quoteFormColAmount => 'Amount';

  @override
  String get quoteFormSubtotal => 'Промежуточный итог';

  @override
  String get quoteFormTaxNote =>
      'Налог с продаж (рассчитывается при сохранении)';

  @override
  String get quoteFormUsdEquivalent => 'эквивалент долларов США';

  @override
  String get customerDrawerTitle => 'Добавить информацию о клиенте';

  @override
  String get customerDrawerType => 'Тип';

  @override
  String get customerDrawerTypeBusiness => 'Бизнес';

  @override
  String get customerDrawerTypeIndividual => 'Индивидуальный';

  @override
  String get customerDrawerTypeBusinessNote =>
      'Включает ООО, корпорации, товарищества и все другие компании.';

  @override
  String get customerDrawerTypeIndividualNote =>
      'Лицо, действующее от своего имени.';

  @override
  String get customerDrawerTaxIdEin => 'ЭИН';

  @override
  String get customerDrawerTaxIdSsn => 'ССН';

  @override
  String get customerDrawerTaxIdInvalid => 'Введите 9 цифр.';

  @override
  String get customerDrawerCompanyName => 'Название компании';

  @override
  String get customerDrawerShortName => 'Отображаемое имя';

  @override
  String get customerDrawerFullName => 'Полное имя';

  @override
  String get customerDrawerPhone => 'Телефон';

  @override
  String get customerDrawerEmail => 'Электронная почта';

  @override
  String get customerDrawerAddress => 'Адрес';

  @override
  String get customerDrawerForeignAddress =>
      'Адрес находится за пределами США.';

  @override
  String get customerDrawerZip => 'Почтовый индекс';

  @override
  String get customerDrawerCity => 'Город';

  @override
  String get customerDrawerStateCounty => 'Штат, округ';

  @override
  String get customerDrawerState => 'Государство';

  @override
  String get customerDrawerCounty => 'Округ';

  @override
  String get customerDrawerExemption =>
      'Свидетельство об освобождении от налога с продаж';

  @override
  String get customerDrawerCurrency => 'Валюта';

  @override
  String get customerDrawerRateType => 'Курс обмена';

  @override
  String get customerDrawerRateBuy => 'Купить';

  @override
  String get customerDrawerRateSell => 'Продать';

  @override
  String get customerDrawerOk => 'ОК';

  @override
  String get commonLoading => 'Загрузка…';

  @override
  String get navTransferApprovals => 'Одобрение передачи';

  @override
  String get whTitle => 'Склады';

  @override
  String get whAdd => 'Добавить склад';

  @override
  String get whSearch => 'Поиск по имени или адресу';

  @override
  String get whColName => 'Склад';

  @override
  String get whColAddress => 'Адрес';

  @override
  String get whColProducts => 'Продукты';

  @override
  String get whColUnits => 'Единиц в наличии';

  @override
  String get whColValue => 'Продажная стоимость (без налога)';

  @override
  String get whEmpty => 'Складов пока нет.';

  @override
  String get whNoMatch => 'Нет складов, соответствующих вашему запросу.';

  @override
  String get whDefaultBadge => 'По умолчанию';

  @override
  String get whInactiveBadge => 'Неактивный';

  @override
  String get whNewTitle => 'Новый склад';

  @override
  String get whEditTitle => 'Редактировать склад';

  @override
  String get whEdit => 'Редактировать';

  @override
  String get whBack => 'Назад';

  @override
  String get whCancel => 'Отмена';

  @override
  String get whSave => 'Сохранять';

  @override
  String get whSectionInfo => 'Склад';

  @override
  String get whFieldName => 'Официальное название';

  @override
  String get whFieldDisplayName => 'Отображаемое имя';

  @override
  String get whFieldDisplayHint =>
      'Показаны в списках. Оставьте пустым, чтобы использовать официальное название.';

  @override
  String get whSectionAddress => 'Адрес';

  @override
  String get whSearchLabel => 'Поиск адреса (Google)';

  @override
  String get whSearchPlaceholder => 'Начните вводить адрес…';

  @override
  String get whSearchHint =>
      'Введите не менее 3 символов. Выберите результат, чтобы заполнить поля адреса.';

  @override
  String get whFieldAddress1 => 'Адресная строка 1';

  @override
  String get whFieldAddress2 => 'Адресная строка 2';

  @override
  String get whFieldAddress2Hint => 'Номер, этаж, люкс и т. д.';

  @override
  String get whFieldCity => 'Город';

  @override
  String get whFieldState => 'Государство';

  @override
  String get whFieldZip => 'Почтовый индекс';

  @override
  String get whSectionMore => 'Информация о складе';

  @override
  String get whFieldDescription => 'Описание';

  @override
  String get whFieldDefault =>
      'Склад по умолчанию (используется, когда у транзакции нет склада)';

  @override
  String get whFieldActive => 'Активный';

  @override
  String get whAddressHeading => 'Адрес';

  @override
  String get whNoAddress => 'Нет адреса в деле.';

  @override
  String get whTabProducts => 'Продукты';

  @override
  String get whTabHistory => 'История акций';

  @override
  String get whColProduct => 'Название продукта';

  @override
  String get whColOnHand => 'Количество на складе';

  @override
  String get whColCost => 'Покупка (без налога)';

  @override
  String get whColSale => 'Распродажа (без налога)';

  @override
  String get whProductsEmpty => 'На этом складе нет товаров.';

  @override
  String get whColDate => 'Дата';

  @override
  String get whColMovement => 'Движение';

  @override
  String get whColQuantity => 'Количество';

  @override
  String get whColReference => 'Reference';

  @override
  String get whHistoryEmpty => 'Движения акций пока нет.';

  @override
  String get trNew => 'Новый трансфер';

  @override
  String get trNewTitle => 'Новый складской перенос';

  @override
  String get trEditTitle => 'Редактировать складской перенос';

  @override
  String get trBack => 'Назад';

  @override
  String get trEdit => 'Редактировать';

  @override
  String get trPrint => 'Распечатать';

  @override
  String get trSaveNew => 'Сохранить передачу';

  @override
  String get trSaveEdit => 'Сохранить изменения';

  @override
  String get trApprovalsTitle => 'Одобрение передачи';

  @override
  String get trFilterLabel => 'Фильтрация переводов по статусу';

  @override
  String get trFilterAll => 'Все';

  @override
  String get trEmpty => 'Нет трансферов, соответствующих этому фильтру.';

  @override
  String get trColTitle => 'Название';

  @override
  String get trColStatus => 'Статус';

  @override
  String get trFieldTitle => 'Имя передачи';

  @override
  String get trFieldIssueDate => 'Создано';

  @override
  String get trFieldShipAt => 'Доставка в';

  @override
  String get trStatusInProgress => 'В процессе';

  @override
  String get trStatusChangesRequested => 'Запрошены изменения';

  @override
  String get trStatusApproved => 'Одобрено';

  @override
  String get trStatusCompleted => 'Completed';

  @override
  String get trStatusRejected => 'Отклонено';

  @override
  String get trApprove => 'Одобрить';

  @override
  String get trRequestChanges => 'Запросить изменения';

  @override
  String get trReject => 'Отклонить';

  @override
  String get trComplete => 'Отметить как отгруженное (завершено)';

  @override
  String get trCompleteHint =>
      'Одобрено. Когда товары покинут исходный склад, отметьте перемещение как завершенное, чтобы обновить запасы.';

  @override
  String get trNoteLabel =>
      'Примечание (обязательно для внесения изменений или отклонения)';

  @override
  String get trNoteRequiredChanges => 'Опишите, что необходимо исправить.';

  @override
  String get trNoteRequiredReject => 'Укажите причину отклонения перевода.';

  @override
  String get trLastNote => 'Последнее примечание.';

  @override
  String get trResubmitHint =>
      'Отредактируйте и сохраните перевод, чтобы отправить его обратно на утверждение.';

  @override
  String get trEventsHeading => 'История';

  @override
  String get trEventCreated => 'Созданный';

  @override
  String get trEventUpdated => 'Отредактировано';

  @override
  String get trEventResubmitted => 'Повторно отправлено на утверждение';

  @override
  String get trEventApproved => 'Одобрено';

  @override
  String get trEventChangesRequested => 'Запрошены изменения';

  @override
  String get trEventRejected => 'Отклонено';

  @override
  String get trEventCompleted => 'Завершено (запас перемещен)';

  @override
  String get trSlipTitle => 'Накладная на складскую передачу';

  @override
  String get trApprovedBy => 'Утверждено';

  @override
  String get navDeliveryApprovals => 'Одобрения доставки';

  @override
  String get whFieldCode => 'Код склада';

  @override
  String get whFieldCodeHint =>
      'Короткий уникальный код, например WH-001. Оставьте пустым, чтобы создать его.';

  @override
  String get whFieldType => 'Тип склада';

  @override
  String get whFieldContactName => 'Контактное лицо';

  @override
  String get whFieldContactPhone => 'Контактный телефон';

  @override
  String get whFieldNegative =>
      'Разрешить снижение запасов до отрицательного значения (отгрузки не блокируются)';

  @override
  String get whNegativeAllowed => 'Допускаются отрицательные запасы';

  @override
  String get whTypeOwn => 'Собственный склад';

  @override
  String get whTypeWarehouseOnly => 'Только склад';

  @override
  String get whTypeThirdParty => 'Сторонние (3PL)';

  @override
  String get whTypeTransit => 'Транзит/отправка';

  @override
  String get dlApprovalsTitle => 'Утверждение накладной';

  @override
  String get dlNewOut => 'Новая исходящая накладная';

  @override
  String get dlNewIn => 'Новая входящая накладная';

  @override
  String get dlColDirection => 'Direction';

  @override
  String get dlDirOut => 'Исходящие';

  @override
  String get dlDirIn => 'Входящие';

  @override
  String get dlFormOut => 'Исходящая накладная';

  @override
  String get dlFormIn => 'Входящая накладная';

  @override
  String get dlSaveNew => 'Сохранить накладную.';

  @override
  String get dlSaveEdit => 'Сохранить изменения';

  @override
  String get dlCompletedHint => 'Завершено. Движение запасов зафиксировано.';

  @override
  String get dlCompleteHintOut =>
      'Одобрено. Когда товары покинут склад, отметьте записку завершенной, чтобы уменьшить запасы.';

  @override
  String get dlCompleteHintIn =>
      'Одобрено. Когда товар будет доставлен, отметьте примечание завершенным, чтобы добавить товар на склад.';

  @override
  String get dlCompleteOut => 'Отметить как отгруженное (завершено)';

  @override
  String get dlCompleteIn => 'Отметить как полученное (завершенное)';

  @override
  String get dlSlipTitle => 'Накладная';

  @override
  String get dlSignSender => 'Отправлено';

  @override
  String get dlSignReceiver => 'Получено';

  @override
  String get navGroupExpenses => 'Расходы';

  @override
  String get navGroupCash => 'Наличные';

  @override
  String get navStockCount => 'Количество запасов';

  @override
  String get navExpenses => 'Расходы';

  @override
  String get navSuppliers => 'Поставщики';

  @override
  String get navEmployees => 'Сотрудники';

  @override
  String get navExpenseReport => 'Отчет о расходах';

  @override
  String get navPaymentReport => 'Отчет о платежах';

  @override
  String get navChecks => 'Проверки';

  @override
  String get navCashBankReport => 'Кассовый и банковский отчет';

  @override
  String get navCashFlow => 'Отчет о движении денежных средств';

  @override
  String get commonEdit => 'Редактировать';

  @override
  String get supTitle => 'Поставщики';

  @override
  String get supSearch => 'Искать имя, компанию или EIN';

  @override
  String get supEdit => 'Редактировать поставщика';

  @override
  String get supNew => 'Новый поставщик';

  @override
  String get supName => 'Имя';

  @override
  String get supCompanyName => 'Название компании';

  @override
  String get supType => 'Тип';

  @override
  String get supTypeBusiness => 'Бизнес';

  @override
  String get supTypeIndividual => 'Индивидуальный';

  @override
  String get supEin => 'ЭИН';

  @override
  String get supSsn => 'ССН';

  @override
  String get supEmail => 'Электронная почта';

  @override
  String get supPhone => 'Телефон';

  @override
  String get supFax => 'Факс';

  @override
  String get supAddress => 'Адрес';

  @override
  String get supCity => 'Город';

  @override
  String get supState => 'Государство';

  @override
  String get supZip => 'Почтовый индекс';

  @override
  String get supRouting => 'Номер маршрута';

  @override
  String get supAccount => 'Номер счета';

  @override
  String get supCurrency => 'Валюта';

  @override
  String get supPriceList => 'Прайс-лист';

  @override
  String get supPriceListBuy => 'Купить (КУПИТЬ)';

  @override
  String get supPriceListSell => 'Распродажа (ПРОДАТЬ)';

  @override
  String get supOpeningBalance => 'Вступительный баланс';

  @override
  String get supContacts => 'Контакты';

  @override
  String get supContactName => 'Имя контактного лица';

  @override
  String get supAddContact => 'Добавить контакт';

  @override
  String get supEmpty => 'Поставщиков пока нет.';

  @override
  String get empTitle => 'Сотрудники';

  @override
  String get empEdit => 'Редактировать сотрудника';

  @override
  String get empNew => 'Новый сотрудник';

  @override
  String get empFullName => 'Полное имя';

  @override
  String get empEmail => 'Электронная почта';

  @override
  String get empSsn => 'ССН';

  @override
  String get empSsnHint => 'Сохраняются только последние 4 цифры.';

  @override
  String get empRouting => 'Номер маршрута';

  @override
  String get empAccount => 'Номер счета';

  @override
  String get empCategory => 'Категория';

  @override
  String get empActive => 'Активный';

  @override
  String get empInactive => 'неактивный';

  @override
  String get empEmpty => 'Сотрудников пока нет.';

  @override
  String get expTitle => 'Расходы';

  @override
  String get expNew => 'Новый расход';

  @override
  String get expEdit => 'Редактировать расходы';

  @override
  String get expFilter => 'Фильтр по статусу платежа';

  @override
  String get expFilterAll => 'Все';

  @override
  String get expTitleField => 'Название';

  @override
  String get expSupplier => 'Поставщик';

  @override
  String get expEmployee => 'Сотрудник (оплачивается из кармана)';

  @override
  String get expCategory => 'Категория';

  @override
  String get expTags => 'Теги';

  @override
  String get expDate => 'Дата расходов';

  @override
  String get expDueDate => 'Срок сдачи';

  @override
  String get expTotalWithTax => 'Всего (включая налоги)';

  @override
  String get expTaxRate => 'Ставка налога с продаж %';

  @override
  String expPreview(String subtotal, String tax) {
    return 'Промежуточный итог $subtotal · Налог $tax';
  }

  @override
  String get expPaymentStatus => 'Статус платежа';

  @override
  String get expPayAccount => 'Оплачивается со счета';

  @override
  String get expPayMethod => 'Метод';

  @override
  String get expPayDate => 'Дата платежа';

  @override
  String get expPayAmount => 'Amount';

  @override
  String get expRecordPayment => 'Записать платеж';

  @override
  String get expNumber => 'Нет.';

  @override
  String get expPayee => 'Поставщик/сотрудник';

  @override
  String get expStatus => 'Статус';

  @override
  String get expTotal => 'Всего';

  @override
  String get expOpen => 'Открытая сумма';

  @override
  String get expSubtotal => 'Промежуточный итог';

  @override
  String get expTax => 'Налог с продаж';

  @override
  String get expPayments => 'Платежи';

  @override
  String get expNoPayments => 'Выплат пока нет.';

  @override
  String get expEmpty => 'В этом виде расходов нет.';

  @override
  String get expStatusUnpaid => 'Оплатить';

  @override
  String get expStatusPaid => 'Платный';

  @override
  String get expStatusEmployeePaid => 'Оплачивается сотрудником';

  @override
  String get chkTitle => 'Проверки';

  @override
  String get chkDirection => 'Direction';

  @override
  String get chkDirReceived => 'Получено';

  @override
  String get chkDirIssued => 'Выпущено';

  @override
  String get chkNumber => 'Проверьте номер.';

  @override
  String get chkBank => 'Банк';

  @override
  String get chkFrom => 'Получено от';

  @override
  String get chkTo => 'Выдано';

  @override
  String get chkAmount => 'Amount';

  @override
  String get chkDueDate => 'Срок сдачи';

  @override
  String get chkAccount => 'Счет';

  @override
  String get chkAdd => 'Добавить чек';

  @override
  String get chkStatus => 'Статус';

  @override
  String get chkActions => 'Действия';

  @override
  String get chkClear => 'Очистить';

  @override
  String get chkBounce => 'Отскочил';

  @override
  String get chkChooseAccount =>
      'Выберите денежный счет, на который будет зачислен чек.';

  @override
  String get chkEmpty => 'В этом представлении нет проверок.';

  @override
  String get chkStatusPending => 'Pending';

  @override
  String get chkStatusCleared => 'Очищено';

  @override
  String get chkStatusBounced => 'Отскочил';

  @override
  String get cashMovementsTitle => 'Ручное движение денежных средств';

  @override
  String get cashAccount => 'Счет';

  @override
  String get cashDirection => 'Direction';

  @override
  String get cashDirIn => 'В';

  @override
  String get cashDirOut => 'Выход';

  @override
  String get cashAmount => 'Amount';

  @override
  String get cashDate => 'Дата';

  @override
  String get cashDescription => 'Описание';

  @override
  String get cashAddMovement => 'Добавить движение';

  @override
  String get cashNoMovements => 'Движения по этому аккаунту отсутствуют.';

  @override
  String get rptExpenseTitle => 'Отчет о расходах';

  @override
  String get rptPaymentTitle => 'Отчет о платежах';

  @override
  String get rptCashBankTitle => 'Кассовый и банковский отчет';

  @override
  String get rptCashFlowTitle => 'Прогноз движения денежных средств';

  @override
  String get rptCashFlowMode => 'Период прогноза';

  @override
  String get rptCategory => 'Категория';

  @override
  String get rptCount => 'Счет';

  @override
  String get rptPaid => 'Платный';

  @override
  String get rptOpen => 'Open';

  @override
  String get rptTotal => 'Всего';

  @override
  String get rptTotalPaid => 'Всего оплачено';

  @override
  String get rptMethod => 'Метод';

  @override
  String get rptInflow => 'Приток';

  @override
  String get rptOutflow => 'Отток';

  @override
  String get rptNet => 'Сеть';

  @override
  String get rptEmpty => 'Нет данных за этот период.';

  @override
  String get rptTodayBalance => 'Баланс сегодня';

  @override
  String get rptOverdueReceipts => 'Просроченные поступления';

  @override
  String get rptOverduePayments => 'Просроченные платежи';

  @override
  String get rptTwelveWeeks => '12 недель';

  @override
  String get rptTwelveMonths => '12 месяцев';

  @override
  String get rptPeriod => 'Период';

  @override
  String get rptReceipts => 'Квитанции';

  @override
  String get rptPayments => 'Платежи';

  @override
  String get rptClosing => 'Итоговый баланс';

  @override
  String get scTitle => 'Количество запасов';

  @override
  String get scWarehouse => 'Склад';

  @override
  String get scNote => 'Счетная запись (необязательно)';

  @override
  String get scSave => 'Счетчик сохранений';

  @override
  String get scSystem => 'Кол-во системы';

  @override
  String get scCounted => 'Подсчитанное количество';

  @override
  String get scDifference => 'Разница';

  @override
  String get scEmpty => 'Нет отслеживаемых товаров.';

  @override
  String scSaved(String lines, String net) {
    return 'Количество сохранено: $lines скорректированные строки, чистое изменение $net.';
  }

  @override
  String get pdOpen => 'Подробности';

  @override
  String get pdTabStock => 'История акций';

  @override
  String get pdTabPrices => 'История цен';

  @override
  String get pdTabSales => 'Продажи';

  @override
  String get pdTabPurchases => 'Покупки';

  @override
  String get pdWhen => 'Дата';

  @override
  String get pdWarehouse => 'Склад';

  @override
  String get pdType => 'Тип';

  @override
  String get pdQuantity => 'Количество';

  @override
  String get pdReference => 'Reference';

  @override
  String get pdBy => 'От';

  @override
  String get pdInvoice => 'Счет';

  @override
  String get pdUnitPrice => 'Цена за единицу';

  @override
  String get pdAmount => 'Amount';

  @override
  String get pdDeliveryNote => 'Накладная';

  @override
  String get pdCounterparty => 'Контрагент';

  @override
  String get pdEmpty => 'Истории пока нет.';

  @override
  String get quoteFormUsdPerUnit => 'долларов США за 1 единицу';

  @override
  String get authEmailInvalid =>
      'Введите корректный адрес эл. почты, например name@example.com.';

  @override
  String get authNameShort => 'Используйте не менее 2 символов.';

  @override
  String get authPhoneInvalid =>
      'Введите корректный 10-значный американский номер мобильного.';

  @override
  String get authPasswordRules =>
      'Пароль должен содержать не менее 8 символов, одну заглавную букву, одну строчную букву и одну цифру.';

  @override
  String get authRuleLength => 'Не менее 8 символов';

  @override
  String get authRuleUpper => 'Одна заглавная буква';

  @override
  String get authRuleLower => 'Одна строчная буква';

  @override
  String get authRuleDigit => 'Одна цифра';

  @override
  String get authVerifyTitle => 'Подтвердите контактные данные';

  @override
  String get authVerifySub =>
      'Мы отправим 6-значный код на эл. почту и на мобильный. Введите каждый код, чтобы продолжить.';

  @override
  String get authVerifyEmailLabel => 'Эл. почта';

  @override
  String get authVerifySmsLabel => 'Мобильный';

  @override
  String get authVerifySendEmail => 'Отправить код на почту';

  @override
  String get authVerifySendSms => 'Отправить код по SMS';

  @override
  String get authVerifyResend => 'Отправить новый код';

  @override
  String get authVerifyCode => '6-значный код';

  @override
  String get authVerifyConfirm => 'Подтвердить';

  @override
  String get authVerifySent => 'Код отправлен. Он действует 10 минут.';

  @override
  String get authVerifyNotDelivered =>
      'Сейчас не удалось отправить код. Попробуйте через несколько минут.';

  @override
  String get authVerifyWrongCode => 'Код неверный или истёк. Запросите новый.';

  @override
  String get authVerifyDone => 'Подтверждено';

  @override
  String get authVerifyContinue => 'Продолжить';

  @override
  String get authVerifyNeedBoth =>
      'Подтвердите эл. почту и мобильный, чтобы продолжить.';

  @override
  String get authEmailTaken =>
      'Аккаунт с этой почтой уже есть. Войдите в него.';

  @override
  String get authMobileTaken =>
      'Аккаунт с этим номером уже есть. Войдите в него.';

  @override
  String get authCheckFailed =>
      'Сейчас проверить не удалось. Уйдите из поля и попробуйте снова.';

  @override
  String get authRuleMatch => 'Пароли совпадают';

  @override
  String get gsAgreeAccuracyText =>
      'Подтверждаю, что введённые данные о компании верны и что я уполномочен(на) действовать от имени этой организации.';

  @override
  String get gsAgreeCommLink => 'Согласие на электронные коммуникации';

  @override
  String get gsAgreeCommText =>
      'Я согласен(на) получать от Ayanlab e-mail, SMS и уведомления в приложении о моей учётной записи и налоговых декларациях.';

  @override
  String get gsAgreeEsignLink => 'Согласие на электронную подпись';

  @override
  String get gsAgreeEsignText =>
      'Я согласен(на) получать и подписывать документы в электронном виде, как описано в Согласии E-Sign.';

  @override
  String get gsAgreementsSub =>
      'Прочитайте каждый документ и отметьте его, чтобы продолжить. Кнопка станет активной, когда отмечены все пять.';

  @override
  String get gsAgreementsTitle => 'Последний шаг';

  @override
  String get gsAgreePrivacyLink => 'Уведомление о конфиденциальности';

  @override
  String get gsAgreePrivacyText =>
      'Я прочитал(а) Уведомление о конфиденциальности и согласен(на) на обработку и передачу моих персональных данных, как описано в нём.';

  @override
  String get gsAgreeTermsLink => 'Условия использования';

  @override
  String get gsAgreeTermsText =>
      'Я прочитал(а) Условия использования и принимаю их.';

  @override
  String get gsBack => 'Назад';

  @override
  String get gsCheckApproval => 'Организация одобрена';

  @override
  String get gsCheckCompany => 'Профиль компании сохранён';

  @override
  String get gsCheckDocuments => 'Обязательные документы загружены';

  @override
  String get gsCheckEmail => 'E-mail подтверждён';

  @override
  String get gsCheckMobile => 'Телефон подтверждён';

  @override
  String get gsCompanySub =>
      'Укажите юридические данные вашего бизнеса так, как они указаны в документах IRS и штата.';

  @override
  String get gsCompanyTitle => 'Информация о компании';

  @override
  String get gsContinue => 'Продолжить';

  @override
  String get gsDocOptional => 'Необязательно';

  @override
  String get gsDocRequired => 'Обязательно';

  @override
  String get gsDocsWebOnly =>
      'Пока документы можно загрузить только в веб-приложении.';

  @override
  String get gsDocumentsNeedCompany => 'Сначала сохраните данные компании.';

  @override
  String get gsDocumentsSub =>
      'Загрузите обязательные документы в веб-приложении, затем отправьте организацию на проверку.';

  @override
  String get gsDocumentsTitle => 'Документы и одобрение';

  @override
  String get gsEinLocked => 'EIN нельзя изменить после одобрения.';

  @override
  String get gsEntityCCorporation => 'C-корпорация';

  @override
  String get gsEntityLLC => 'Общество с ограниченной ответственностью (LLC)';

  @override
  String get gsEntityNonprofit => 'Некоммерческая организация';

  @override
  String get gsEntityPartnership => 'Партнёрство';

  @override
  String get gsEntitySCorporation => 'S-корпорация';

  @override
  String get gsEntitySoleProprietorship => 'Индивидуальное предпринимательство';

  @override
  String get gsErrEin => 'Введите 9-значный EIN, например 12-3456789.';

  @override
  String get gsErrEmail => 'Введите корректный e-mail.';

  @override
  String gsErrLength(int min, int max) {
    return 'Введите от $min до $max символов.';
  }

  @override
  String get gsErrPercent => 'Введите целое число от 1 до 100.';

  @override
  String get gsErrPhone =>
      'Введите корректный 10-значный американский номер телефона.';

  @override
  String get gsErrRequired => 'Это поле обязательно.';

  @override
  String get gsErrUrl => 'Начинается с http:// или https://';

  @override
  String get gsErrZip => 'Введите 5-значный почтовый индекс или ZIP+4.';

  @override
  String get gsFAddress1 => 'Улица';

  @override
  String get gsFAddress2 => 'Офис / квартира (необязательно)';

  @override
  String get gsFBusinessEmail => 'Рабочий e-mail (необязательно)';

  @override
  String get gsFCity => 'Город';

  @override
  String get gsFDba => 'DBA / торговое название (необязательно)';

  @override
  String get gsFEin => 'EIN (идентификационный номер работодателя)';

  @override
  String get gsFEntityType => 'Тип организации';

  @override
  String get gsFIndustry => 'Сфера деятельности (необязательно)';

  @override
  String get gsFLegalName => 'Юридическое название';

  @override
  String get gsFOwnerName => 'Полное имя';

  @override
  String get gsFOwnerPercent => 'Доля владения, %';

  @override
  String get gsFOwnerTitle =>
      'Должность (например Owner, CEO или Managing Member)';

  @override
  String get gsFPhone => 'Рабочий телефон (США)';

  @override
  String get gsFState => 'Штат';

  @override
  String get gsFStateFormed => 'Штат регистрации';

  @override
  String get gsFWebsite => 'Сайт (необязательно)';

  @override
  String get gsFZip => 'Почтовый индекс';

  @override
  String get gsHomeOpening =>
      'Всё одобрено. Рабочая область откроется при следующем запуске приложения.';

  @override
  String get gsHomeSub =>
      'Выполните эти шаги. Остальные разделы откроются, когда все будут готовы.';

  @override
  String gsHomeTitle(String name) {
    return 'Добро пожаловать, $name';
  }

  @override
  String get gsHomeWaiting =>
      'Ваша организация ожидает одобрения. Доступ появится сразу после одобрения.';

  @override
  String get gsLockedHint =>
      'Откроется, когда e-mail, телефон и компания будут подтверждены и одобрены';

  @override
  String get gsNavCompany => 'Компания';

  @override
  String get gsNavDocuments => 'Документы и одобрение';

  @override
  String get gsNavHome => 'Начало работы';

  @override
  String get gsNavProfile => 'Профиль';

  @override
  String get gsNavVerifyEmail => 'Подтвердить e-mail';

  @override
  String get gsNavVerifyMobile => 'Подтвердить телефон';

  @override
  String get gsNo => 'Нет';

  @override
  String get gsOpen => 'Открыть';

  @override
  String get gsProfileName => 'Имя';

  @override
  String get gsProfileOrg => 'Организация';

  @override
  String get gsProfileSub =>
      'Данные вашей учётной записи и статус подтверждения.';

  @override
  String get gsProfileTitle => 'Профиль';

  @override
  String gsReviewStatus(String status) {
    return 'Статус проверки: $status';
  }

  @override
  String get gsSaveContinue => 'Сохранить и продолжить';

  @override
  String get gsSectionAddress => 'Адрес бизнеса';

  @override
  String get gsSectionContact => 'Контакты';

  @override
  String get gsSectionOwner => 'Владелец или подписант';

  @override
  String get gsStepAgreements => '3. Соглашения';

  @override
  String get gsStepCompany => '2. Компания';

  @override
  String get gsSubmitReview => 'Отправить на проверку';

  @override
  String get gsVerifyEmailLabel => 'E-mail';

  @override
  String get gsVerifyEmailSub =>
      'Введите 6-значный код, отправленный на ваш e-mail.';

  @override
  String get gsVerifyMobileLabel => 'Телефон';

  @override
  String get gsVerifyMobileSub =>
      'Введите 6-значный код, отправленный на ваш телефон.';

  @override
  String get gsYes => 'Да';

  @override
  String get authEmailLabel => 'E-mail';

  @override
  String get gsStepOrg => '1. Организация';

  @override
  String get gsOrgTitle => 'Выберите организацию';

  @override
  String get gsOrgSub =>
      'Присоединитесь к компании, которая уже использует Ayanlab, или создайте новую организацию. Для присоединения нужно одобрение администратора.';

  @override
  String get gsOrgJoinTitle => 'Присоединиться к существующей организации';

  @override
  String get gsOrgSearchHint => 'Название или код организации';

  @override
  String get gsOrgSearch => 'Поиск';

  @override
  String get gsOrgNone =>
      'Ни одна одобренная организация не подходит под ваш запрос.';

  @override
  String get gsOrgRequest => 'Запросить присоединение';

  @override
  String get gsOrgCreateTitle => 'Создать новую организацию';

  @override
  String get gsOrgCreateSub =>
      'Вы станете администратором организации. Затем укажете данные компании.';

  @override
  String get gsOrgCreateButton => 'Создать организацию';

  @override
  String gsJoinedPending(String name) {
    return 'Ваш запрос на присоединение к $name отправлен. Доступ откроется, когда администратор его одобрит.';
  }

  @override
  String get gsCompanyJoinedNote =>
      'Только администратор вашей организации может изменять её данные компании.';

  @override
  String get gsCompanyEditSub =>
      'Обновите юридические данные вашего бизнеса. Изменения проверяются по правилам платформы.';

  @override
  String get gsSaveChanges => 'Сохранить изменения';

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
