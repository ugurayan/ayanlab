// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'Ayanlab会計';

  @override
  String get appTagline => '米国中小企業向け売上税';

  @override
  String get commonLanguage => '言語';

  @override
  String get commonUnexpectedError => '何か問題が発生しました。もう一度試してください。';

  @override
  String get commonSave => '保存';

  @override
  String get commonCancel => 'キャンセル';

  @override
  String get commonRemove => '削除';

  @override
  String get commonAdd => '追加';

  @override
  String get commonSelect => '選択';

  @override
  String get commonYes => 'はい';

  @override
  String get commonNo => 'いいえ';

  @override
  String get commonNone => '—';

  @override
  String get commonOnFile => 'ファイル上';

  @override
  String get navDashboard => 'ダッシュボード';

  @override
  String get navInvoices => '請求書';

  @override
  String get navCustomers => 'お客様';

  @override
  String get navProducts => '製品';

  @override
  String get navReports => '消費税';

  @override
  String get navSettings => '設定';

  @override
  String get dashboardTitle => 'ダッシュボード';

  @override
  String get dashboardOpenReceivable => '未回収債権';

  @override
  String get dashboardOpenInvoices => '未払いの請求書';

  @override
  String get dashboardTaxCollected => '徴収された税金 (すべての請求書)';

  @override
  String get statusDraft => 'ドラフト';

  @override
  String get statusSent => '送信済み';

  @override
  String get statusPartiallyPaid => '一部支払い済み';

  @override
  String get statusPaid => '有料';

  @override
  String get statusVoid => 'ボイド';

  @override
  String get invoicesTitle => '請求書';

  @override
  String get invoicesNew => '新しい請求書';

  @override
  String get invoicesColNumber => 'いいえ。';

  @override
  String get invoicesColDate => '日付';

  @override
  String get invoicesColState => '州';

  @override
  String get invoicesColStatus => 'ステータス';

  @override
  String get invoicesColTax => '税金';

  @override
  String get invoicesColTotal => '合計';

  @override
  String get invoicesColBalance => 'バランス';

  @override
  String get invoicesEmpty => '請求書はまだありません。';

  @override
  String get invoicesSend => '送信';

  @override
  String get invoicesRecordPayment => '支払いの記録';

  @override
  String get invoicesPaymentAmountPrompt => 'お支払い金額';

  @override
  String get invoiceFormTitle => '新しい請求書';

  @override
  String get invoiceFormCustomer => 'お客様';

  @override
  String get invoiceFormIssueDate => '請求日';

  @override
  String get invoiceFormColProduct => '製品';

  @override
  String get invoiceFormColDescription => '説明';

  @override
  String get invoiceFormColQty => '数量';

  @override
  String get invoiceFormColUnitPrice => '単価';

  @override
  String get invoiceFormColTaxable => '課税対象';

  @override
  String get invoiceFormAddLine => '行を追加';

  @override
  String get invoiceFormRemoveLine => '削除';

  @override
  String get invoiceFormSubtotal => '小計';

  @override
  String get invoiceFormStateTax => '州税';

  @override
  String get invoiceFormLocalTax => '地方税';

  @override
  String get invoiceFormTotal => '合計';

  @override
  String get invoiceFormTaxHint => '税を計算する顧客を選択します。';

  @override
  String get invoiceFormSaveDraft => '下書きとして保存';

  @override
  String get invoiceFormDiscard => '破棄';

  @override
  String get customersTitle => 'お客様';

  @override
  String get customersAdd => '顧客を追加';

  @override
  String get customersFieldName => '名前';

  @override
  String get customersFieldEmail => '電子メール';

  @override
  String get customersFieldShipState => '出荷状態';

  @override
  String get customersFieldShipCity => '発送都市';

  @override
  String get customersFieldShipZip => '郵便番号';

  @override
  String get customersFieldExemption => '免除証明書';

  @override
  String get customersColName => '名前';

  @override
  String get customersColEmail => '電子メール';

  @override
  String get customersColShipState => '出荷状態';

  @override
  String get customersColExempt => '免除';

  @override
  String get productsTitle => '製品';

  @override
  String get productsAdd => '商品を追加';

  @override
  String get productsFieldName => '名前';

  @override
  String get productsFieldUnitPrice => '単価';

  @override
  String get productsFieldTaxable => '課税対象';

  @override
  String get productsColName => '名前';

  @override
  String get productsColUnitPrice => '単価';

  @override
  String get productsColTaxable => '課税対象';

  @override
  String get reportsTitle => '消費税申告書';

  @override
  String get reportsFrom => 'From';

  @override
  String get reportsTo => 'To';

  @override
  String get reportsRun => 'レポートを入手';

  @override
  String get reportsColState => '州';

  @override
  String get reportsColInvoices => '請求書';

  @override
  String get reportsColSales => '販売';

  @override
  String get reportsColStateTax => '州税';

  @override
  String get reportsColLocalTax => '地方税';

  @override
  String get reportsColTotalTax => '合計税額';

  @override
  String get reportsEmpty => 'この期間のデータはありません。';

  @override
  String get settingsTitle => 'ビジネス設定';

  @override
  String get settingsNote => '消費税を徴収する必要がある州を選択してください。';

  @override
  String get settingsFieldName => '会社名';

  @override
  String get settingsFieldState => '出身州 (2文字)';

  @override
  String get settingsFieldNexus => '売上税の州 (カンマ区切り)';

  @override
  String settingsSaved(String name, String nexus, String state) {
    return '保存済み: $name · $state · 消費税の州: $nexus';
  }

  @override
  String get invoiceFormProductOptional => '製品（オプション）';

  @override
  String get invoiceFormSaving => '保存中…';

  @override
  String mobilePaymentRecorded(String amount, String number) {
    return '$number: $amount を集めました';
  }

  @override
  String mobileLoadFailed(String error) {
    return '読み込めませんでした: $error';
  }

  @override
  String mobileInvoiceSubtitle(String date, String state, String tax) {
    return '$date · $state · 税金 $tax';
  }

  @override
  String get dashboardPanelReceivables => '売掛金';

  @override
  String get dashboardPanelTax => '消費税';

  @override
  String get dashboardGaugeCollected => '集めました';

  @override
  String get dashboardGaugeOverdue => 'Overdue';

  @override
  String get dashboardStatUnpaid => '未払い残高';

  @override
  String get dashboardStatOverdue => '延滞残高';

  @override
  String get dashboardStatInvoices => '請求書の発行';

  @override
  String get dashboardStatTax => '発行された請求書に対する税金';

  @override
  String get dashboardPanelCollections => '期待されるコレクション';

  @override
  String get dashboardPanelMonthly => '請求済みと回収済み';

  @override
  String get dashboardPanelTaxStates => '州別の消費税';

  @override
  String get dashboardKpiOverdue => 'Overdue';

  @override
  String get dashboardKpiCollected => '集めました';

  @override
  String get dashboardKpiUnpaid => '未払い';

  @override
  String get dashboardChartWeekTitle => '次の 12 週間、期限までに';

  @override
  String get dashboardChartOverdueBucket => 'Overdue';

  @override
  String get dashboardLegendInvoiced => '請求書発行済み';

  @override
  String get dashboardLegendCollected => '集めました';

  @override
  String get dashboardLegendExpected => '期待値';

  @override
  String get dashboardNoData => 'データはまだありません。';

  @override
  String get dashboardStateUnknown => '状態なし';

  @override
  String get settingsAccountTitle => 'アカウント';

  @override
  String get settingsAccountNote => 'このアカウントのワークスペース プロファイル。サインインはまだ接続されていません。';

  @override
  String get settingsBusinessTitle => '事業内容';

  @override
  String get notificationsTitle => '通知';

  @override
  String get notificationsOpen => '通知を開く';

  @override
  String get notificationsEmpty => '期限を過ぎた請求書はありません。';

  @override
  String notificationsOverdue(String amount, String number) {
    return '$number が期限切れです: $amount 期限が過ぎています';
  }

  @override
  String get navStockGroup => '在庫';

  @override
  String get navWarehouses => '倉庫';

  @override
  String get navTransfers => '転送';

  @override
  String get navDeliveriesOut => '出荷配送';

  @override
  String get navDeliveriesIn => '入荷した荷物';

  @override
  String get navPriceLists => '価格表';

  @override
  String get navMovements => '在庫履歴';

  @override
  String get navStockReport => '株式レポート';

  @override
  String get stockProductsTitle => '製品とサービス';

  @override
  String get stockWarehousesTitle => '倉庫';

  @override
  String get stockTransfersTitle => '倉庫移動';

  @override
  String get stockDeliveriesOutTitle => '納品書の発送';

  @override
  String get stockDeliveriesInTitle => '納品書の到着';

  @override
  String get stockPriceListsTitle => '価格表';

  @override
  String get stockHistoryTitle => '在庫履歴';

  @override
  String get stockReportTitle => '在庫あり';

  @override
  String get stockHistoryEmpty => '在庫の動きはまだありません。';

  @override
  String get stockFieldSku => 'SKU';

  @override
  String get stockFieldBarcode => 'バーコード';

  @override
  String get stockFieldCategory => 'カテゴリー';

  @override
  String get stockFieldUnit => '測定単位';

  @override
  String get stockFieldPurchasePrice => '購入価格';

  @override
  String get stockFieldTrack => '在庫を追跡する';

  @override
  String get stockFieldOpeningStock => 'オープニングストック';

  @override
  String get stockFieldOpeningWarehouse => '在庫倉庫開設';

  @override
  String get stockFieldCritical => '重要在庫レベル';

  @override
  String get stockFieldCriticalAlert => '在庫が少なくなったらアラートを送信';

  @override
  String get stockChooseWarehouse => '倉庫を選択してください';

  @override
  String get stockChooseCustomer => '顧客を選択してください';

  @override
  String get stockChooseProduct => '製品を選択してください';

  @override
  String get stockAddWarehouse => '倉庫を追加する';

  @override
  String get stockFieldWarehouseName => '倉庫名';

  @override
  String get stockFieldAddress => '住所';

  @override
  String get stockFieldState => '州';

  @override
  String get stockFieldFromWarehouse => '倉庫から';

  @override
  String get stockFieldToWarehouse => '倉庫へ';

  @override
  String get stockFieldDeliveredBy => '配送業者';

  @override
  String get stockFieldReceivedBy => '受信者';

  @override
  String get stockFieldIssueDate => '日付';

  @override
  String get stockCreateTransfer => '転送の作成';

  @override
  String get stockFieldShipFrom => '倉庫から発送';

  @override
  String get stockFieldReceiveInto => '倉庫に受け取り';

  @override
  String get stockFieldCustomer => 'お客様';

  @override
  String get stockFieldCounterpartyOut => 'お客様のお名前';

  @override
  String get stockFieldCounterpartyIn => 'サプライヤー名';

  @override
  String get stockFieldTitle => 'タイトル';

  @override
  String get stockFieldShipAddress => '配送先住所';

  @override
  String get stockFieldCity => '都市';

  @override
  String get stockFieldZip => '郵便番号';

  @override
  String get stockFieldDeliveryMethod => '配送方法';

  @override
  String get stockMethodCarrier => 'キャリア';

  @override
  String get stockMethodCourier => '宅配便';

  @override
  String get stockFieldDriver => 'ドライバー名';

  @override
  String get stockFieldVehiclePlate => '車両プレート';

  @override
  String get stockCreateDeliveryOut => '納品書の作成';

  @override
  String get stockCreateDeliveryIn => '納品書の作成';

  @override
  String get stockFieldListName => '価格表名';

  @override
  String get stockFieldScope => '割引が適用されるのは';

  @override
  String get stockScopeAll => '全商品';

  @override
  String get stockScopeCategory => 'カテゴリー';

  @override
  String get stockScopeSelected => '選択された製品';

  @override
  String get stockFieldBulkDiscount => '割引%';

  @override
  String get stockColSelect => '選択';

  @override
  String get stockColDiscount => '割引%';

  @override
  String get stockColNewPrice => '新価格';

  @override
  String get stockCreatePriceList => '価格表の作成';

  @override
  String get stockColProduct => '製品';

  @override
  String get stockColQuantity => '数量';

  @override
  String get stockAddLine => '行を追加';

  @override
  String get stockColNumber => '番号';

  @override
  String get stockColDate => '日付';

  @override
  String get stockColFrom => 'From';

  @override
  String get stockColTo => 'To';

  @override
  String get stockColMovement => '動き';

  @override
  String get stockColWarehouse => '倉庫';

  @override
  String get stockColCounterparty => '顧客/サプライヤー';

  @override
  String get stockColSku => 'SKU';

  @override
  String get stockColProductCode => '製品';

  @override
  String get stockColOnHand => '手元にあります';

  @override
  String get stockColCostValue => 'コスト値';

  @override
  String get stockColSaleValue => '売却額';

  @override
  String get stockColProfit => '潜在的な利益';

  @override
  String get stockTotalSaleValue => '推定売却額';

  @override
  String get stockTotalCostValue => '推定コスト値';

  @override
  String get stockTotalProfit => '潜在的な利益';

  @override
  String get stockUnitEach => 'それぞれ';

  @override
  String get stockUnitBox => 'ボックス';

  @override
  String get stockUnitPair => 'ペア';

  @override
  String get stockUnitPound => 'ポンド';

  @override
  String get stockUnitKilogram => 'キログラム';

  @override
  String get stockUnitLiter => 'リットル';

  @override
  String get stockUnitHour => '時間';

  @override
  String get stockTypeOpening => 'オープニングストック';

  @override
  String get stockTypeDeliveryOut => '出荷';

  @override
  String get stockTypeDeliveryIn => '入荷しました';

  @override
  String get stockTypeTransferOut => '転出';

  @override
  String get stockTypeTransferIn => 'お振込み';

  @override
  String get navCash => '現金と銀行';

  @override
  String get navTemplates => 'テンプレート';

  @override
  String get cashTitle => '現金と銀行';

  @override
  String get cashReportTitle => '現金/銀行報告書';

  @override
  String get cashAccountsTitle => 'アカウント';

  @override
  String get cashPeriodDay => '日';

  @override
  String get cashPeriodWeek => '週';

  @override
  String get cashPeriodMonth => '月';

  @override
  String get cashPeriodYear => '年';

  @override
  String get cashTotalInflow => '現金収入総額';

  @override
  String get cashTotalBalance => '合計残高';

  @override
  String get cashColName => 'アカウント';

  @override
  String get cashColType => 'タイプ';

  @override
  String get cashColInflow => '現金で入金';

  @override
  String get cashColBalance => 'バランス';

  @override
  String get cashReportEmpty => 'まだアカウントがありません。';

  @override
  String get cashTypeCash => '現金';

  @override
  String get cashTypeBank => '銀行';

  @override
  String get cashFieldName => 'アカウント名';

  @override
  String get cashFieldType => 'タイプ';

  @override
  String get cashFieldCurrency => '通貨';

  @override
  String get cashFieldOpeningBalance => '期首残高';

  @override
  String get cashFieldOpeningDate => 'オープン日';

  @override
  String get cashAdd => 'アカウントを保存';

  @override
  String get cashColCurrency => '通貨';

  @override
  String get cashColOpening => '期首残高';

  @override
  String get cashColOpeningDate => 'オープン日';

  @override
  String get cashColActive => 'アクティブ';

  @override
  String get cashDeactivate => '非アクティブ化';

  @override
  String get cashActivate => '有効化';

  @override
  String get cashEmpty => 'まだアカウントがありません。';

  @override
  String get templatesTitle => 'ドキュメントテンプレート';

  @override
  String get templatesTypeInvoice => '請求書のテンプレート';

  @override
  String get templatesTypeQuote => '見積テンプレート';

  @override
  String get templatesFieldName => 'テンプレート名';

  @override
  String get templatesFieldTitle => 'ドキュメントのタイトル';

  @override
  String get templatesFieldHeader => 'ヘッダーノート';

  @override
  String get templatesFieldFooter => 'フッターメモ';

  @override
  String get templatesFieldTaxBreakdown => '税金の内訳を表示';

  @override
  String get templatesFieldDefault => 'デフォルトとして設定';

  @override
  String get templatesAdd => 'テンプレートを保存';

  @override
  String get templatesColName => 'テンプレート';

  @override
  String get templatesColTitle => 'タイトル';

  @override
  String get templatesColFooter => 'フッターメモ';

  @override
  String get templatesColTaxBreakdown => '税金の内訳';

  @override
  String get templatesColDefault => 'デフォルト';

  @override
  String get templatesDefaultBadge => 'デフォルト';

  @override
  String get templatesMakeDefault => 'デフォルトにする';

  @override
  String get templatesEmpty => 'テンプレートはまだありません。';

  @override
  String get navQuotes => '引用';

  @override
  String get quotesTitle => '引用';

  @override
  String get quotesNew => '新しい見積書';

  @override
  String get quotesFormTitle => '新しい見積書';

  @override
  String get quotesEmpty => 'まだ引用はありません。';

  @override
  String get quotesColNumber => '引用';

  @override
  String get quotesColCustomer => 'お客様';

  @override
  String get quotesColDate => '日付';

  @override
  String get quotesColStatus => 'ステータス';

  @override
  String get quotesColTotal => '合計';

  @override
  String get quotesColProduct => '製品';

  @override
  String get quotesColDescription => '説明';

  @override
  String get quotesColQty => '数量';

  @override
  String get quotesColUnitPrice => '単価';

  @override
  String get quotesColTaxable => '課税対象';

  @override
  String get quotesStatusDraft => 'ドラフト';

  @override
  String get quotesStatusSent => '送信済み';

  @override
  String get quotesStatusAccepted => '承認されました';

  @override
  String get quotesStatusRejected => '拒否されました';

  @override
  String get quotesStatusConverted => 'Converted to invoice';

  @override
  String get quotesSend => '送信';

  @override
  String get quotesAccept => '受け入れる';

  @override
  String get quotesReject => '拒否';

  @override
  String get quotesConvert => 'Convert to invoice';

  @override
  String get quotesConvertedNote => '請求書発行済み';

  @override
  String get quotesFieldCustomer => 'お客様';

  @override
  String get quotesFieldTitle => '引用タイトル';

  @override
  String get quotesFieldIssueDate => '発行日';

  @override
  String get quotesFieldValidUntil => 'まで有効';

  @override
  String get quotesFieldConditions => '条件';

  @override
  String get quotesAddLine => '行を追加';

  @override
  String get quotesTotalEstimate => '推定合計額';

  @override
  String get quotesSave => '見積もりを保存';

  @override
  String get quotesConvertedMsg => 'Converted to invoice';

  @override
  String get navSalesReport => '売上報告書';

  @override
  String get navCollectionsReport => 'コレクションレポート';

  @override
  String get navIncomeReport => '収入と支出';

  @override
  String get salesReportTitle => '売上報告書';

  @override
  String get salesReportWithTax => '税込';

  @override
  String get salesReportWithoutTax => '税抜価格';

  @override
  String get salesReportColAmount => 'Amount';

  @override
  String get salesReportEmpty => 'この期間は請求書はありません。';

  @override
  String get salesReportTotal => '合計';

  @override
  String get collectionsTitle => 'コレクションレポート';

  @override
  String get collectionsUnplanned => '計画外';

  @override
  String get collectionsOverdue => 'Overdue';

  @override
  String get collectionsCollected => '期間内に収集';

  @override
  String get collectionsAvgOverdue => '平均期限を過ぎた';

  @override
  String get collectionsDays => '日';

  @override
  String get collectionsColBucket => 'バケツ';

  @override
  String get collectionsColCount => '請求書';

  @override
  String get collectionsColAmount => 'オープンバランス';

  @override
  String get collectionsBucketUnplanned => '計画外 (期日なし)';

  @override
  String get collectionsBucketCurrent => '現在';

  @override
  String get collectionsBucketDays130 => '1～30日延滞';

  @override
  String get collectionsBucketDays3160 => '31–60 日延滞';

  @override
  String get collectionsBucketDays6190 => '61–90 日の延滞';

  @override
  String get collectionsBucketDays91120 => '91–120 日延滞';

  @override
  String get collectionsBucketDays120Plus => '120 日以上延滞';

  @override
  String get incomeReportTitle => '収入と支出の報告書';

  @override
  String get incomeReportIncome => '収入（請求済み）';

  @override
  String get incomeReportCollected => '集めました';

  @override
  String get incomeReportExpenses => '経費';

  @override
  String get incomeReportNoExpenseModule => '経費追跡はまだ利用できないため、経費は含まれていません。';

  @override
  String get navReportsHub => 'レポート';

  @override
  String get navGroupSales => '販売';

  @override
  String get navGroupFinance => '金融';

  @override
  String get navGroupStock => '在庫';

  @override
  String get loginTitle => 'サインイン';

  @override
  String get loginSubtitle => 'Ayanlab プラットフォーム アカウントを使用します。';

  @override
  String get loginEmail => '電子メール';

  @override
  String get loginPassword => 'パスワード';

  @override
  String get loginSubmit => 'サインイン';

  @override
  String get loginSigningIn => 'サインイン中…';

  @override
  String get loginFailed => 'メールアドレスまたはパスワードが無効です。';

  @override
  String get loginLoadingPermissions => 'アクセスを読み込んでいます…';

  @override
  String get navLogout => 'サインアウト';

  @override
  String get authCreateAccount => 'アカウントを作成する';

  @override
  String get authHaveAccount => 'すでにアカウントをお持ちですか?サインイン';

  @override
  String get authForgotPassword => 'パスワードをお忘れですか?';

  @override
  String get authForgotUsername => 'ユーザー名をお忘れですか?';

  @override
  String get authSignupTitle => 'アカウントを作成する';

  @override
  String get authSignupSub => '参加後、管理者がアクセス権を割り当てます。';

  @override
  String get authFirstName => 'ファーストネーム';

  @override
  String get authLastName => '苗字';

  @override
  String get authPhone => '携帯電話（米国）';

  @override
  String get authConfirmPassword => 'パスワードの確認';

  @override
  String get authPasswordShort => '少なくとも 8 文字を使用してください。';

  @override
  String get authPasswordMismatch => 'パスワードが一致しません。';

  @override
  String get authSignupDone => 'アカウントが作成されました。メールをチェックして確認し、サインインします。';

  @override
  String get authForgotTitle => 'パスワードをリセットする';

  @override
  String get authForgotSub =>
      'メールアドレスまたは携帯電話を入力します。アカウントが存在する場合は、リセット リンクが送信されます。';

  @override
  String get authSendLink => 'リセットリンクを送信';

  @override
  String get authSentGeneric =>
      'アカウントが存在する場合は、そのアカウントに指示を送信しました。メール内のリンクを開くか、以下のコードを貼り付けてください。';

  @override
  String get authEmailOrPhone => '電子メールまたは携帯電話';

  @override
  String get authBackToLogin => 'サインインに戻る';

  @override
  String get authResetTitle => '新しいパスワードを選択してください';

  @override
  String get authResetSub => 'メールからコードを貼り付け、新しいパスワードを選択します。';

  @override
  String get authResetToken => 'リセットコード';

  @override
  String get authNewPassword => '新しいパスワード';

  @override
  String get authResetSubmit => '新しいパスワードを設定します';

  @override
  String get authResetDone => 'パスワードが更新されました。新しいパスワードでサインインします。';

  @override
  String get authUsernameTitle => 'ユーザー名をお忘れですか?';

  @override
  String get authUsernameSub =>
      'メールアドレスまたは携帯電話を入力してください。登録されているアドレスにサインイン電子メールを送信します。';

  @override
  String get authUsernameSubmit => 'ユーザー名を送信';

  @override
  String get authUsernameSent => 'アカウントが存在する場合は、そのアカウントにユーザー名を送信します。';

  @override
  String get authPendingAccess =>
      'あなたのアカウントにはまだアクセス権がありません。組織管理者に役割を割り当てるよう依頼してください。';

  @override
  String get customersColCompany => '会社';

  @override
  String get customersColTaxId => 'EIN / SSN';

  @override
  String get customersColCurrency => '通貨';

  @override
  String get quotesConvertUsdOnly => '今のところ換算できるのは米ドル相場のみです';

  @override
  String get quoteFormNamePlaceholder => '例:年間ライセンスの見積もり';

  @override
  String get quoteFormCustomer => 'お客様';

  @override
  String get quoteFormCustomerPlaceholder => '顧客を検索するには少なくとも 3 文字を入力してください';

  @override
  String get quoteFormCustomerHint => '名前、会社、電子メール、または納税者番号で検索します。';

  @override
  String get quoteFormTypeMore => '検索するには少なくとも 3 文字を入力してください。';

  @override
  String get quoteFormNoMatch => '一致する顧客が見つかりませんでした。パネルから新しいものを追加します。';

  @override
  String get quoteFormAddNewCustomer => '新しい顧客を追加';

  @override
  String get quoteFormChangeCustomer => '変更';

  @override
  String get quoteFormTerms => '規約';

  @override
  String get quoteFormTermSameDay => '同日';

  @override
  String quoteFormTermDays(String days) {
    return 'ネット$days';
  }

  @override
  String get quoteFormCurrency => '通貨';

  @override
  String get quoteFormChangeCurrency => '通貨を変更する';

  @override
  String quoteFormExchangeRate(String code) {
    return '為替レート (USD あたり 1 $code)';
  }

  @override
  String get quoteFormNeedRate => 'この通貨の為替レートを入力します。';

  @override
  String get quoteFormConditionsPlaceholder => '有効期限、支払い条件、その他お客様への注意事項。';

  @override
  String get quoteFormColAmount => 'Amount';

  @override
  String get quoteFormSubtotal => '小計';

  @override
  String get quoteFormTaxNote => '消費税（保存時に計算）';

  @override
  String get quoteFormUsdEquivalent => 'USD相当';

  @override
  String get customerDrawerTitle => '顧客情報の追加';

  @override
  String get customerDrawerType => 'タイプ';

  @override
  String get customerDrawerTypeBusiness => 'ビジネス';

  @override
  String get customerDrawerTypeIndividual => '個人';

  @override
  String get customerDrawerTypeBusinessNote =>
      'LLC、法人、パートナーシップ、その他すべての企業が含まれます。';

  @override
  String get customerDrawerTypeIndividualNote => '自分の名前で活動している人。';

  @override
  String get customerDrawerTaxIdEin => 'アイン';

  @override
  String get customerDrawerTaxIdSsn => 'SSN';

  @override
  String get customerDrawerTaxIdInvalid => '9桁を入力してください。';

  @override
  String get customerDrawerCompanyName => '会社名';

  @override
  String get customerDrawerShortName => '表示名';

  @override
  String get customerDrawerFullName => 'フルネーム';

  @override
  String get customerDrawerPhone => '電話';

  @override
  String get customerDrawerEmail => '電子メール';

  @override
  String get customerDrawerAddress => '住所';

  @override
  String get customerDrawerForeignAddress => '住所は米国外です';

  @override
  String get customerDrawerZip => '郵便番号';

  @override
  String get customerDrawerCity => '都市';

  @override
  String get customerDrawerStateCounty => '州、郡';

  @override
  String get customerDrawerState => '州';

  @override
  String get customerDrawerCounty => '郡';

  @override
  String get customerDrawerExemption => '消費税免税証明書';

  @override
  String get customerDrawerCurrency => '通貨';

  @override
  String get customerDrawerRateType => '為替レート';

  @override
  String get customerDrawerRateBuy => '購入する';

  @override
  String get customerDrawerRateSell => '売る';

  @override
  String get customerDrawerOk => 'OK';

  @override
  String get commonLoading => '読み込み中…';

  @override
  String get navTransferApprovals => '譲渡の承認';

  @override
  String get whTitle => '倉庫';

  @override
  String get whAdd => '倉庫を追加する';

  @override
  String get whSearch => '名前または住所で検索';

  @override
  String get whColName => '倉庫';

  @override
  String get whColAddress => '住所';

  @override
  String get whColProducts => '製品';

  @override
  String get whColUnits => '在庫数';

  @override
  String get whColValue => '販売価格（税抜）';

  @override
  String get whEmpty => '倉庫はまだありません。';

  @override
  String get whNoMatch => '検索に一致する倉庫はありません。';

  @override
  String get whDefaultBadge => 'デフォルト';

  @override
  String get whInactiveBadge => '非アクティブ';

  @override
  String get whNewTitle => '新しい倉庫';

  @override
  String get whEditTitle => '倉庫を編集する';

  @override
  String get whEdit => '編集';

  @override
  String get whBack => '戻る';

  @override
  String get whCancel => 'キャンセル';

  @override
  String get whSave => '保存';

  @override
  String get whSectionInfo => '倉庫';

  @override
  String get whFieldName => '正式名称';

  @override
  String get whFieldDisplayName => '表示名';

  @override
  String get whFieldDisplayHint => 'リストで表示されます。正式名を使用する場合は空白のままにします。';

  @override
  String get whSectionAddress => '住所';

  @override
  String get whSearchLabel => 'アドレス検索(Google)';

  @override
  String get whSearchPlaceholder => '住所の入力を開始します…';

  @override
  String get whSearchHint => '少なくとも 3 文字を入力してください。結果を選択して住所フィールドに入力します。';

  @override
  String get whFieldAddress1 => '住所 1 行目';

  @override
  String get whFieldAddress2 => '住所 2 行目';

  @override
  String get whFieldAddress2Hint => '部屋、フロア、スイートなど';

  @override
  String get whFieldCity => '都市';

  @override
  String get whFieldState => '州';

  @override
  String get whFieldZip => '郵便番号';

  @override
  String get whSectionMore => '倉庫詳細';

  @override
  String get whFieldDescription => '説明';

  @override
  String get whFieldDefault => 'デフォルトの倉庫 (トランザクションに倉庫がない場合に使用)';

  @override
  String get whFieldActive => 'アクティブ';

  @override
  String get whAddressHeading => '住所';

  @override
  String get whNoAddress => 'ファイルに住所がありません。';

  @override
  String get whTabProducts => '製品';

  @override
  String get whTabHistory => '在庫履歴';

  @override
  String get whColProduct => '製品名';

  @override
  String get whColOnHand => '在庫数';

  @override
  String get whColCost => '購入（税抜）';

  @override
  String get whColSale => 'セール(税抜)';

  @override
  String get whProductsEmpty => 'この倉庫には商品がありません。';

  @override
  String get whColDate => '日付';

  @override
  String get whColMovement => '動き';

  @override
  String get whColQuantity => '数量';

  @override
  String get whColReference => 'Reference';

  @override
  String get whHistoryEmpty => '在庫の動きはまだありません。';

  @override
  String get trNew => '新規移籍';

  @override
  String get trNewTitle => '新規倉庫移転';

  @override
  String get trEditTitle => '倉庫移管の編集';

  @override
  String get trBack => '戻る';

  @override
  String get trEdit => '編集';

  @override
  String get trPrint => '印刷';

  @override
  String get trSaveNew => '転送を保存する';

  @override
  String get trSaveEdit => '変更を保存';

  @override
  String get trApprovalsTitle => '譲渡の承認';

  @override
  String get trFilterLabel => 'ステータスごとに転送をフィルタリングする';

  @override
  String get trFilterAll => 'すべて';

  @override
  String get trEmpty => 'このフィルターに一致する転送はありません。';

  @override
  String get trColTitle => 'タイトル';

  @override
  String get trColStatus => 'ステータス';

  @override
  String get trFieldTitle => '振込名';

  @override
  String get trFieldIssueDate => '作成日';

  @override
  String get trFieldShipAt => '発送時期';

  @override
  String get trStatusInProgress => '進行中';

  @override
  String get trStatusChangesRequested => '変更リクエスト';

  @override
  String get trStatusApproved => '承認済み';

  @override
  String get trStatusCompleted => 'Completed';

  @override
  String get trStatusRejected => '拒否されました';

  @override
  String get trApprove => '承認';

  @override
  String get trRequestChanges => '変更リクエスト';

  @override
  String get trReject => '拒否';

  @override
  String get trComplete => '出荷済みとしてマーク (完了)';

  @override
  String get trCompleteHint => '承認されました。商品が移動元倉庫から出発したら、転送完了のマークを付けて在庫を更新します。';

  @override
  String get trNoteLabel => 'メモ（変更または拒否の場合に必要）';

  @override
  String get trNoteRequiredChanges => '修正が必要な点を説明します。';

  @override
  String get trNoteRequiredReject => '転送を拒否する理由を入力してください。';

  @override
  String get trLastNote => '最後のメモ';

  @override
  String get trResubmitHint => '転送を編集して保存し、承認のために送り返します。';

  @override
  String get trEventsHeading => '歴史';

  @override
  String get trEventCreated => '作成されました';

  @override
  String get trEventUpdated => '編集済み';

  @override
  String get trEventResubmitted => '承認のために再送信されました';

  @override
  String get trEventApproved => '承認済み';

  @override
  String get trEventChangesRequested => '変更リクエスト';

  @override
  String get trEventRejected => '拒否されました';

  @override
  String get trEventCompleted => '完成（在庫移動）';

  @override
  String get trSlipTitle => '倉庫振込伝票';

  @override
  String get trApprovedBy => '承認日';

  @override
  String get navDeliveryApprovals => '配送承認';

  @override
  String get whFieldCode => '倉庫コード';

  @override
  String get whFieldCodeHint => '短い一意のコード (WH-001 など)。生成するには空のままにしておきます。';

  @override
  String get whFieldType => '倉庫タイプ';

  @override
  String get whFieldContactName => '連絡先';

  @override
  String get whFieldContactPhone => '連絡先電話番号';

  @override
  String get whFieldNegative => '在庫がマイナスになることを許可します（出荷はブロックされません）';

  @override
  String get whNegativeAllowed => 'マイナスストックは許可されています';

  @override
  String get whTypeOwn => '自社倉庫';

  @override
  String get whTypeWarehouseOnly => '倉庫のみ';

  @override
  String get whTypeThirdParty => 'サードパーティ (3PL)';

  @override
  String get whTypeTransit => '輸送/委託';

  @override
  String get dlApprovalsTitle => '納品書の承認';

  @override
  String get dlNewOut => '新しい納品書';

  @override
  String get dlNewIn => '新しい納品書が到着しました';

  @override
  String get dlColDirection => 'Direction';

  @override
  String get dlDirOut => '発信';

  @override
  String get dlDirIn => '着信中';

  @override
  String get dlFormOut => '納品書発送';

  @override
  String get dlFormIn => '納品書到着';

  @override
  String get dlSaveNew => '納品書を保存する';

  @override
  String get dlSaveEdit => '変更を保存';

  @override
  String get dlCompletedHint => '完成しました。株価の動きは記録されています。';

  @override
  String get dlCompleteHintOut => '承認されました。商品が倉庫から出たら、メモに完了のマークを付けて在庫を減らします。';

  @override
  String get dlCompleteHintIn => '承認されました。商品が到着したら、メモに在庫追加完了のマークを付けてください。';

  @override
  String get dlCompleteOut => '出荷済みとしてマーク (完了)';

  @override
  String get dlCompleteIn => '受信済みとしてマーク (完了)';

  @override
  String get dlSlipTitle => '納品書';

  @override
  String get dlSignSender => '送信者';

  @override
  String get dlSignReceiver => '受信者';

  @override
  String get navGroupExpenses => '経費';

  @override
  String get navGroupCash => '現金';

  @override
  String get navStockCount => '在庫数';

  @override
  String get navExpenses => '経費';

  @override
  String get navSuppliers => 'サプライヤー';

  @override
  String get navEmployees => '従業員';

  @override
  String get navExpenseReport => '経費報告書';

  @override
  String get navPaymentReport => '支払いレポート';

  @override
  String get navChecks => '小切手';

  @override
  String get navCashBankReport => '現金と銀行報告書';

  @override
  String get navCashFlow => 'キャッシュフローレポート';

  @override
  String get commonEdit => '編集';

  @override
  String get supTitle => 'サプライヤー';

  @override
  String get supSearch => '名前、会社またはEINを検索';

  @override
  String get supEdit => 'サプライヤーの編集';

  @override
  String get supNew => '新しいサプライヤー';

  @override
  String get supName => '名前';

  @override
  String get supCompanyName => '会社名';

  @override
  String get supType => 'タイプ';

  @override
  String get supTypeBusiness => 'ビジネス';

  @override
  String get supTypeIndividual => '個人';

  @override
  String get supEin => 'アイン';

  @override
  String get supSsn => 'SSN';

  @override
  String get supEmail => '電子メール';

  @override
  String get supPhone => '電話';

  @override
  String get supFax => 'ファックス';

  @override
  String get supAddress => '住所';

  @override
  String get supCity => '都市';

  @override
  String get supState => '州';

  @override
  String get supZip => 'ZIP';

  @override
  String get supRouting => 'ルーティング番号';

  @override
  String get supAccount => '口座番号';

  @override
  String get supCurrency => '通貨';

  @override
  String get supPriceList => '価格表';

  @override
  String get supPriceListBuy => '購入(BUY)';

  @override
  String get supPriceListSell => 'セール（SELL）';

  @override
  String get supOpeningBalance => '期首残高';

  @override
  String get supContacts => '連絡先';

  @override
  String get supContactName => '連絡先名';

  @override
  String get supAddContact => '連絡先を追加';

  @override
  String get supEmpty => 'まだサプライヤーがいません。';

  @override
  String get empTitle => '従業員';

  @override
  String get empEdit => '従業員の編集';

  @override
  String get empNew => '新入社員';

  @override
  String get empFullName => 'フルネーム';

  @override
  String get empEmail => '電子メール';

  @override
  String get empSsn => 'SSN';

  @override
  String get empSsnHint => '下 4 桁のみが保存されます。';

  @override
  String get empRouting => 'ルーティング番号';

  @override
  String get empAccount => '口座番号';

  @override
  String get empCategory => 'カテゴリー';

  @override
  String get empActive => 'アクティブ';

  @override
  String get empInactive => '非アクティブ';

  @override
  String get empEmpty => '従業員はまだいません。';

  @override
  String get expTitle => '経費';

  @override
  String get expNew => '新たな出費';

  @override
  String get expEdit => '経費を編集';

  @override
  String get expFilter => '支払いステータスでフィルタリングする';

  @override
  String get expFilterAll => 'すべて';

  @override
  String get expTitleField => 'タイトル';

  @override
  String get expSupplier => 'サプライヤー';

  @override
  String get expEmployee => '従業員（ポケットマネー）';

  @override
  String get expCategory => 'カテゴリー';

  @override
  String get expTags => 'タグ';

  @override
  String get expDate => '支出日';

  @override
  String get expDueDate => '締切日';

  @override
  String get expTotalWithTax => '合計(税込)';

  @override
  String get expTaxRate => '消費税率%';

  @override
  String expPreview(String subtotal, String tax) {
    return '小計$subtotal・税金$tax';
  }

  @override
  String get expPaymentStatus => '支払い状況';

  @override
  String get expPayAccount => 'アカウントから支払い';

  @override
  String get expPayMethod => '方法';

  @override
  String get expPayDate => '支払い日';

  @override
  String get expPayAmount => 'Amount';

  @override
  String get expRecordPayment => '支払いの記録';

  @override
  String get expNumber => 'いいえ。';

  @override
  String get expPayee => 'サプライヤー/従業員';

  @override
  String get expStatus => 'ステータス';

  @override
  String get expTotal => '合計';

  @override
  String get expOpen => 'オープン金額';

  @override
  String get expSubtotal => '小計';

  @override
  String get expTax => '消費税';

  @override
  String get expPayments => '支払い';

  @override
  String get expNoPayments => 'まだ支払いがありません。';

  @override
  String get expEmpty => 'このビューでは経費はかかりません。';

  @override
  String get expStatusUnpaid => 'お支払いのため';

  @override
  String get expStatusPaid => '有料';

  @override
  String get expStatusEmployeePaid => '従業員が支払い';

  @override
  String get chkTitle => '小切手';

  @override
  String get chkDirection => 'Direction';

  @override
  String get chkDirReceived => '受け取りました';

  @override
  String get chkDirIssued => '発行';

  @override
  String get chkNumber => 'チェックNo.';

  @override
  String get chkBank => '銀行';

  @override
  String get chkFrom => 'から受け取りました';

  @override
  String get chkTo => '発行先';

  @override
  String get chkAmount => 'Amount';

  @override
  String get chkDueDate => '締切日';

  @override
  String get chkAccount => 'アカウント';

  @override
  String get chkAdd => 'チェックを追加';

  @override
  String get chkStatus => 'ステータス';

  @override
  String get chkActions => 'アクション';

  @override
  String get chkClear => 'クリア';

  @override
  String get chkBounce => 'バウンスしました';

  @override
  String get chkChooseAccount => '小切手が振り込まれる現金口座を選択します。';

  @override
  String get chkEmpty => 'このビューにはチェックがありません。';

  @override
  String get chkStatusPending => 'Pending';

  @override
  String get chkStatusCleared => 'クリアしました';

  @override
  String get chkStatusBounced => 'バウンスしました';

  @override
  String get cashMovementsTitle => '手動による現金の移動';

  @override
  String get cashAccount => 'アカウント';

  @override
  String get cashDirection => 'Direction';

  @override
  String get cashDirIn => 'イン';

  @override
  String get cashDirOut => 'アウト';

  @override
  String get cashAmount => 'Amount';

  @override
  String get cashDate => '日付';

  @override
  String get cashDescription => '説明';

  @override
  String get cashAddMovement => '動きを追加する';

  @override
  String get cashNoMovements => 'このアカウントには動きはありません。';

  @override
  String get rptExpenseTitle => '経費報告書';

  @override
  String get rptPaymentTitle => '支払いレポート';

  @override
  String get rptCashBankTitle => '現金と銀行報告書';

  @override
  String get rptCashFlowTitle => 'キャッシュフロー予測';

  @override
  String get rptCashFlowMode => '予測期間';

  @override
  String get rptCategory => 'カテゴリー';

  @override
  String get rptCount => 'カウント';

  @override
  String get rptPaid => '有料';

  @override
  String get rptOpen => 'Open';

  @override
  String get rptTotal => '合計';

  @override
  String get rptTotalPaid => '支払総額';

  @override
  String get rptMethod => '方法';

  @override
  String get rptInflow => '流入';

  @override
  String get rptOutflow => '流出';

  @override
  String get rptNet => 'ネット\n相場通貨1単位あたり⟦4⟧USD';

  @override
  String get rptEmpty => 'この期間のデータはありません。';

  @override
  String get rptTodayBalance => '今日の残高';

  @override
  String get rptOverdueReceipts => '期限を過ぎた領収書';

  @override
  String get rptOverduePayments => '支払い期限を過ぎた場合';

  @override
  String get rptTwelveWeeks => '12週間';

  @override
  String get rptTwelveMonths => '12ヶ月';

  @override
  String get rptPeriod => '期間';

  @override
  String get rptReceipts => '領収書';

  @override
  String get rptPayments => '支払い';

  @override
  String get rptClosing => '期末残高';

  @override
  String get scTitle => '在庫数';

  @override
  String get scWarehouse => '倉庫';

  @override
  String get scNote => 'カウントノート（オプション）';

  @override
  String get scSave => '保存回数';

  @override
  String get scSystem => 'システム数量';

  @override
  String get scCounted => 'カウント数量';

  @override
  String get scDifference => '違い';

  @override
  String get scEmpty => '追跡された商品はありません。';

  @override
  String scSaved(String lines, String net) {
    return '保存されたカウント: $lines 調整されたライン、純変化 $net。';
  }

  @override
  String get pdOpen => '詳細';

  @override
  String get pdTabStock => '在庫履歴';

  @override
  String get pdTabPrices => '価格履歴';

  @override
  String get pdTabSales => '販売';

  @override
  String get pdTabPurchases => '購入数';

  @override
  String get pdWhen => '日付';

  @override
  String get pdWarehouse => '倉庫';

  @override
  String get pdType => 'タイプ';

  @override
  String get pdQuantity => '数量';

  @override
  String get pdReference => 'Reference';

  @override
  String get pdBy => 'により';

  @override
  String get pdInvoice => '請求書';

  @override
  String get pdUnitPrice => '単価';

  @override
  String get pdAmount => 'Amount';

  @override
  String get pdDeliveryNote => '納品書';

  @override
  String get pdCounterparty => 'カウンターパーティー';

  @override
  String get pdEmpty => 'まだ履歴がありません。';

  @override
  String get quoteFormUsdPerUnit => 'USD';

  @override
  String get authEmailInvalid => '有効なメールアドレスを入力してください（例: name@example.com）。';

  @override
  String get authNameShort => '2文字以上で入力してください。';

  @override
  String get authPhoneInvalid => '10桁の有効な米国の携帯電話番号を入力してください。';

  @override
  String get authPasswordRules => 'パスワードは8文字以上で、英大文字・英小文字・数字をそれぞれ1つ以上含めてください。';

  @override
  String get authRuleLength => '8文字以上';

  @override
  String get authRuleUpper => '英大文字を1つ';

  @override
  String get authRuleLower => '英小文字を1つ';

  @override
  String get authRuleDigit => '数字を1つ';

  @override
  String get authVerifyTitle => '連絡先を確認してください';

  @override
  String get authVerifySub => 'メールアドレスと携帯電話に6桁のコードを送信します。各コードを入力して続けてください。';

  @override
  String get authVerifyEmailLabel => 'メール';

  @override
  String get authVerifySmsLabel => '携帯電話';

  @override
  String get authVerifySendEmail => 'メールでコードを送信';

  @override
  String get authVerifySendSms => 'SMSでコードを送信';

  @override
  String get authVerifyResend => '新しいコードを送信';

  @override
  String get authVerifyCode => '6桁のコード';

  @override
  String get authVerifyConfirm => '確認';

  @override
  String get authVerifySent => 'コードを送信しました。10分間有効です。';

  @override
  String get authVerifyNotDelivered => '現在コードを送信できません。数分後にもう一度お試しください。';

  @override
  String get authVerifyWrongCode => 'コードが正しくないか、期限が切れています。新しいコードを請求してください。';

  @override
  String get authVerifyDone => '確認済み';

  @override
  String get authVerifyContinue => '続ける';

  @override
  String get authVerifyNeedBoth => '続けるにはメールと携帯電話の両方を確認してください。';

  @override
  String get authEmailTaken => 'このメールアドレスのアカウントは既に存在します。ログインしてください。';

  @override
  String get authMobileTaken => 'この番号のアカウントは既に存在します。ログインしてください。';

  @override
  String get authCheckFailed => '現在確認できません。項目から離れてもう一度お試しください。';

  @override
  String get authRuleMatch => 'パスワードが一致しています';

  @override
  String get gsAgreeAccuracyText =>
      '入力した会社情報が正確であり、この組織を代表して行動する権限があることを証明します。';

  @override
  String get gsAgreeCommLink => '電子通信への同意';

  @override
  String get gsAgreeCommText =>
      'アカウントと税務申告に関して、Ayanlab からメール、テキストメッセージ、アプリ内通知を受け取ることに同意します。';

  @override
  String get gsAgreeEsignLink => '電子署名への同意';

  @override
  String get gsAgreeEsignText =>
      'E-Sign 同意書に記載のとおり、記録を電子的に受け取り、電子署名することに同意します。';

  @override
  String get gsAgreementsSub =>
      '各書類を読み、チェックを入れると次に進めます。5 つすべてにチェックを入れるとボタンが有効になります。';

  @override
  String get gsAgreementsTitle => '最後のステップ';

  @override
  String get gsAgreePrivacyLink => 'プライバシー通知';

  @override
  String get gsAgreePrivacyText => 'プライバシー通知を読み、そこに記載のとおり個人情報の取り扱いと共有に同意します。';

  @override
  String get gsAgreeTermsLink => '利用規約';

  @override
  String get gsAgreeTermsText => '利用規約を読み、同意します。';

  @override
  String get gsBack => '戻る';

  @override
  String get gsCheckApproval => '組織が承認されました';

  @override
  String get gsCheckCompany => '会社プロフィールを保存しました';

  @override
  String get gsCheckDocuments => '必要な書類をアップロードしました';

  @override
  String get gsCheckEmail => 'メールを確認しました';

  @override
  String get gsCheckMobile => '携帯電話を確認しました';

  @override
  String get gsCompanySub => 'IRS や州に提出した書類と同じ正式な事業情報を入力してください。';

  @override
  String get gsCompanyTitle => '会社情報';

  @override
  String get gsContinue => '次へ';

  @override
  String get gsDocOptional => '任意';

  @override
  String get gsDocRequired => '必須';

  @override
  String get gsDocsWebOnly => '現在、書類は Web アプリでのみアップロードできます。';

  @override
  String get gsDocumentsNeedCompany => '先に会社情報を保存してください。';

  @override
  String get gsDocumentsSub => '必要な書類は Web アプリでアップロードしてから、組織を審査に提出してください。';

  @override
  String get gsDocumentsTitle => '書類と承認';

  @override
  String get gsEinLocked => '承認後は EIN を変更できません。';

  @override
  String get gsEntityCCorporation => 'C コーポレーション';

  @override
  String get gsEntityLLC => '合同会社（LLC）';

  @override
  String get gsEntityNonprofit => '非営利団体';

  @override
  String get gsEntityPartnership => 'パートナーシップ';

  @override
  String get gsEntitySCorporation => 'S コーポレーション';

  @override
  String get gsEntitySoleProprietorship => '個人事業主';

  @override
  String get gsErrEin => '9 桁の EIN を入力してください（例：12-3456789）。';

  @override
  String get gsErrEmail => '有効なメールアドレスを入力してください。';

  @override
  String gsErrLength(int min, int max) {
    return '$min〜$max 文字で入力してください。';
  }

  @override
  String get gsErrPercent => '1〜100 の整数を入力してください。';

  @override
  String get gsErrPhone => '有効な米国の 10 桁の電話番号を入力してください。';

  @override
  String get gsErrRequired => 'この項目は必須です。';

  @override
  String get gsErrUrl => 'http:// または https:// で始めてください。';

  @override
  String get gsErrZip => '5 桁の郵便番号または ZIP+4 を入力してください。';

  @override
  String get gsFAddress1 => '番地';

  @override
  String get gsFAddress2 => '建物名・部屋番号（任意）';

  @override
  String get gsFBusinessEmail => '事業用メール（任意）';

  @override
  String get gsFCity => '市区町村';

  @override
  String get gsFDba => 'DBA / 屋号（任意）';

  @override
  String get gsFEin => 'EIN（雇用主識別番号）';

  @override
  String get gsFEntityType => '事業形態';

  @override
  String get gsFIndustry => '業種（任意）';

  @override
  String get gsFLegalName => '正式な会社名';

  @override
  String get gsFOwnerName => '氏名';

  @override
  String get gsFOwnerPercent => '持分比率';

  @override
  String get gsFOwnerTitle => '役職（例：Owner、CEO、Managing Member）';

  @override
  String get gsFPhone => '事業用電話番号（米国）';

  @override
  String get gsFState => '州';

  @override
  String get gsFStateFormed => '設立州';

  @override
  String get gsFWebsite => 'ウェブサイト（任意）';

  @override
  String get gsFZip => '郵便番号';

  @override
  String get gsHomeOpening => 'すべて承認されました。次回アプリを開くとワークスペースが開きます。';

  @override
  String get gsHomeSub => 'これらの手順を完了してください。すべて完了すると他の画面が開きます。';

  @override
  String gsHomeTitle(String name) {
    return 'ようこそ、$nameさん';
  }

  @override
  String get gsHomeWaiting => '組織の承認をお待ちください。承認されるとアクセスできます。';

  @override
  String get gsLockedHint => 'メール・携帯電話・会社の確認と承認が完了すると開きます';

  @override
  String get gsNavCompany => '会社';

  @override
  String get gsNavDocuments => '書類と承認';

  @override
  String get gsNavHome => 'はじめに';

  @override
  String get gsNavProfile => 'プロフィール';

  @override
  String get gsNavVerifyEmail => 'メール認証';

  @override
  String get gsNavVerifyMobile => '携帯電話認証';

  @override
  String get gsNo => 'いいえ';

  @override
  String get gsOpen => '開く';

  @override
  String get gsProfileName => '名前';

  @override
  String get gsProfileOrg => '組織';

  @override
  String get gsProfileSub => 'アカウントの詳細と確認状況です。';

  @override
  String get gsProfileTitle => 'プロフィール';

  @override
  String gsReviewStatus(String status) {
    return '審査状況: $status';
  }

  @override
  String get gsSaveContinue => '保存して次へ';

  @override
  String get gsSectionAddress => '事業所の住所';

  @override
  String get gsSectionContact => '連絡先';

  @override
  String get gsSectionOwner => 'オーナーまたは署名者';

  @override
  String get gsStepAgreements => '3. 同意事項';

  @override
  String get gsStepCompany => '2. 会社';

  @override
  String get gsSubmitReview => '審査に提出';

  @override
  String get gsVerifyEmailLabel => 'メール';

  @override
  String get gsVerifyEmailSub => 'メールに送信した6桁のコードを入力してください。';

  @override
  String get gsVerifyMobileLabel => '携帯電話';

  @override
  String get gsVerifyMobileSub => '携帯電話に送信した6桁のコードを入力してください。';

  @override
  String get gsYes => 'はい';

  @override
  String get authEmailLabel => 'メール';

  @override
  String get gsStepOrg => '1. 組織';

  @override
  String get gsOrgTitle => '組織を選択';

  @override
  String get gsOrgSub => 'Ayanlab を使用している会社に参加するか、新しい組織を作成します。参加には管理者の承認が必要です。';

  @override
  String get gsOrgJoinTitle => '既存の組織に参加';

  @override
  String get gsOrgSearchHint => '組織名またはコード';

  @override
  String get gsOrgSearch => '検索';

  @override
  String get gsOrgNone => '検索条件に一致する承認済みの組織はありません。';

  @override
  String get gsOrgRequest => '参加をリクエスト';

  @override
  String get gsOrgCreateTitle => '新しい組織を作成';

  @override
  String get gsOrgCreateSub => 'あなたは組織の管理者になります。次に会社の詳細を入力します。';

  @override
  String get gsOrgCreateButton => '組織を作成';

  @override
  String gsJoinedPending(String name) {
    return '$name への参加リクエストを送信しました。管理者が承認するとアクセスできます。';
  }

  @override
  String get gsCompanyJoinedNote => '組織の会社情報を編集できるのは、その組織の管理者だけです。';

  @override
  String get gsCompanyEditSub => '法的な事業情報を更新してください。変更はプラットフォームのルールに従って確認されます。';

  @override
  String get gsSaveChanges => '変更を保存';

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
