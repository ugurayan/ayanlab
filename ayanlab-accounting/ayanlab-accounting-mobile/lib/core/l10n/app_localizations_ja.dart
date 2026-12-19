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
}
