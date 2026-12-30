// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'Ayanlab 会计';

  @override
  String get appTagline => '美国小型企业的销售税';

  @override
  String get commonLanguage => 'Language';

  @override
  String get commonUnexpectedError => '出了点问题。请再试一次。';

  @override
  String get commonSave => '节省';

  @override
  String get commonCancel => '取消';

  @override
  String get commonRemove => 'Remove';

  @override
  String get commonAdd => '添加';

  @override
  String get commonSelect => 'Select';

  @override
  String get commonYes => '是的';

  @override
  String get commonNo => '没有';

  @override
  String get commonNone => '—';

  @override
  String get commonOnFile => '存档中';

  @override
  String get navDashboard => '仪表板';

  @override
  String get navInvoices => '发票';

  @override
  String get navCustomers => '客户';

  @override
  String get navProducts => '产品展示';

  @override
  String get navReports => '销售税';

  @override
  String get navSettings => '设置';

  @override
  String get dashboardTitle => '仪表板';

  @override
  String get dashboardOpenReceivable => '未清应收账款';

  @override
  String get dashboardOpenInvoices => '未付发票';

  @override
  String get dashboardTaxCollected => '收取的税款（所有发票）';

  @override
  String get statusDraft => '草稿';

  @override
  String get statusSent => 'Sent';

  @override
  String get statusPartiallyPaid => '部分付款';

  @override
  String get statusPaid => '付费';

  @override
  String get statusVoid => '虚空';

  @override
  String get invoicesTitle => '发票';

  @override
  String get invoicesNew => '新发票';

  @override
  String get invoicesColNumber => '没有。';

  @override
  String get invoicesColDate => '日期';

  @override
  String get invoicesColState => '状态';

  @override
  String get invoicesColStatus => '状态';

  @override
  String get invoicesColTax => '税';

  @override
  String get invoicesColTotal => '总计';

  @override
  String get invoicesColBalance => '余额';

  @override
  String get invoicesEmpty => '还没有发票。';

  @override
  String get invoicesSend => 'Send';

  @override
  String get invoicesRecordPayment => '记录付款';

  @override
  String get invoicesPaymentAmountPrompt => '付款金额';

  @override
  String get invoiceFormTitle => '新发票';

  @override
  String get invoiceFormCustomer => '客户';

  @override
  String get invoiceFormIssueDate => '发票日期';

  @override
  String get invoiceFormColProduct => '产品';

  @override
  String get invoiceFormColDescription => '描述';

  @override
  String get invoiceFormColQty => '数量';

  @override
  String get invoiceFormColUnitPrice => '单价';

  @override
  String get invoiceFormColTaxable => '应税';

  @override
  String get invoiceFormAddLine => '添加行';

  @override
  String get invoiceFormRemoveLine => 'Remove';

  @override
  String get invoiceFormSubtotal => '小计';

  @override
  String get invoiceFormStateTax => '国家税';

  @override
  String get invoiceFormLocalTax => '地方税';

  @override
  String get invoiceFormTotal => '总计';

  @override
  String get invoiceFormTaxHint => '选择要计算税费的客户。';

  @override
  String get invoiceFormSaveDraft => '另存为草稿';

  @override
  String get invoiceFormDiscard => '丢弃';

  @override
  String get customersTitle => '客户';

  @override
  String get customersAdd => '添加客户';

  @override
  String get customersFieldName => '姓名';

  @override
  String get customersFieldEmail => '电子邮件';

  @override
  String get customersFieldShipState => '出货状态';

  @override
  String get customersFieldShipCity => '发货城市';

  @override
  String get customersFieldShipZip => '邮政编码';

  @override
  String get customersFieldExemption => '豁免证明';

  @override
  String get customersColName => '姓名';

  @override
  String get customersColEmail => '电子邮件';

  @override
  String get customersColShipState => '出货状态';

  @override
  String get customersColExempt => '豁免';

  @override
  String get productsTitle => '产品展示';

  @override
  String get productsAdd => '添加产品';

  @override
  String get productsFieldName => '姓名';

  @override
  String get productsFieldUnitPrice => '单价';

  @override
  String get productsFieldTaxable => '应税';

  @override
  String get productsColName => '姓名';

  @override
  String get productsColUnitPrice => '单价';

  @override
  String get productsColTaxable => '应税';

  @override
  String get reportsTitle => '销售税报告';

  @override
  String get reportsFrom => 'From';

  @override
  String get reportsTo => 'To';

  @override
  String get reportsRun => '获取报告';

  @override
  String get reportsColState => '状态';

  @override
  String get reportsColInvoices => '发票';

  @override
  String get reportsColSales => 'Sales';

  @override
  String get reportsColStateTax => '国家税';

  @override
  String get reportsColLocalTax => '地方税';

  @override
  String get reportsColTotalTax => '总税金';

  @override
  String get reportsEmpty => '此期间没有数据。';

  @override
  String get settingsTitle => '业务设置';

  @override
  String get settingsNote => '选择您必须征收销售税的州。';

  @override
  String get settingsFieldName => '企业名称';

  @override
  String get settingsFieldState => '家乡（2个字母）';

  @override
  String get settingsFieldNexus => '销售税州（逗号分隔）';

  @override
  String settingsSaved(String name, String nexus, String state) {
    return '已保存：$name·$state·销售税州：$nexus';
  }

  @override
  String get invoiceFormProductOptional => '产品（可选）';

  @override
  String get invoiceFormSaving => '保存...';

  @override
  String mobilePaymentRecorded(String amount, String number) {
    return '$number：已收集$amount';
  }

  @override
  String mobileLoadFailed(String error) {
    return '无法加载：$error';
  }

  @override
  String mobileInvoiceSubtitle(String date, String state, String tax) {
    return '$date·$state·税$tax';
  }

  @override
  String get dashboardPanelReceivables => '应收账款';

  @override
  String get dashboardPanelTax => '销售税';

  @override
  String get dashboardGaugeCollected => '已收藏';

  @override
  String get dashboardGaugeOverdue => 'Overdue';

  @override
  String get dashboardStatUnpaid => '未付余额';

  @override
  String get dashboardStatOverdue => '逾期余额';

  @override
  String get dashboardStatInvoices => '已开具发票';

  @override
  String get dashboardStatTax => '开具发票的税金';

  @override
  String get dashboardPanelCollections => '预期收藏';

  @override
  String get dashboardPanelMonthly => '已开票与已收款';

  @override
  String get dashboardPanelTaxStates => '各州的销售税';

  @override
  String get dashboardKpiOverdue => 'Overdue';

  @override
  String get dashboardKpiCollected => '已收藏';

  @override
  String get dashboardKpiUnpaid => '未付款';

  @override
  String get dashboardChartWeekTitle => '未来 12 周，截止日期前';

  @override
  String get dashboardChartOverdueBucket => 'Overdue';

  @override
  String get dashboardLegendInvoiced => '已开发票';

  @override
  String get dashboardLegendCollected => '已收藏';

  @override
  String get dashboardLegendExpected => '预计';

  @override
  String get dashboardNoData => '还没有数据。';

  @override
  String get dashboardStateUnknown => '无状态';

  @override
  String get settingsAccountTitle => '帐户';

  @override
  String get settingsAccountNote => '此帐户的工作区配置文件。登录尚未连接。';

  @override
  String get settingsBusinessTitle => '业务详情';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsOpen => '打开通知';

  @override
  String get notificationsEmpty => '无逾期发票。';

  @override
  String notificationsOverdue(String amount, String number) {
    return '$number 逾期： $amount 到期';
  }

  @override
  String get navStockGroup => '库存';

  @override
  String get navWarehouses => '仓库';

  @override
  String get navTransfers => '接送';

  @override
  String get navDeliveriesOut => '发货';

  @override
  String get navDeliveriesIn => '进货';

  @override
  String get navPriceLists => '价格表';

  @override
  String get navMovements => '股票历史';

  @override
  String get navStockReport => '库存报告';

  @override
  String get stockProductsTitle => '产品与服务';

  @override
  String get stockWarehousesTitle => '仓库';

  @override
  String get stockTransfersTitle => '仓库转运';

  @override
  String get stockDeliveriesOutTitle => '发货单';

  @override
  String get stockDeliveriesInTitle => '收到的送货单';

  @override
  String get stockPriceListsTitle => '价格表';

  @override
  String get stockHistoryTitle => '股票历史';

  @override
  String get stockReportTitle => '现有库存';

  @override
  String get stockHistoryEmpty => '尚无库存变动。';

  @override
  String get stockFieldSku => 'SKU';

  @override
  String get stockFieldBarcode => '条形码';

  @override
  String get stockFieldCategory => 'Category';

  @override
  String get stockFieldUnit => '计量单位';

  @override
  String get stockFieldPurchasePrice => '购买价格';

  @override
  String get stockFieldTrack => '追踪库存';

  @override
  String get stockFieldOpeningStock => '期初库存';

  @override
  String get stockFieldOpeningWarehouse => '开设库存仓库';

  @override
  String get stockFieldCritical => '临界库存水平';

  @override
  String get stockFieldCriticalAlert => '库存不足提醒';

  @override
  String get stockChooseWarehouse => '选择仓库';

  @override
  String get stockChooseCustomer => '选择客户';

  @override
  String get stockChooseProduct => '选择产品';

  @override
  String get stockAddWarehouse => '添加仓库';

  @override
  String get stockFieldWarehouseName => '仓库名称';

  @override
  String get stockFieldAddress => '地址';

  @override
  String get stockFieldState => '状态';

  @override
  String get stockFieldFromWarehouse => '从仓库';

  @override
  String get stockFieldToWarehouse => '至仓库';

  @override
  String get stockFieldDeliveredBy => '交付者';

  @override
  String get stockFieldReceivedBy => '收到';

  @override
  String get stockFieldIssueDate => '日期';

  @override
  String get stockCreateTransfer => '创建转账';

  @override
  String get stockFieldShipFrom => '从仓库发货';

  @override
  String get stockFieldReceiveInto => '入仓';

  @override
  String get stockFieldCustomer => '客户';

  @override
  String get stockFieldCounterpartyOut => '客户姓名';

  @override
  String get stockFieldCounterpartyIn => '供应商名称';

  @override
  String get stockFieldTitle => '标题';

  @override
  String get stockFieldShipAddress => '送货地址';

  @override
  String get stockFieldCity => '城市';

  @override
  String get stockFieldZip => '邮政编码';

  @override
  String get stockFieldDeliveryMethod => '运送方式';

  @override
  String get stockMethodCarrier => '承运人';

  @override
  String get stockMethodCourier => '快递';

  @override
  String get stockFieldDriver => '司机姓名';

  @override
  String get stockFieldVehiclePlate => '车牌';

  @override
  String get stockCreateDeliveryOut => '创建发货单';

  @override
  String get stockCreateDeliveryIn => '创建收货单';

  @override
  String get stockFieldListName => '价目表名称';

  @override
  String get stockFieldScope => '折扣适用于';

  @override
  String get stockScopeAll => '所有产品';

  @override
  String get stockScopeCategory => 'A类';

  @override
  String get stockScopeSelected => '精选产品';

  @override
  String get stockFieldBulkDiscount => '折扣%';

  @override
  String get stockColSelect => 'Select';

  @override
  String get stockColDiscount => '折扣%';

  @override
  String get stockColNewPrice => '新价格';

  @override
  String get stockCreatePriceList => '创建价目表';

  @override
  String get stockColProduct => '产品';

  @override
  String get stockColQuantity => '数量';

  @override
  String get stockAddLine => '添加行';

  @override
  String get stockColNumber => '数量';

  @override
  String get stockColDate => '日期';

  @override
  String get stockColFrom => 'From';

  @override
  String get stockColTo => 'To';

  @override
  String get stockColMovement => '运动';

  @override
  String get stockColWarehouse => '仓库';

  @override
  String get stockColCounterparty => '客户/供应商';

  @override
  String get stockColSku => 'SKU';

  @override
  String get stockColProductCode => '产品';

  @override
  String get stockColOnHand => '手头有';

  @override
  String get stockColCostValue => '成本值';

  @override
  String get stockColSaleValue => '售价';

  @override
  String get stockColProfit => '潜在利润';

  @override
  String get stockTotalSaleValue => '预计销售额';

  @override
  String get stockTotalCostValue => '预计成本值';

  @override
  String get stockTotalProfit => '潜在利润';

  @override
  String get stockUnitEach => '各';

  @override
  String get stockUnitBox => '盒';

  @override
  String get stockUnitPair => '一对';

  @override
  String get stockUnitPound => '英镑';

  @override
  String get stockUnitKilogram => '公斤';

  @override
  String get stockUnitLiter => '升';

  @override
  String get stockUnitHour => '小时';

  @override
  String get stockTypeOpening => '期初库存';

  @override
  String get stockTypeDeliveryOut => '发货';

  @override
  String get stockTypeDeliveryIn => '进货';

  @override
  String get stockTypeTransferOut => '转出';

  @override
  String get stockTypeTransferIn => '转入';

  @override
  String get navCash => '现金和银行';

  @override
  String get navTemplates => '模板';

  @override
  String get cashTitle => '现金和银行';

  @override
  String get cashReportTitle => '现金/银行报告';

  @override
  String get cashAccountsTitle => '账户';

  @override
  String get cashPeriodDay => '天';

  @override
  String get cashPeriodWeek => '周';

  @override
  String get cashPeriodMonth => '月';

  @override
  String get cashPeriodYear => '年';

  @override
  String get cashTotalInflow => '总现金';

  @override
  String get cashTotalBalance => '总余额';

  @override
  String get cashColName => '帐户';

  @override
  String get cashColType => 'Type';

  @override
  String get cashColInflow => '兑现';

  @override
  String get cashColBalance => '余额';

  @override
  String get cashReportEmpty => '还没有账户。';

  @override
  String get cashTypeCash => '现金';

  @override
  String get cashTypeBank => '银行';

  @override
  String get cashFieldName => '账户名';

  @override
  String get cashFieldType => 'Type';

  @override
  String get cashFieldCurrency => 'Currency';

  @override
  String get cashFieldOpeningBalance => '期初余额';

  @override
  String get cashFieldOpeningDate => '开业日期';

  @override
  String get cashAdd => '保存帐户';

  @override
  String get cashColCurrency => 'Currency';

  @override
  String get cashColOpening => '期初余额';

  @override
  String get cashColOpeningDate => '开业日期';

  @override
  String get cashColActive => '积极的';

  @override
  String get cashDeactivate => '停用';

  @override
  String get cashActivate => '激活';

  @override
  String get cashEmpty => '还没有账户。';

  @override
  String get templatesTitle => '文档模板';

  @override
  String get templatesTypeInvoice => '发票模板';

  @override
  String get templatesTypeQuote => '报价模板';

  @override
  String get templatesFieldName => '模板名称';

  @override
  String get templatesFieldTitle => '文档标题';

  @override
  String get templatesFieldHeader => '标题注释';

  @override
  String get templatesFieldFooter => '页脚注';

  @override
  String get templatesFieldTaxBreakdown => '显示税收明细';

  @override
  String get templatesFieldDefault => '设为默认';

  @override
  String get templatesAdd => '保存模板';

  @override
  String get templatesColName => '模板';

  @override
  String get templatesColTitle => '标题';

  @override
  String get templatesColFooter => '页脚注';

  @override
  String get templatesColTaxBreakdown => '税务明细';

  @override
  String get templatesColDefault => '默认';

  @override
  String get templatesDefaultBadge => '默认';

  @override
  String get templatesMakeDefault => '默认';

  @override
  String get templatesEmpty => '还没有模板。';

  @override
  String get navQuotes => '行情';

  @override
  String get quotesTitle => '行情';

  @override
  String get quotesNew => '新报价';

  @override
  String get quotesFormTitle => '新报价';

  @override
  String get quotesEmpty => '还没有报价。';

  @override
  String get quotesColNumber => '报价';

  @override
  String get quotesColCustomer => '客户';

  @override
  String get quotesColDate => '日期';

  @override
  String get quotesColStatus => '状态';

  @override
  String get quotesColTotal => '总计';

  @override
  String get quotesColProduct => '产品';

  @override
  String get quotesColDescription => '描述';

  @override
  String get quotesColQty => '数量';

  @override
  String get quotesColUnitPrice => '单价';

  @override
  String get quotesColTaxable => '应税';

  @override
  String get quotesStatusDraft => '草稿';

  @override
  String get quotesStatusSent => 'Sent';

  @override
  String get quotesStatusAccepted => 'Accepted';

  @override
  String get quotesStatusRejected => 'Rejected';

  @override
  String get quotesStatusConverted => '转换为发票';

  @override
  String get quotesSend => 'Send';

  @override
  String get quotesAccept => 'Accept';

  @override
  String get quotesReject => 'Reject';

  @override
  String get quotesConvert => '转换为发票';

  @override
  String get quotesConvertedNote => '已开发票';

  @override
  String get quotesFieldCustomer => '客户';

  @override
  String get quotesFieldTitle => '引用标题';

  @override
  String get quotesFieldIssueDate => '发行日期';

  @override
  String get quotesFieldValidUntil => '有效期至';

  @override
  String get quotesFieldConditions => '条件';

  @override
  String get quotesAddLine => '添加行';

  @override
  String get quotesTotalEstimate => '预计总数';

  @override
  String get quotesSave => '保存报价';

  @override
  String get quotesConvertedMsg => '转换为发票';

  @override
  String get navSalesReport => '销售报告';

  @override
  String get navCollectionsReport => '收藏报告';

  @override
  String get navIncomeReport => '收入与支出';

  @override
  String get salesReportTitle => '销售报告';

  @override
  String get salesReportWithTax => '含税';

  @override
  String get salesReportWithoutTax => '不含税';

  @override
  String get salesReportColAmount => 'Amount';

  @override
  String get salesReportEmpty => '此期间没有发票。';

  @override
  String get salesReportTotal => '总计';

  @override
  String get collectionsTitle => '收藏报告';

  @override
  String get collectionsUnplanned => '计划外';

  @override
  String get collectionsOverdue => 'Overdue';

  @override
  String get collectionsCollected => '期间收集';

  @override
  String get collectionsAvgOverdue => '平均。逾期的';

  @override
  String get collectionsDays => '天';

  @override
  String get collectionsColBucket => '桶';

  @override
  String get collectionsColCount => '发票';

  @override
  String get collectionsColAmount => '未结余额';

  @override
  String get collectionsBucketUnplanned => '计划外（无截止日期）';

  @override
  String get collectionsBucketCurrent => '当前';

  @override
  String get collectionsBucketDays130 =>
      '逾期1-30天\n逾期 ⟦17⟧31–60 天\n逾期 ⟦18⟧61–90 天\n逾期 ⟦19⟧91–120 天\n逾期⟦20⟧120+天';

  @override
  String get collectionsBucketDays3160 => '逾期 31–60 天';

  @override
  String get collectionsBucketDays6190 => '逾期 61–90 天';

  @override
  String get collectionsBucketDays91120 => '逾期 91–120 天';

  @override
  String get collectionsBucketDays120Plus => '逾期 120 多天';

  @override
  String get incomeReportTitle => '收入与支出报告';

  @override
  String get incomeReportIncome => '收入（已开具发票）';

  @override
  String get incomeReportCollected => '已收藏';

  @override
  String get incomeReportExpenses => '费用';

  @override
  String get incomeReportNoExpenseModule => '费用追踪尚不可用，因此费用不包括在内。';

  @override
  String get navReportsHub => '报告';

  @override
  String get navGroupSales => 'Sales';

  @override
  String get navGroupFinance => '金融';

  @override
  String get navGroupStock => '库存';

  @override
  String get loginTitle => '登入';

  @override
  String get loginSubtitle => '使用您的Ayanlab平台帐户。';

  @override
  String get loginEmail => '电子邮件';

  @override
  String get loginPassword => '密码';

  @override
  String get loginSubmit => '登入';

  @override
  String get loginSigningIn => '正在登录...';

  @override
  String get loginFailed => '电子邮件或密码无效。';

  @override
  String get loginLoadingPermissions => '正在加载您的访问权限...';

  @override
  String get navLogout => '登出';

  @override
  String get authCreateAccount => '创建账户';

  @override
  String get authHaveAccount => '已有账户？登录';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authForgotUsername => '忘记用户名？';

  @override
  String get authSignupTitle => '创建您的帐户';

  @override
  String get authSignupSub => '您的管理员会在您加入后分配您的访问权限。';

  @override
  String get authFirstName => '名';

  @override
  String get authLastName => '姓';

  @override
  String get authPhone => '手机（美国）';

  @override
  String get authConfirmPassword => '确认密码';

  @override
  String get authPasswordShort => '使用至少 8 个字符。';

  @override
  String get authPasswordMismatch => 'Passwords do not match.';

  @override
  String get authSignupDone => '帐户已创建。检查您的电子邮件进行确认，然后登录。';

  @override
  String get authForgotTitle => '重置密码';

  @override
  String get authForgotSub => '输入您的电子邮件或手机。如果帐户存在，我们会发送重置链接。';

  @override
  String get authSendLink => '发送重置链接';

  @override
  String get authSentGeneric => '如果帐户存在，我们会向其发送指令。打开电子邮件中的链接，或粘贴下面的代码。';

  @override
  String get authEmailOrPhone => '电子邮件或手机';

  @override
  String get authBackToLogin => '返回登录';

  @override
  String get authResetTitle => '选择新密码';

  @override
  String get authResetSub => '粘贴电子邮件中的代码并选择新密码。';

  @override
  String get authResetToken => '重置密码';

  @override
  String get authNewPassword => '新密码';

  @override
  String get authResetSubmit => '设置新密码';

  @override
  String get authResetDone => '密码已更新。使用您的新密码登录。';

  @override
  String get authUsernameTitle => '忘记用户名？';

  @override
  String get authUsernameSub => '输入您的电子邮件或手机。我们会将您的登录电子邮件发送到存档的地址。';

  @override
  String get authUsernameSubmit => '发送用户名';

  @override
  String get authUsernameSent => '如果帐户存在，我们会将用户名发送给它。';

  @override
  String get authPendingAccess => '您的帐户还没有访问权限。请您的组织管理员分配角色。';

  @override
  String get customersColCompany => 'Company';

  @override
  String get customersColTaxId => 'EIN / SSN';

  @override
  String get customersColCurrency => 'Currency';

  @override
  String get quotesConvertUsdOnly => '暂时只能转换美元报价';

  @override
  String get quoteFormNamePlaceholder => '例如年度许可报价';

  @override
  String get quoteFormCustomer => '客户';

  @override
  String get quoteFormCustomerPlaceholder => '输入至少3个字母来搜索客户';

  @override
  String get quoteFormCustomerHint => '按姓名、公司、电子邮件或税号搜索。';

  @override
  String get quoteFormTypeMore => '输入至少3个字母进行搜索。';

  @override
  String get quoteFormNoMatch => '未找到匹配的客户。从面板中添加一个新的。';

  @override
  String get quoteFormAddNewCustomer => '添加新客户';

  @override
  String get quoteFormChangeCustomer => '改变';

  @override
  String get quoteFormTerms => '条款';

  @override
  String get quoteFormTermSameDay => '当天';

  @override
  String quoteFormTermDays(String days) {
    return '净$days';
  }

  @override
  String get quoteFormCurrency => 'Currency';

  @override
  String get quoteFormChangeCurrency => '更改货币';

  @override
  String quoteFormExchangeRate(String code) {
    return '汇率（美元每1$code）';
  }

  @override
  String get quoteFormNeedRate => '输入该货币的汇率。';

  @override
  String get quoteFormConditionsPlaceholder => '有效期、付款条件及其他客户须知。';

  @override
  String get quoteFormColAmount => 'Amount';

  @override
  String get quoteFormSubtotal => '小计';

  @override
  String get quoteFormTaxNote => '销售税（节省时计算）';

  @override
  String get quoteFormUsdEquivalent => '美元等值';

  @override
  String get customerDrawerTitle => '添加客户信息';

  @override
  String get customerDrawerType => 'Type';

  @override
  String get customerDrawerTypeBusiness => '商务';

  @override
  String get customerDrawerTypeIndividual => '个人';

  @override
  String get customerDrawerTypeBusinessNote => '包括有限责任公司、公司、合伙企业和所有其他公司。';

  @override
  String get customerDrawerTypeIndividualNote => '以自己名义行事的人。';

  @override
  String get customerDrawerTaxIdEin => 'EIN';

  @override
  String get customerDrawerTaxIdSsn => '社会保障号';

  @override
  String get customerDrawerTaxIdInvalid => '输入9位数字。';

  @override
  String get customerDrawerCompanyName => 'Company name';

  @override
  String get customerDrawerShortName => '显示名称';

  @override
  String get customerDrawerFullName => '全名';

  @override
  String get customerDrawerPhone => '电话';

  @override
  String get customerDrawerEmail => '电子邮件';

  @override
  String get customerDrawerAddress => '地址';

  @override
  String get customerDrawerForeignAddress => '地址在美国境外';

  @override
  String get customerDrawerZip => '邮政编码';

  @override
  String get customerDrawerCity => '城市';

  @override
  String get customerDrawerStateCounty => '州、县';

  @override
  String get customerDrawerState => '状态';

  @override
  String get customerDrawerCounty => '县';

  @override
  String get customerDrawerExemption => '营业税免税证明';

  @override
  String get customerDrawerCurrency => 'Currency';

  @override
  String get customerDrawerRateType => '汇率';

  @override
  String get customerDrawerRateBuy => '购买';

  @override
  String get customerDrawerRateSell => '卖';

  @override
  String get customerDrawerOk => '好的';

  @override
  String get commonLoading => '加载中...';

  @override
  String get navTransferApprovals => '转让批准';

  @override
  String get whTitle => '仓库';

  @override
  String get whAdd => '添加仓库';

  @override
  String get whSearch => '按姓名或地址搜索';

  @override
  String get whColName => '仓库';

  @override
  String get whColAddress => '地址';

  @override
  String get whColProducts => '产品展示';

  @override
  String get whColUnits => '库存单位';

  @override
  String get whColValue => '售价（不含税）';

  @override
  String get whEmpty => '还没有仓库。';

  @override
  String get whNoMatch => '没有符合您搜索条件的仓库。';

  @override
  String get whDefaultBadge => '默认';

  @override
  String get whInactiveBadge => '不活跃';

  @override
  String get whNewTitle => '新仓库';

  @override
  String get whEditTitle => '编辑仓库';

  @override
  String get whEdit => '编辑';

  @override
  String get whBack => '返回';

  @override
  String get whCancel => '取消';

  @override
  String get whSave => '节省';

  @override
  String get whSectionInfo => '仓库';

  @override
  String get whFieldName => '正式名称';

  @override
  String get whFieldDisplayName => '显示名称';

  @override
  String get whFieldDisplayHint => '显示在列表中。留空以使用正式名称。';

  @override
  String get whSectionAddress => '地址';

  @override
  String get whSearchLabel => '搜索地址（Google）';

  @override
  String get whSearchPlaceholder => '开始输入街道地址......';

  @override
  String get whSearchHint => '输入至少 3 个字符。选择一个结果来填充地址字段。';

  @override
  String get whFieldAddress1 => '地址行1';

  @override
  String get whFieldAddress2 => '地址行2';

  @override
  String get whFieldAddress2Hint => '房间、楼层、套房等';

  @override
  String get whFieldCity => '城市';

  @override
  String get whFieldState => '状态';

  @override
  String get whFieldZip => '邮政编码';

  @override
  String get whSectionMore => '仓库详情';

  @override
  String get whFieldDescription => '描述';

  @override
  String get whFieldDefault => '默认仓库（交易无仓库时使用）';

  @override
  String get whFieldActive => '积极的';

  @override
  String get whAddressHeading => '地址';

  @override
  String get whNoAddress => '档案中没有地址。';

  @override
  String get whTabProducts => '产品展示';

  @override
  String get whTabHistory => '股票历史';

  @override
  String get whColProduct => '产品名称';

  @override
  String get whColOnHand => '库存数量';

  @override
  String get whColCost => '购买（不含税）';

  @override
  String get whColSale => '销售（不含税）';

  @override
  String get whProductsEmpty => '该仓库没有产品。';

  @override
  String get whColDate => '日期';

  @override
  String get whColMovement => '运动';

  @override
  String get whColQuantity => '数量';

  @override
  String get whColReference => 'Reference';

  @override
  String get whHistoryEmpty => '尚无库存变动。';

  @override
  String get trNew => '新转账';

  @override
  String get trNewTitle => '新仓调拨';

  @override
  String get trEditTitle => '编辑仓库调拨';

  @override
  String get trBack => '返回';

  @override
  String get trEdit => '编辑';

  @override
  String get trPrint => '打印';

  @override
  String get trSaveNew => '保存转账';

  @override
  String get trSaveEdit => '保存更改';

  @override
  String get trApprovalsTitle => '转让批准';

  @override
  String get trFilterLabel => '按状态过滤传输';

  @override
  String get trFilterAll => '全部';

  @override
  String get trEmpty => '没有传输与此过滤器匹配。';

  @override
  String get trColTitle => '标题';

  @override
  String get trColStatus => '状态';

  @override
  String get trFieldTitle => '转名';

  @override
  String get trFieldIssueDate => '创建于';

  @override
  String get trFieldShipAt => '发货于';

  @override
  String get trStatusInProgress => '进行中';

  @override
  String get trStatusChangesRequested => '要求更改';

  @override
  String get trStatusApproved => '已批准';

  @override
  String get trStatusCompleted => 'Completed';

  @override
  String get trStatusRejected => 'Rejected';

  @override
  String get trApprove => '批准';

  @override
  String get trRequestChanges => '请求更改';

  @override
  String get trReject => 'Reject';

  @override
  String get trComplete => '标记为已发货（已完成）';

  @override
  String get trCompleteHint => '已批准。当货物离开源仓库后，将转移标记为已完成以更新库存。';

  @override
  String get trNoteLabel => '备注（变更或拒绝时必填）';

  @override
  String get trNoteRequiredChanges => '描述需要纠正的地方。';

  @override
  String get trNoteRequiredReject => '给出拒绝转账的理由。';

  @override
  String get trLastNote => '最后一点';

  @override
  String get trResubmitHint => '编辑并保存转账以将其发回以供批准。';

  @override
  String get trEventsHeading => '历史';

  @override
  String get trEventCreated => '已创建';

  @override
  String get trEventUpdated => '已编辑';

  @override
  String get trEventResubmitted => '重新提交审批';

  @override
  String get trEventApproved => '已批准';

  @override
  String get trEventChangesRequested => '要求更改';

  @override
  String get trEventRejected => 'Rejected';

  @override
  String get trEventCompleted => '已完成（库存已移动）';

  @override
  String get trSlipTitle => '仓库调拨单';

  @override
  String get trApprovedBy => '批准日期';

  @override
  String get navDeliveryApprovals => '交货批准';

  @override
  String get whFieldCode => '仓库代码';

  @override
  String get whFieldCodeHint => '简短的唯一代码，例如 WH-001。留空以生成一个。';

  @override
  String get whFieldType => '仓库类型';

  @override
  String get whFieldContactName => '联系人';

  @override
  String get whFieldContactPhone => '联系电话';

  @override
  String get whFieldNegative => '允许库存为负（发货不被阻止）';

  @override
  String get whNegativeAllowed => '允许负库存';

  @override
  String get whTypeOwn => '自有仓库';

  @override
  String get whTypeWarehouseOnly => '仅限仓库';

  @override
  String get whTypeThirdParty => '第三方（3PL）';

  @override
  String get whTypeTransit => '中转/托运';

  @override
  String get dlApprovalsTitle => '交货单审批';

  @override
  String get dlNewOut => '新发货单';

  @override
  String get dlNewIn => '新收到的送货单';

  @override
  String get dlColDirection => 'Direction';

  @override
  String get dlDirOut => '外向';

  @override
  String get dlDirIn => '来电';

  @override
  String get dlFormOut => '发货单';

  @override
  String get dlFormIn => '收货单';

  @override
  String get dlSaveNew => '保存送货单';

  @override
  String get dlSaveEdit => '保存更改';

  @override
  String get dlCompletedHint => '完成。股票变动已被记录。';

  @override
  String get dlCompleteHintOut => '已批准。当货物离开仓库时，将票据标记为已完成以减少库存。';

  @override
  String get dlCompleteHintIn => '已批准。货物到达后，将备注标记为已完成以添加库存。';

  @override
  String get dlCompleteOut => '标记为已发货（已完成）';

  @override
  String get dlCompleteIn => '标记为已收到（已完成）';

  @override
  String get dlSlipTitle => '送货单';

  @override
  String get dlSignSender => '发送者';

  @override
  String get dlSignReceiver => '收到';

  @override
  String get navGroupExpenses => '费用';

  @override
  String get navGroupCash => '现金';

  @override
  String get navStockCount => '库存盘点';

  @override
  String get navExpenses => '费用';

  @override
  String get navSuppliers => '供应商';

  @override
  String get navEmployees => '员工';

  @override
  String get navExpenseReport => '费用报告';

  @override
  String get navPaymentReport => '付款报告';

  @override
  String get navChecks => '检查';

  @override
  String get navCashBankReport => '现金及银行报告';

  @override
  String get navCashFlow => '现金流量报告';

  @override
  String get commonEdit => '编辑';

  @override
  String get supTitle => '供应商';

  @override
  String get supSearch => '搜索姓名、公司或 EIN';

  @override
  String get supEdit => '编辑供应商';

  @override
  String get supNew => '新供应商';

  @override
  String get supName => '姓名';

  @override
  String get supCompanyName => 'Company name';

  @override
  String get supType => 'Type';

  @override
  String get supTypeBusiness => '商务';

  @override
  String get supTypeIndividual => '个人';

  @override
  String get supEin => 'EIN';

  @override
  String get supSsn => '社会保障号';

  @override
  String get supEmail => '电子邮件';

  @override
  String get supPhone => '电话';

  @override
  String get supFax => '传真';

  @override
  String get supAddress => '地址';

  @override
  String get supCity => '城市';

  @override
  String get supState => '状态';

  @override
  String get supZip => '邮编';

  @override
  String get supRouting => 'Routing number';

  @override
  String get supAccount => 'Account number';

  @override
  String get supCurrency => 'Currency';

  @override
  String get supPriceList => '价格表';

  @override
  String get supPriceListBuy => '购买（购买）';

  @override
  String get supPriceListSell => '出售（出售）';

  @override
  String get supOpeningBalance => '期初余额';

  @override
  String get supContacts => '联系人';

  @override
  String get supContactName => '联系人姓名';

  @override
  String get supAddContact => '添加联系人';

  @override
  String get supEmpty => '还没有供应商。';

  @override
  String get empTitle => '员工';

  @override
  String get empEdit => '编辑员工';

  @override
  String get empNew => '新员工';

  @override
  String get empFullName => '全名';

  @override
  String get empEmail => '电子邮件';

  @override
  String get empSsn => '社会保障号';

  @override
  String get empSsnHint => '仅存储最后 4 位数字。';

  @override
  String get empRouting => 'Routing number';

  @override
  String get empAccount => 'Account number';

  @override
  String get empCategory => 'Category';

  @override
  String get empActive => '积极的';

  @override
  String get empInactive => '不活跃';

  @override
  String get empEmpty => '还没有员工。';

  @override
  String get expTitle => '费用';

  @override
  String get expNew => '新开支';

  @override
  String get expEdit => '编辑费用';

  @override
  String get expFilter => '按付款状态过滤';

  @override
  String get expFilterAll => '全部';

  @override
  String get expTitleField => '标题';

  @override
  String get expSupplier => '供应商';

  @override
  String get expEmployee => '员工（自掏腰包）';

  @override
  String get expCategory => 'Category';

  @override
  String get expTags => '标签';

  @override
  String get expDate => '费用日期';

  @override
  String get expDueDate => 'Due date';

  @override
  String get expTotalWithTax => '总计（含税）';

  @override
  String get expTaxRate => '销售税率%';

  @override
  String expPreview(String subtotal, String tax) {
    return '小计 $subtotal · 税费 $tax';
  }

  @override
  String get expPaymentStatus => '付款状态';

  @override
  String get expPayAccount => '从账户支付';

  @override
  String get expPayMethod => '方法';

  @override
  String get expPayDate => '付款日期';

  @override
  String get expPayAmount => 'Amount';

  @override
  String get expRecordPayment => '记录付款';

  @override
  String get expNumber => '没有。';

  @override
  String get expPayee => '供应商/员工';

  @override
  String get expStatus => '状态';

  @override
  String get expTotal => '总计';

  @override
  String get expOpen => '未平仓金额';

  @override
  String get expSubtotal => '小计';

  @override
  String get expTax => '销售税';

  @override
  String get expPayments => 'Payments';

  @override
  String get expNoPayments => '尚未付款。';

  @override
  String get expEmpty => '此视图中没有任何费用。';

  @override
  String get expStatusUnpaid => '付款';

  @override
  String get expStatusPaid => '付费';

  @override
  String get expStatusEmployeePaid => '员工支付';

  @override
  String get chkTitle => '检查';

  @override
  String get chkDirection => 'Direction';

  @override
  String get chkDirReceived => '已收到';

  @override
  String get chkDirIssued => '已发行';

  @override
  String get chkNumber => '检查号码。';

  @override
  String get chkBank => '银行';

  @override
  String get chkFrom => '收到自';

  @override
  String get chkTo => '发给';

  @override
  String get chkAmount => 'Amount';

  @override
  String get chkDueDate => 'Due date';

  @override
  String get chkAccount => '帐户';

  @override
  String get chkAdd => '添加检查';

  @override
  String get chkStatus => '状态';

  @override
  String get chkActions => '行动';

  @override
  String get chkClear => '清除';

  @override
  String get chkBounce => '退回';

  @override
  String get chkChooseAccount => '选择支票清算的现金账户。';

  @override
  String get chkEmpty => '此视图中没有检查。';

  @override
  String get chkStatusPending => 'Pending';

  @override
  String get chkStatusCleared => '已通关';

  @override
  String get chkStatusBounced => '退回';

  @override
  String get cashMovementsTitle => '手动现金移动';

  @override
  String get cashAccount => '帐户';

  @override
  String get cashDirection => 'Direction';

  @override
  String get cashDirIn => '在';

  @override
  String get cashDirOut => '出';

  @override
  String get cashAmount => 'Amount';

  @override
  String get cashDate => '日期';

  @override
  String get cashDescription => '描述';

  @override
  String get cashAddMovement => '添加动作';

  @override
  String get cashNoMovements => '此帐户没有任何变动。';

  @override
  String get rptExpenseTitle => '费用报告';

  @override
  String get rptPaymentTitle => '付款报告';

  @override
  String get rptCashBankTitle => '现金及银行报告';

  @override
  String get rptCashFlowTitle => '现金流预测';

  @override
  String get rptCashFlowMode => '预测期';

  @override
  String get rptCategory => 'Category';

  @override
  String get rptCount => '数';

  @override
  String get rptPaid => '付费';

  @override
  String get rptOpen => 'Open';

  @override
  String get rptTotal => '总计';

  @override
  String get rptTotalPaid => '总付费';

  @override
  String get rptMethod => '方法';

  @override
  String get rptInflow => '流入';

  @override
  String get rptOutflow => '流出';

  @override
  String get rptNet => '网\n每 1 单位报价货币⟦4⟧USD';

  @override
  String get rptEmpty => '此期间没有数据。';

  @override
  String get rptTodayBalance => '今日余额';

  @override
  String get rptOverdueReceipts => '逾期收据';

  @override
  String get rptOverduePayments => '逾期付款';

  @override
  String get rptTwelveWeeks => '12周';

  @override
  String get rptTwelveMonths => '12个月';

  @override
  String get rptPeriod => '期';

  @override
  String get rptReceipts => '收据';

  @override
  String get rptPayments => 'Payments';

  @override
  String get rptClosing => '期末余额';

  @override
  String get scTitle => '库存盘点';

  @override
  String get scWarehouse => '仓库';

  @override
  String get scNote => '计数笔记（可选）';

  @override
  String get scSave => '保存计数';

  @override
  String get scSystem => '系统数量';

  @override
  String get scCounted => '已清点数量';

  @override
  String get scDifference => '区别';

  @override
  String get scEmpty => '没有追踪的产品。';

  @override
  String scSaved(String lines, String net) {
    return '已保存计数：$lines调整行，净变化$net。';
  }

  @override
  String get pdOpen => '细节';

  @override
  String get pdTabStock => '股票历史';

  @override
  String get pdTabPrices => '价格历史';

  @override
  String get pdTabSales => 'Sales';

  @override
  String get pdTabPurchases => '购买';

  @override
  String get pdWhen => '日期';

  @override
  String get pdWarehouse => '仓库';

  @override
  String get pdType => 'Type';

  @override
  String get pdQuantity => '数量';

  @override
  String get pdReference => 'Reference';

  @override
  String get pdBy => '作者';

  @override
  String get pdInvoice => '发票';

  @override
  String get pdUnitPrice => '单价';

  @override
  String get pdAmount => 'Amount';

  @override
  String get pdDeliveryNote => '送货单';

  @override
  String get pdCounterparty => '交易对手';

  @override
  String get pdEmpty => '还没有历史记录。';

  @override
  String get quoteFormUsdPerUnit => '美元';

  @override
  String get authEmailInvalid => '请输入有效的电子邮件地址，例如 name@example.com。';

  @override
  String get authNameShort => '请至少输入 2 个字符。';

  @override
  String get authPhoneInvalid => '请输入有效的 10 位美国手机号码。';

  @override
  String get authPasswordRules => '密码至少 8 个字符，并且包含一个大写字母、一个小写字母和一个数字。';

  @override
  String get authRuleLength => '至少 8 个字符';

  @override
  String get authRuleUpper => '一个大写字母';

  @override
  String get authRuleLower => '一个小写字母';

  @override
  String get authRuleDigit => '一个数字';

  @override
  String get authVerifyTitle => '验证您的联系方式';

  @override
  String get authVerifySub => '我们会向您的邮箱和手机发送 6 位验证码。请输入每个验证码以继续。';

  @override
  String get authVerifyEmailLabel => '邮箱';

  @override
  String get authVerifySmsLabel => '手机';

  @override
  String get authVerifySendEmail => '发送邮件验证码';

  @override
  String get authVerifySendSms => '发送短信验证码';

  @override
  String get authVerifyResend => '重新发送验证码';

  @override
  String get authVerifyCode => '6 位验证码';

  @override
  String get authVerifyConfirm => '验证';

  @override
  String get authVerifySent => '验证码已发送，10 分钟内有效。';

  @override
  String get authVerifyNotDelivered => '暂时无法发送验证码，请几分钟后重试。';

  @override
  String get authVerifyWrongCode => '验证码错误或已过期，请重新获取。';

  @override
  String get authVerifyDone => '已验证';

  @override
  String get authVerifyContinue => '继续';

  @override
  String get authVerifyNeedBoth => '请验证邮箱和手机后继续。';

  @override
  String get authEmailTaken => '该邮箱已注册账户，请直接登录。';

  @override
  String get authMobileTaken => '该手机号已注册账户，请直接登录。';

  @override
  String get authCheckFailed => '暂时无法检查，请离开该输入框后重试。';

  @override
  String get authRuleMatch => '两次密码一致';

  @override
  String get gsAgreeAccuracyText => '我确认所填写的公司信息准确无误，并且我有权代表该机构行事。';

  @override
  String get gsAgreeCommLink => '电子通信同意';

  @override
  String get gsAgreeCommText => '我同意接收 Ayanlab 发送的有关我的账户和税务申报的电子邮件、短信及应用内通知。';

  @override
  String get gsAgreeEsignLink => '电子签名同意';

  @override
  String get gsAgreeEsignText => '我同意按《电子签名同意书》所述以电子方式接收并签署记录。';

  @override
  String get gsAgreementsSub => '请阅读每份文件并勾选以继续。五项全部勾选后按钮才会启用。';

  @override
  String get gsAgreementsTitle => '最后一步';

  @override
  String get gsAgreePrivacyLink => '隐私通知';

  @override
  String get gsAgreePrivacyText => '我已阅读《隐私通知》，同意其中所述的个人信息处理和共享方式。';

  @override
  String get gsAgreeTermsLink => '服务条款';

  @override
  String get gsAgreeTermsText => '我已阅读并接受《服务条款》。';

  @override
  String get gsBack => '返回';

  @override
  String get gsCheckApproval => '机构已获批';

  @override
  String get gsCheckCompany => '公司资料已保存';

  @override
  String get gsCheckDocuments => '必需文件已上传';

  @override
  String get gsCheckEmail => '邮箱已验证';

  @override
  String get gsCheckMobile => '手机已验证';

  @override
  String get gsCompanySub => '请按照 IRS 和州政府文件上的内容填写您的法定企业信息。';

  @override
  String get gsCompanyTitle => '公司信息';

  @override
  String get gsContinue => '继续';

  @override
  String get gsDocOptional => '选填';

  @override
  String get gsDocRequired => '必填';

  @override
  String get gsDocsWebOnly => '目前文件只能在网页应用中上传。';

  @override
  String get gsDocumentsNeedCompany => '请先保存公司信息。';

  @override
  String get gsDocumentsSub => '请在网页应用中上传必需文件，然后提交机构以供审核。';

  @override
  String get gsDocumentsTitle => '文件与审批';

  @override
  String get gsEinLocked => '审批后无法更改 EIN。';

  @override
  String get gsEntityCCorporation => 'C 类公司';

  @override
  String get gsEntityLLC => '有限责任公司 (LLC)';

  @override
  String get gsEntityNonprofit => '非营利组织';

  @override
  String get gsEntityPartnership => '合伙企业';

  @override
  String get gsEntitySCorporation => 'S 类公司';

  @override
  String get gsEntitySoleProprietorship => '个人独资企业';

  @override
  String get gsErrEin => '请输入 9 位 EIN，例如 12-3456789。';

  @override
  String get gsErrEmail => '请输入有效的邮箱地址。';

  @override
  String gsErrLength(int min, int max) {
    return '请输入 $min 至 $max 个字符。';
  }

  @override
  String get gsErrPercent => '请输入 1 至 100 之间的整数。';

  @override
  String get gsErrPhone => '请输入有效的 10 位美国手机号码。';

  @override
  String get gsErrRequired => '此项为必填。';

  @override
  String get gsErrUrl => '请以 http:// 或 https:// 开头。';

  @override
  String get gsErrZip => '请输入 5 位邮政编码或 ZIP+4。';

  @override
  String get gsFAddress1 => '街道地址';

  @override
  String get gsFAddress2 => '房间 / 单元（选填）';

  @override
  String get gsFBusinessEmail => '企业邮箱（选填）';

  @override
  String get gsFCity => '城市';

  @override
  String get gsFDba => 'DBA / 商号（选填）';

  @override
  String get gsFEin => 'EIN（雇主识别号）';

  @override
  String get gsFEntityType => '实体类型';

  @override
  String get gsFIndustry => '行业（选填）';

  @override
  String get gsFLegalName => '企业法定名称';

  @override
  String get gsFOwnerName => '全名';

  @override
  String get gsFOwnerPercent => '持股比例';

  @override
  String get gsFOwnerTitle => '职务（例如 Owner、CEO 或 Managing Member）';

  @override
  String get gsFPhone => '企业电话（美国）';

  @override
  String get gsFState => '州';

  @override
  String get gsFStateFormed => '成立州';

  @override
  String get gsFWebsite => '网站（选填）';

  @override
  String get gsFZip => '邮政编码';

  @override
  String get gsHomeOpening => '所有事项已获批。下次打开应用时将进入工作区。';

  @override
  String get gsHomeSub => '请完成以下步骤。全部完成后将打开其他页面。';

  @override
  String gsHomeTitle(String name) {
    return '欢迎，$name';
  }

  @override
  String get gsHomeWaiting => '您的机构正在等待审批。获批后即可获得访问权限。';

  @override
  String get gsLockedHint => '邮箱、手机和公司验证并获批后将打开';

  @override
  String get gsNavCompany => '公司';

  @override
  String get gsNavDocuments => '文件与审批';

  @override
  String get gsNavHome => '开始使用';

  @override
  String get gsNavProfile => '个人资料';

  @override
  String get gsNavVerifyEmail => '验证邮箱';

  @override
  String get gsNavVerifyMobile => '验证手机';

  @override
  String get gsNo => '否';

  @override
  String get gsOpen => '打开';

  @override
  String get gsProfileName => '姓名';

  @override
  String get gsProfileOrg => '机构';

  @override
  String get gsProfileSub => '您的账户详情和验证状态。';

  @override
  String get gsProfileTitle => '个人资料';

  @override
  String gsReviewStatus(String status) {
    return '审核状态：$status';
  }

  @override
  String get gsSaveContinue => '保存并继续';

  @override
  String get gsSectionAddress => '营业地址';

  @override
  String get gsSectionContact => '联系方式';

  @override
  String get gsSectionOwner => '所有人或签署人';

  @override
  String get gsStepAgreements => '3. 协议';

  @override
  String get gsStepCompany => '2. 公司';

  @override
  String get gsSubmitReview => '提交审核';

  @override
  String get gsVerifyEmailLabel => '邮箱';

  @override
  String get gsVerifyEmailSub => '请输入我们发送到您邮箱的 6 位验证码。';

  @override
  String get gsVerifyMobileLabel => '手机';

  @override
  String get gsVerifyMobileSub => '请输入我们发送到您手机的 6 位验证码。';

  @override
  String get gsYes => '是';

  @override
  String get authEmailLabel => '邮箱';

  @override
  String get gsStepOrg => '1. 机构';

  @override
  String get gsOrgTitle => '选择您的机构';

  @override
  String get gsOrgSub => '加入已在使用 Ayanlab 的公司，或创建新机构。加入需要管理员批准。';

  @override
  String get gsOrgJoinTitle => '加入现有机构';

  @override
  String get gsOrgSearchHint => '机构名称或代码';

  @override
  String get gsOrgSearch => '搜索';

  @override
  String get gsOrgNone => '没有符合您搜索条件的已批准机构。';

  @override
  String get gsOrgRequest => '请求加入';

  @override
  String get gsOrgCreateTitle => '创建新机构';

  @override
  String get gsOrgCreateSub => '您将成为该机构的管理员。接下来您需要填写公司信息。';

  @override
  String get gsOrgCreateButton => '创建机构';

  @override
  String gsJoinedPending(String name) {
    return '您加入 $name 的请求已发送。管理员批准后即可访问。';
  }

  @override
  String get gsCompanyJoinedNote => '只有机构的管理员才能编辑其公司信息。';

  @override
  String get gsCompanyEditSub => '更新您的法定企业信息。更改将按照平台规则进行审核。';

  @override
  String get gsSaveChanges => '保存更改';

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
