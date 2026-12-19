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
}
