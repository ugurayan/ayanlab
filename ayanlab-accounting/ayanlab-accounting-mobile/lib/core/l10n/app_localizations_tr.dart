// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'Ayanlab Muhasebe';

  @override
  String get appTagline => 'ABD\'\'deki küçük işletmeler için satış vergisi';

  @override
  String get commonLanguage => 'Dil';

  @override
  String get commonUnexpectedError =>
      'Bir şeyler ters gitti. Lütfen tekrar deneyin.';

  @override
  String get commonSave => 'Kaydet';

  @override
  String get commonCancel => 'İptal';

  @override
  String get commonRemove => 'Kaldır';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonSelect => 'Seç';

  @override
  String get commonYes => 'Evet';

  @override
  String get commonNo => 'Hayır';

  @override
  String get commonNone => '—';

  @override
  String get commonOnFile => 'Dosyada';

  @override
  String get navDashboard => 'Kontrol Paneli';

  @override
  String get navInvoices => 'Faturalar';

  @override
  String get navCustomers => 'Müşteriler';

  @override
  String get navProducts => 'Ürünler';

  @override
  String get navReports => 'Satış vergisi';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get dashboardTitle => 'Kontrol Paneli';

  @override
  String get dashboardOpenReceivable => 'Açık alacaklar';

  @override
  String get dashboardOpenInvoices => 'Ödenmemiş faturalar';

  @override
  String get dashboardTaxCollected => 'Toplanan vergi (tüm faturalar)';

  @override
  String get statusDraft => 'Taslak';

  @override
  String get statusSent => 'Gönderildi';

  @override
  String get statusPartiallyPaid => 'Kısmen ödendi';

  @override
  String get statusPaid => 'Ücretli';

  @override
  String get statusVoid => 'Geçersiz';

  @override
  String get invoicesTitle => 'Faturalar';

  @override
  String get invoicesNew => 'Yeni fatura';

  @override
  String get invoicesColNumber => 'Hayır.';

  @override
  String get invoicesColDate => 'Date';

  @override
  String get invoicesColState => 'Devlet';

  @override
  String get invoicesColStatus => 'Durum';

  @override
  String get invoicesColTax => 'Vergi';

  @override
  String get invoicesColTotal => 'Toplam';

  @override
  String get invoicesColBalance => 'Bakiye';

  @override
  String get invoicesEmpty => 'Henüz fatura yok.';

  @override
  String get invoicesSend => 'Gönder';

  @override
  String get invoicesRecordPayment => 'Kayıt ödemesi';

  @override
  String get invoicesPaymentAmountPrompt => 'Ödeme tutarı';

  @override
  String get invoiceFormTitle => 'Yeni fatura';

  @override
  String get invoiceFormCustomer => 'Müşteri';

  @override
  String get invoiceFormIssueDate => 'Fatura tarihi';

  @override
  String get invoiceFormColProduct => 'Ürün';

  @override
  String get invoiceFormColDescription => 'Açıklama';

  @override
  String get invoiceFormColQty => 'Adet';

  @override
  String get invoiceFormColUnitPrice => 'Birim fiyat';

  @override
  String get invoiceFormColTaxable => 'Vergiye tabi';

  @override
  String get invoiceFormAddLine => 'Satır ekle';

  @override
  String get invoiceFormRemoveLine => 'Kaldır';

  @override
  String get invoiceFormSubtotal => 'Ara toplam';

  @override
  String get invoiceFormStateTax => 'Devlet vergisi';

  @override
  String get invoiceFormLocalTax => 'Yerel vergi';

  @override
  String get invoiceFormTotal => 'Toplam';

  @override
  String get invoiceFormTaxHint => 'Vergiyi hesaplayacak müşteriyi seçin.';

  @override
  String get invoiceFormSaveDraft => 'Taslak olarak kaydet';

  @override
  String get invoiceFormDiscard => 'İptal Et';

  @override
  String get customersTitle => 'Müşteriler';

  @override
  String get customersAdd => 'Müşteri ekle';

  @override
  String get customersFieldName => 'İsim';

  @override
  String get customersFieldEmail => 'E-posta';

  @override
  String get customersFieldShipState => 'Nakliye durumu';

  @override
  String get customersFieldShipCity => 'Nakliye şehri';

  @override
  String get customersFieldShipZip => 'Posta kodu';

  @override
  String get customersFieldExemption => 'Muafiyet belgesi';

  @override
  String get customersColName => 'İsim';

  @override
  String get customersColEmail => 'E-posta';

  @override
  String get customersColShipState => 'Nakliye durumu';

  @override
  String get customersColExempt => 'Muaf';

  @override
  String get productsTitle => 'Ürünler';

  @override
  String get productsAdd => 'Ürün ekle';

  @override
  String get productsFieldName => 'İsim';

  @override
  String get productsFieldUnitPrice => 'Birim fiyat';

  @override
  String get productsFieldTaxable => 'Vergiye tabi';

  @override
  String get productsColName => 'İsim';

  @override
  String get productsColUnitPrice => 'Birim fiyat';

  @override
  String get productsColTaxable => 'Vergiye tabi';

  @override
  String get reportsTitle => 'Satış vergisi raporu';

  @override
  String get reportsFrom => 'Gönderen';

  @override
  String get reportsTo => 'Kime';

  @override
  String get reportsRun => 'Rapor al';

  @override
  String get reportsColState => 'Devlet';

  @override
  String get reportsColInvoices => 'Faturalar';

  @override
  String get reportsColSales => 'Satış';

  @override
  String get reportsColStateTax => 'Devlet vergisi';

  @override
  String get reportsColLocalTax => 'Yerel vergi';

  @override
  String get reportsColTotalTax => 'Toplam vergi';

  @override
  String get reportsEmpty => 'Bu döneme ait veri yok.';

  @override
  String get settingsTitle => 'İş ayarları';

  @override
  String get settingsNote =>
      'Satış vergisini tahsil etmeniz gereken eyaletleri seçin.';

  @override
  String get settingsFieldName => 'İşletme adı';

  @override
  String get settingsFieldState => 'Ev durumu (2 harf)';

  @override
  String get settingsFieldNexus =>
      'Satış vergisi eyaletleri (virgülle ayrılmış)';

  @override
  String settingsSaved(String name, String nexus, String state) {
    return 'Kaydedildi: $name · $state · satış vergisi eyaletleri: $nexus';
  }

  @override
  String get invoiceFormProductOptional => 'Ürün (isteğe bağlı)';

  @override
  String get invoiceFormSaving => 'Kaydediliyor…';

  @override
  String mobilePaymentRecorded(String amount, String number) {
    return '$number: $amount toplandı';
  }

  @override
  String mobileLoadFailed(String error) {
    return 'Yüklenemedi: $error';
  }

  @override
  String mobileInvoiceSubtitle(String date, String state, String tax) {
    return '$date · $state · vergi $tax';
  }

  @override
  String get dashboardPanelReceivables => 'Alacaklar';

  @override
  String get dashboardPanelTax => 'Satış vergisi';

  @override
  String get dashboardGaugeCollected => 'Toplanan';

  @override
  String get dashboardGaugeOverdue => 'Vadesi geçmiş';

  @override
  String get dashboardStatUnpaid => 'Ödenmemiş bakiye';

  @override
  String get dashboardStatOverdue => 'Vadesi geçmiş bakiye';

  @override
  String get dashboardStatInvoices => 'Faturalar düzenlendi';

  @override
  String get dashboardStatTax => 'düzenlenen faturalara uygulanan vergi';

  @override
  String get dashboardPanelCollections => 'Beklenen koleksiyonlar';

  @override
  String get dashboardPanelMonthly => 'Faturalanmış ve tahsil edilmiş';

  @override
  String get dashboardPanelTaxStates => 'Eyaletlere göre satış vergisi';

  @override
  String get dashboardKpiOverdue => 'Vadesi geçmiş';

  @override
  String get dashboardKpiCollected => 'Toplanan';

  @override
  String get dashboardKpiUnpaid => 'Ücretsiz';

  @override
  String get dashboardChartWeekTitle => 'Sonraki 12 hafta, vade tarihine göre';

  @override
  String get dashboardChartOverdueBucket => 'Vadesi geçmiş';

  @override
  String get dashboardLegendInvoiced => 'Faturalı';

  @override
  String get dashboardLegendCollected => 'Toplanan';

  @override
  String get dashboardLegendExpected => 'Beklenen';

  @override
  String get dashboardNoData => 'Henüz veri yok.';

  @override
  String get dashboardStateUnknown => 'Devlet yok';

  @override
  String get settingsAccountTitle => 'Hesap';

  @override
  String get settingsAccountNote =>
      'Bu hesap için çalışma alanı profili. Oturum açma henüz bağlanmadı.';

  @override
  String get settingsBusinessTitle => 'İşletme ayrıntıları';

  @override
  String get notificationsTitle => 'Bildirimler';

  @override
  String get notificationsOpen => 'Bildirimleri aç';

  @override
  String get notificationsEmpty => 'Vadesi geçmiş fatura yok.';

  @override
  String notificationsOverdue(String amount, String number) {
    return '$number gecikmiş: $amount vadesi geçmiş';
  }

  @override
  String get navStockGroup => 'Stok';

  @override
  String get navWarehouses => 'Depolar';

  @override
  String get navTransfers => 'Transferler';

  @override
  String get navDeliveriesOut => 'Giden teslimatlar';

  @override
  String get navDeliveriesIn => 'Gelen teslimatlar';

  @override
  String get navPriceLists => 'Fiyat listeleri';

  @override
  String get navMovements => 'Hisse geçmişi';

  @override
  String get navStockReport => 'Hisse senedi raporu';

  @override
  String get stockProductsTitle => 'Ürünler ve hizmetler';

  @override
  String get stockWarehousesTitle => 'Depolar';

  @override
  String get stockTransfersTitle => 'Depo transferleri';

  @override
  String get stockDeliveriesOutTitle => 'Giden teslimat notları';

  @override
  String get stockDeliveriesInTitle => 'Gelen teslimat notları';

  @override
  String get stockPriceListsTitle => 'Fiyat listeleri';

  @override
  String get stockHistoryTitle => 'Hisse geçmişi';

  @override
  String get stockReportTitle => 'Eldeki stok';

  @override
  String get stockHistoryEmpty => 'Henüz stok hareketi yok.';

  @override
  String get stockFieldSku => 'SKU';

  @override
  String get stockFieldBarcode => 'Barkod';

  @override
  String get stockFieldCategory => 'Kategori';

  @override
  String get stockFieldUnit => 'Ölçü birimi';

  @override
  String get stockFieldPurchasePrice => 'Alış fiyatı';

  @override
  String get stockFieldTrack => 'Stok takibi';

  @override
  String get stockFieldOpeningStock => 'Açılış stoku';

  @override
  String get stockFieldOpeningWarehouse => 'Stok deposunun açılması';

  @override
  String get stockFieldCritical => 'Kritik stok seviyesi';

  @override
  String get stockFieldCriticalAlert => 'Stok azaldığında uyarı';

  @override
  String get stockChooseWarehouse => 'Depo seç';

  @override
  String get stockChooseCustomer => 'Müşteri seç';

  @override
  String get stockChooseProduct => 'Ürün seçin';

  @override
  String get stockAddWarehouse => 'Depo ekle';

  @override
  String get stockFieldWarehouseName => 'Depo adı';

  @override
  String get stockFieldAddress => 'Address';

  @override
  String get stockFieldState => 'Devlet';

  @override
  String get stockFieldFromWarehouse => 'Depodan';

  @override
  String get stockFieldToWarehouse => 'Depoya';

  @override
  String get stockFieldDeliveredBy => 'Teslim eden';

  @override
  String get stockFieldReceivedBy => 'Alınan kişi';

  @override
  String get stockFieldIssueDate => 'Date';

  @override
  String get stockCreateTransfer => 'Aktarımı oluştur';

  @override
  String get stockFieldShipFrom => 'Depodan gönderim';

  @override
  String get stockFieldReceiveInto => 'Depoya teslim alma';

  @override
  String get stockFieldCustomer => 'Müşteri';

  @override
  String get stockFieldCounterpartyOut => 'Müşteri adı';

  @override
  String get stockFieldCounterpartyIn => 'Tedarikçi adı';

  @override
  String get stockFieldTitle => 'Başlık';

  @override
  String get stockFieldShipAddress => 'Gönderim adresi';

  @override
  String get stockFieldCity => 'City';

  @override
  String get stockFieldZip => 'Posta kodu';

  @override
  String get stockFieldDeliveryMethod => 'Nakliye yöntemi';

  @override
  String get stockMethodCarrier => 'Taşıyıcı';

  @override
  String get stockMethodCourier => 'Kurye';

  @override
  String get stockFieldDriver => 'Sürücü adı';

  @override
  String get stockFieldVehiclePlate => 'Araç plakası';

  @override
  String get stockCreateDeliveryOut => 'Giden teslimat notu oluştur';

  @override
  String get stockCreateDeliveryIn => 'Gelen irsaliye oluştur';

  @override
  String get stockFieldListName => 'Fiyat listesi adı';

  @override
  String get stockFieldScope => 'İndirim geçerlidir';

  @override
  String get stockScopeAll => 'Tüm ürünler';

  @override
  String get stockScopeCategory => 'Bir kategori';

  @override
  String get stockScopeSelected => 'Seçili ürünler';

  @override
  String get stockFieldBulkDiscount => 'İndirim %\'\'si';

  @override
  String get stockColSelect => 'Seç';

  @override
  String get stockColDiscount => 'İndirim %\'\'si';

  @override
  String get stockColNewPrice => 'Yeni fiyat';

  @override
  String get stockCreatePriceList => 'Fiyat listesi oluştur';

  @override
  String get stockColProduct => 'Ürün';

  @override
  String get stockColQuantity => 'Miktar';

  @override
  String get stockAddLine => 'Satır ekle';

  @override
  String get stockColNumber => 'Sayı';

  @override
  String get stockColDate => 'Date';

  @override
  String get stockColFrom => 'Gönderen';

  @override
  String get stockColTo => 'Kime';

  @override
  String get stockColMovement => 'Hareket';

  @override
  String get stockColWarehouse => 'Depo';

  @override
  String get stockColCounterparty => 'Müşteri / tedarikçi';

  @override
  String get stockColSku => 'SKU';

  @override
  String get stockColProductCode => 'Ürün';

  @override
  String get stockColOnHand => 'Elimizde';

  @override
  String get stockColCostValue => 'Maliyet değeri';

  @override
  String get stockColSaleValue => 'Satış değeri';

  @override
  String get stockColProfit => 'Potansiyel kâr';

  @override
  String get stockTotalSaleValue => 'Tahmini satış değeri';

  @override
  String get stockTotalCostValue => 'Tahmini maliyet değeri';

  @override
  String get stockTotalProfit => 'Potansiyel kâr';

  @override
  String get stockUnitEach => 'Her biri';

  @override
  String get stockUnitBox => 'Kutu';

  @override
  String get stockUnitPair => 'Çift';

  @override
  String get stockUnitPound => 'Pound';

  @override
  String get stockUnitKilogram => 'Kilogram';

  @override
  String get stockUnitLiter => 'Litre';

  @override
  String get stockUnitHour => 'Saat';

  @override
  String get stockTypeOpening => 'Açılış stoku';

  @override
  String get stockTypeDeliveryOut => 'Giden teslimat';

  @override
  String get stockTypeDeliveryIn => 'Gelen teslimat';

  @override
  String get stockTypeTransferOut => 'Dışa aktarma';

  @override
  String get stockTypeTransferIn => 'Transfer';

  @override
  String get navCash => 'Nakit para ve bankalar';

  @override
  String get navTemplates => 'Şablonlar';

  @override
  String get cashTitle => 'Nakit para ve bankalar';

  @override
  String get cashReportTitle => 'Kasa / banka raporu';

  @override
  String get cashAccountsTitle => 'Hesaplar';

  @override
  String get cashPeriodDay => 'Gün';

  @override
  String get cashPeriodWeek => 'Hafta';

  @override
  String get cashPeriodMonth => 'Ay';

  @override
  String get cashPeriodYear => 'Yıl';

  @override
  String get cashTotalInflow => 'Toplam nakit girişi';

  @override
  String get cashTotalBalance => 'Toplam bakiye';

  @override
  String get cashColName => 'Hesap';

  @override
  String get cashColType => 'Tür';

  @override
  String get cashColInflow => 'Nakit Giriş';

  @override
  String get cashColBalance => 'Bakiye';

  @override
  String get cashReportEmpty => 'Henüz hesap yok.';

  @override
  String get cashTypeCash => 'Nakit';

  @override
  String get cashTypeBank => 'Banka';

  @override
  String get cashFieldName => 'Hesap adı';

  @override
  String get cashFieldType => 'Tür';

  @override
  String get cashFieldCurrency => 'Para birimi';

  @override
  String get cashFieldOpeningBalance => 'Açılış bakiyesi';

  @override
  String get cashFieldOpeningDate => 'Açılış tarihi';

  @override
  String get cashAdd => 'Hesabı kaydet';

  @override
  String get cashColCurrency => 'Para birimi';

  @override
  String get cashColOpening => 'Açılış bakiyesi';

  @override
  String get cashColOpeningDate => 'Açılış tarihi';

  @override
  String get cashColActive => 'Aktif';

  @override
  String get cashDeactivate => 'Devre dışı bırak';

  @override
  String get cashActivate => 'Etkinleştir';

  @override
  String get cashEmpty => 'Henüz hesap yok.';

  @override
  String get templatesTitle => 'Belge şablonları';

  @override
  String get templatesTypeInvoice => 'Fatura şablonları';

  @override
  String get templatesTypeQuote => 'Alıntı şablonları';

  @override
  String get templatesFieldName => 'Şablon adı';

  @override
  String get templatesFieldTitle => 'Belge başlığı';

  @override
  String get templatesFieldHeader => 'Başlık notu';

  @override
  String get templatesFieldFooter => 'Altbilgi notu';

  @override
  String get templatesFieldTaxBreakdown => 'Vergi dökümünü göster';

  @override
  String get templatesFieldDefault => 'Varsayılan olarak ayarla';

  @override
  String get templatesAdd => 'Şablonu kaydet';

  @override
  String get templatesColName => 'Şablon';

  @override
  String get templatesColTitle => 'Başlık';

  @override
  String get templatesColFooter => 'Altbilgi notu';

  @override
  String get templatesColTaxBreakdown => 'Vergi dökümü';

  @override
  String get templatesColDefault => 'Varsayılan';

  @override
  String get templatesDefaultBadge => 'Varsayılan';

  @override
  String get templatesMakeDefault => 'Varsayılan yap';

  @override
  String get templatesEmpty => 'Henüz şablon yok.';

  @override
  String get navQuotes => 'Alıntılar';

  @override
  String get quotesTitle => 'Alıntılar';

  @override
  String get quotesNew => 'Yeni fiyat teklifi';

  @override
  String get quotesFormTitle => 'Yeni fiyat teklifi';

  @override
  String get quotesEmpty => 'Henüz alıntı yok.';

  @override
  String get quotesColNumber => 'Alıntı';

  @override
  String get quotesColCustomer => 'Müşteri';

  @override
  String get quotesColDate => 'Date';

  @override
  String get quotesColStatus => 'Durum';

  @override
  String get quotesColTotal => 'Toplam';

  @override
  String get quotesColProduct => 'Ürün';

  @override
  String get quotesColDescription => 'Açıklama';

  @override
  String get quotesColQty => 'Adet';

  @override
  String get quotesColUnitPrice => 'Birim fiyat';

  @override
  String get quotesColTaxable => 'Vergiye tabi';

  @override
  String get quotesStatusDraft => 'Taslak';

  @override
  String get quotesStatusSent => 'Gönderildi';

  @override
  String get quotesStatusAccepted => 'Kabul edildi';

  @override
  String get quotesStatusRejected => 'Reddedildi';

  @override
  String get quotesStatusConverted => 'Faturaya dönüştürüldü';

  @override
  String get quotesSend => 'Gönder';

  @override
  String get quotesAccept => 'Kabul et';

  @override
  String get quotesReject => 'Reddet';

  @override
  String get quotesConvert => 'Faturaya dönüştür';

  @override
  String get quotesConvertedNote => 'Faturalı';

  @override
  String get quotesFieldCustomer => 'Müşteri';

  @override
  String get quotesFieldTitle => 'Alıntı başlığı';

  @override
  String get quotesFieldIssueDate => 'Yayın tarihi';

  @override
  String get quotesFieldValidUntil => 'Geçerlilik tarihi:';

  @override
  String get quotesFieldConditions => 'Koşullar';

  @override
  String get quotesAddLine => 'Satır ekle';

  @override
  String get quotesTotalEstimate => 'Tahmini toplam';

  @override
  String get quotesSave => 'Teklifi kaydet';

  @override
  String get quotesConvertedMsg => 'Faturaya dönüştürüldü';

  @override
  String get navSalesReport => 'Satış raporu';

  @override
  String get navCollectionsReport => 'Tahsilatlar raporu';

  @override
  String get navIncomeReport => 'Gelir ve gider';

  @override
  String get salesReportTitle => 'Satış raporu';

  @override
  String get salesReportWithTax => 'Vergiler dahil';

  @override
  String get salesReportWithoutTax => 'Vergiler hariç';

  @override
  String get salesReportColAmount => 'Tutar';

  @override
  String get salesReportEmpty => 'Bu dönemde fatura yok.';

  @override
  String get salesReportTotal => 'Toplam';

  @override
  String get collectionsTitle => 'Tahsilatlar raporu';

  @override
  String get collectionsUnplanned => 'Planlanmamış';

  @override
  String get collectionsOverdue => 'Vadesi geçmiş';

  @override
  String get collectionsCollected => 'Dönemde toplandı';

  @override
  String get collectionsAvgOverdue => 'Ort. vadesi geçmiş';

  @override
  String get collectionsDays => 'gün';

  @override
  String get collectionsColBucket => 'Kova';

  @override
  String get collectionsColCount => 'Faturalar';

  @override
  String get collectionsColAmount => 'Açık bakiye';

  @override
  String get collectionsBucketUnplanned => 'Planlanmamış (son tarih yok)';

  @override
  String get collectionsBucketCurrent => 'Güncel';

  @override
  String get collectionsBucketDays130 => '1–30 gün gecikmiş';

  @override
  String get collectionsBucketDays3160 => '31–60 gün gecikmiş';

  @override
  String get collectionsBucketDays6190 => '61–90 gün gecikmiş';

  @override
  String get collectionsBucketDays91120 => '91–120 gün gecikmiş';

  @override
  String get collectionsBucketDays120Plus => '120+ gün gecikme';

  @override
  String get incomeReportTitle => 'Gelir ve gider raporu';

  @override
  String get incomeReportIncome => 'Gelir (faturalı)';

  @override
  String get incomeReportCollected => 'Toplanan';

  @override
  String get incomeReportExpenses => 'Giderler';

  @override
  String get incomeReportNoExpenseModule =>
      'Gider takibi henüz yapılamadığından harcamalar dahil edilmemiştir.';

  @override
  String get navReportsHub => 'Raporlar';

  @override
  String get navGroupSales => 'Satış';

  @override
  String get navGroupFinance => 'Finans';

  @override
  String get navGroupStock => 'Stok';

  @override
  String get loginTitle => 'Oturum aç';

  @override
  String get loginSubtitle => 'Ayanlab platform hesabınızı kullanın.';

  @override
  String get loginEmail => 'E-posta';

  @override
  String get loginPassword => 'Şifre';

  @override
  String get loginSubmit => 'Oturum aç';

  @override
  String get loginSigningIn => 'Oturum açılıyor…';

  @override
  String get loginFailed => 'Geçersiz e-posta veya şifre.';

  @override
  String get loginLoadingPermissions => 'Erişiminiz yükleniyor…';

  @override
  String get navLogout => 'Oturumu kapat';

  @override
  String get authCreateAccount => 'Hesap oluştur';

  @override
  String get authHaveAccount => 'Zaten bir hesabınız var mı? Oturum aç';

  @override
  String get authForgotPassword => 'Şifrenizi mi unuttunuz?';

  @override
  String get authForgotUsername => 'Kullanıcı adınızı mı unuttunuz?';

  @override
  String get authSignupTitle => 'Hesabınızı oluşturun';

  @override
  String get authSignupSub =>
      'Yöneticiniz, siz katıldıktan sonra erişiminizi atar.';

  @override
  String get authFirstName => 'Ad';

  @override
  String get authLastName => 'Soyadı';

  @override
  String get authPhone => 'Cep telefonu (ABD)';

  @override
  String get authConfirmPassword => 'Şifreyi onayla';

  @override
  String get authPasswordShort => 'En az 8 karakter kullanın.';

  @override
  String get authPasswordMismatch => 'Şifreler eşleşmiyor.';

  @override
  String get authSignupDone =>
      'Hesap oluşturuldu. Onaylamak için e-postanızı kontrol edin ve ardından oturum açın.';

  @override
  String get authForgotTitle => 'Şifrenizi sıfırlayın';

  @override
  String get authForgotSub =>
      'E-postanızı veya cep telefonunuzu girin. Bir hesap mevcutsa sıfırlama bağlantısı göndeririz.';

  @override
  String get authSendLink => 'Sıfırlama bağlantısını gönder';

  @override
  String get authSentGeneric =>
      'Bir hesap varsa ona talimat gönderdik. E-postanızdaki bağlantıyı açın veya aşağıdaki kodu yapıştırın.';

  @override
  String get authEmailOrPhone => 'E-posta veya mobil';

  @override
  String get authBackToLogin => 'Oturum açmaya geri dön';

  @override
  String get authResetTitle => 'Yeni bir şifre seçin';

  @override
  String get authResetSub =>
      'E-postanızdaki kodu yapıştırın ve yeni bir şifre seçin.';

  @override
  String get authResetToken => 'Kodu sıfırla';

  @override
  String get authNewPassword => 'Yeni şifre';

  @override
  String get authResetSubmit => 'Yeni şifre belirle';

  @override
  String get authResetDone => 'Şifre güncellendi. Yeni şifrenizle oturum açın.';

  @override
  String get authUsernameTitle => 'Kullanıcı adınızı mı unuttunuz?';

  @override
  String get authUsernameSub =>
      'E-postanızı veya cep telefonunuzu girin. Oturum açma e-postanızı kayıtlı adrese gönderiyoruz.';

  @override
  String get authUsernameSubmit => 'Kullanıcı adını gönder';

  @override
  String get authUsernameSent =>
      'Eğer bir hesap varsa kullanıcı adını ona gönderdik.';

  @override
  String get authPendingAccess =>
      'Hesabınıza henüz erişim yok. Kuruluş yöneticinizden bir rol atamasını isteyin.';

  @override
  String get customersColCompany => 'Şirket';

  @override
  String get customersColTaxId => 'EIN / SSN';

  @override
  String get customersColCurrency => 'Para birimi';

  @override
  String get quotesConvertUsdOnly =>
      'Şimdilik yalnızca USD kotasyonları dönüştürülebilir';

  @override
  String get quoteFormNamePlaceholder => 'ör. Yıllık lisans teklifi';

  @override
  String get quoteFormCustomer => 'Müşteri';

  @override
  String get quoteFormCustomerPlaceholder =>
      'Müşterileri aramak için en az 3 harf yazın';

  @override
  String get quoteFormCustomerHint =>
      'İsme, şirkete, e-postaya veya vergi numarasına göre arama yapın.';

  @override
  String get quoteFormTypeMore => 'Aramak için en az 3 harf yazın.';

  @override
  String get quoteFormNoMatch =>
      'Eşleşen müşteri bulunamadı. Panelden yeni bir tane ekleyin.';

  @override
  String get quoteFormAddNewCustomer => 'Yeni müşteri ekle';

  @override
  String get quoteFormChangeCustomer => 'Değiştir';

  @override
  String get quoteFormTerms => 'Şartlar';

  @override
  String get quoteFormTermSameDay => 'Aynı gün';

  @override
  String quoteFormTermDays(String days) {
    return 'Net $days';
  }

  @override
  String get quoteFormCurrency => 'Para birimi';

  @override
  String get quoteFormChangeCurrency => 'Para birimini değiştir';

  @override
  String quoteFormExchangeRate(String code) {
    return 'Döviz kuru (1 ABD doları $code)';
  }

  @override
  String get quoteFormNeedRate => 'Bu para birimi için bir döviz kuru girin.';

  @override
  String get quoteFormConditionsPlaceholder =>
      'Müşteriye ait geçerlilik süresi, ödeme koşulları ve diğer notlar.';

  @override
  String get quoteFormColAmount => 'Tutar';

  @override
  String get quoteFormSubtotal => 'Ara toplam';

  @override
  String get quoteFormTaxNote =>
      'Satış vergisi (tasarruf üzerinden hesaplanır)';

  @override
  String get quoteFormUsdEquivalent => 'USD eşdeğeri';

  @override
  String get customerDrawerTitle => 'Müşteri bilgilerini ekleyin';

  @override
  String get customerDrawerType => 'Tür';

  @override
  String get customerDrawerTypeBusiness => 'Business';

  @override
  String get customerDrawerTypeIndividual => 'Bireysel';

  @override
  String get customerDrawerTypeBusinessNote =>
      'LLC\'\'leri, şirketleri, ortaklıkları ve diğer tüm şirketleri içerir.';

  @override
  String get customerDrawerTypeIndividualNote =>
      'Kendi adına hareket eden kişi.';

  @override
  String get customerDrawerTaxIdEin => 'EIN';

  @override
  String get customerDrawerTaxIdSsn => 'SSN';

  @override
  String get customerDrawerTaxIdInvalid => '9 haneyi girin.';

  @override
  String get customerDrawerCompanyName => 'Şirket adı';

  @override
  String get customerDrawerShortName => 'Görünen ad';

  @override
  String get customerDrawerFullName => 'Tam ad';

  @override
  String get customerDrawerPhone => 'Telefon';

  @override
  String get customerDrawerEmail => 'E-posta';

  @override
  String get customerDrawerAddress => 'Address';

  @override
  String get customerDrawerForeignAddress =>
      'Adres Amerika Birleşik Devletleri dışındadır';

  @override
  String get customerDrawerZip => 'Posta kodu';

  @override
  String get customerDrawerCity => 'City';

  @override
  String get customerDrawerStateCounty => 'Eyalet, ilçe';

  @override
  String get customerDrawerState => 'Devlet';

  @override
  String get customerDrawerCounty => 'İlçe';

  @override
  String get customerDrawerExemption => 'Satış vergisi muafiyet belgesi';

  @override
  String get customerDrawerCurrency => 'Para birimi';

  @override
  String get customerDrawerRateType => 'Döviz kuru';

  @override
  String get customerDrawerRateBuy => 'Satın Al';

  @override
  String get customerDrawerRateSell => 'Satış';

  @override
  String get customerDrawerOk => 'Tamam';

  @override
  String get commonLoading => 'Yükleniyor…';

  @override
  String get navTransferApprovals => 'Aktarım onayları';

  @override
  String get whTitle => 'Depolar';

  @override
  String get whAdd => 'Depo ekle';

  @override
  String get whSearch => 'İsme veya adrese göre arama yapın';

  @override
  String get whColName => 'Depo';

  @override
  String get whColAddress => 'Address';

  @override
  String get whColProducts => 'Ürünler';

  @override
  String get whColUnits => 'Stokta bulunan adetler';

  @override
  String get whColValue => 'Satış değeri (vergi hariç)';

  @override
  String get whEmpty => 'Henüz depo yok.';

  @override
  String get whNoMatch => 'Aramanızla eşleşen depo yok.';

  @override
  String get whDefaultBadge => 'Varsayılan';

  @override
  String get whInactiveBadge => 'Etkin değil';

  @override
  String get whNewTitle => 'Yeni depo';

  @override
  String get whEditTitle => 'Depoyu düzenle';

  @override
  String get whEdit => 'Düzenle';

  @override
  String get whBack => 'Back';

  @override
  String get whCancel => 'İptal';

  @override
  String get whSave => 'Kaydet';

  @override
  String get whSectionInfo => 'Depo';

  @override
  String get whFieldName => 'Resmi ad';

  @override
  String get whFieldDisplayName => 'Görünen ad';

  @override
  String get whFieldDisplayHint =>
      'Listelerde gösterilir. Resmi adı kullanmak için boş bırakın.';

  @override
  String get whSectionAddress => 'Address';

  @override
  String get whSearchLabel => 'Adresi ara (Google)';

  @override
  String get whSearchPlaceholder => 'Bir sokak adresi yazmaya başlayın…';

  @override
  String get whSearchHint =>
      'En az 3 karakter yazın. Adres alanlarını doldurmak için bir sonuç seçin.';

  @override
  String get whFieldAddress1 => 'Adres satırı 1';

  @override
  String get whFieldAddress2 => 'Adres satırı 2';

  @override
  String get whFieldAddress2Hint => 'Oda, kat, süit vb.';

  @override
  String get whFieldCity => 'City';

  @override
  String get whFieldState => 'Devlet';

  @override
  String get whFieldZip => 'Posta kodu';

  @override
  String get whSectionMore => 'Depo detayları';

  @override
  String get whFieldDescription => 'Açıklama';

  @override
  String get whFieldDefault =>
      'Varsayılan depo (bir işlemin deposu olmadığında kullanılır)';

  @override
  String get whFieldActive => 'Aktif';

  @override
  String get whAddressHeading => 'Address';

  @override
  String get whNoAddress => 'Dosyada adres yok.';

  @override
  String get whTabProducts => 'Ürünler';

  @override
  String get whTabHistory => 'Hisse geçmişi';

  @override
  String get whColProduct => 'Ürün adı';

  @override
  String get whColOnHand => 'Stok miktarı';

  @override
  String get whColCost => 'Satın Alma (vergi hariç)';

  @override
  String get whColSale => 'İndirim (vergi hariç)';

  @override
  String get whProductsEmpty => 'Bu depoda ürün bulunmamaktadır.';

  @override
  String get whColDate => 'Date';

  @override
  String get whColMovement => 'Hareket';

  @override
  String get whColQuantity => 'Miktar';

  @override
  String get whColReference => 'Referans';

  @override
  String get whHistoryEmpty => 'Henüz stok hareketi yok.';

  @override
  String get trNew => 'Yeni transfer';

  @override
  String get trNewTitle => 'Yeni depo transferi';

  @override
  String get trEditTitle => 'Depo transferini düzenle';

  @override
  String get trBack => 'Back';

  @override
  String get trEdit => 'Düzenle';

  @override
  String get trPrint => 'Yazdır';

  @override
  String get trSaveNew => 'Aktarımı kaydet';

  @override
  String get trSaveEdit => 'Değişiklikleri kaydet';

  @override
  String get trApprovalsTitle => 'Aktarım onayları';

  @override
  String get trFilterLabel => 'Transferleri duruma göre filtreleyin';

  @override
  String get trFilterAll => 'Tümü';

  @override
  String get trEmpty => 'Bu filtreyle eşleşen transfer yok.';

  @override
  String get trColTitle => 'Başlık';

  @override
  String get trColStatus => 'Durum';

  @override
  String get trFieldTitle => 'Transfer adı';

  @override
  String get trFieldIssueDate => 'Oluşturulma tarihi';

  @override
  String get trFieldShipAt => 'Gönderilme tarihi';

  @override
  String get trStatusInProgress => 'Devam ediyor';

  @override
  String get trStatusChangesRequested => 'Değişiklik talep edildi';

  @override
  String get trStatusApproved => 'Onaylandı';

  @override
  String get trStatusCompleted => 'Tamamlandı';

  @override
  String get trStatusRejected => 'Reddedildi';

  @override
  String get trApprove => 'Onayla';

  @override
  String get trRequestChanges => 'Değişiklik isteği';

  @override
  String get trReject => 'Reddet';

  @override
  String get trComplete => 'Gönderildi olarak işaretle (tamamlandı)';

  @override
  String get trCompleteHint =>
      'Onaylandı. Mallar kaynak depodan ayrıldığında stoğu güncellemek için aktarımın tamamlandı olarak işaretleyin.';

  @override
  String get trNoteLabel => 'Not (değişiklik veya ret için gereklidir)';

  @override
  String get trNoteRequiredChanges =>
      'Neyin düzeltilmesi gerektiğini açıklayın.';

  @override
  String get trNoteRequiredReject => 'Transferi reddetme nedeninizi belirtin.';

  @override
  String get trLastNote => 'Son not';

  @override
  String get trResubmitHint =>
      'Transferi düzenleyip kaydedin ve onaya geri gönderin.';

  @override
  String get trEventsHeading => 'Tarih';

  @override
  String get trEventCreated => 'Oluşturuldu';

  @override
  String get trEventUpdated => 'Düzenlendi';

  @override
  String get trEventResubmitted => 'Onay için yeniden gönderildi';

  @override
  String get trEventApproved => 'Onaylandı';

  @override
  String get trEventChangesRequested => 'Değişiklik talep edildi';

  @override
  String get trEventRejected => 'Reddedildi';

  @override
  String get trEventCompleted => 'Tamamlandı (stok taşındı)';

  @override
  String get trSlipTitle => 'Depo transfer fişi';

  @override
  String get trApprovedBy => 'Onaylanma tarihi';

  @override
  String get navDeliveryApprovals => 'Teslimat onayları';

  @override
  String get whFieldCode => 'Depo kodu';

  @override
  String get whFieldCodeHint =>
      'Kısa benzersiz kod, örneğin WH-001. Bir tane oluşturmak için boş bırakın.';

  @override
  String get whFieldType => 'Depo tipi';

  @override
  String get whFieldContactName => 'İrtibat kurulacak kişi';

  @override
  String get whFieldContactPhone => 'İletişim telefonu';

  @override
  String get whFieldNegative =>
      'Stokların negatife düşmesine izin ver (sevkiyatlar engellenmez)';

  @override
  String get whNegativeAllowed => 'Negatif stoklara izin verilir';

  @override
  String get whTypeOwn => 'Kendi deposu';

  @override
  String get whTypeWarehouseOnly => 'Yalnızca depo';

  @override
  String get whTypeThirdParty => 'Üçüncü taraf (3PL)';

  @override
  String get whTypeTransit => 'Transit / konsinye';

  @override
  String get dlApprovalsTitle => 'İrsaliye onayları';

  @override
  String get dlNewOut => 'Yeni giden teslimat notu';

  @override
  String get dlNewIn => 'Yeni gelen irsaliye';

  @override
  String get dlColDirection => 'Yön';

  @override
  String get dlDirOut => 'Giden';

  @override
  String get dlDirIn => 'Gelen';

  @override
  String get dlFormOut => 'Giden teslimat notu';

  @override
  String get dlFormIn => 'Gelen teslimat notu';

  @override
  String get dlSaveNew => 'Teslimat notunu kaydet';

  @override
  String get dlSaveEdit => 'Değişiklikleri kaydet';

  @override
  String get dlCompletedHint => 'Tamamlandı. Stok hareketleri kaydedildi.';

  @override
  String get dlCompleteHintOut =>
      'Onaylandı. Mallar depodan çıktığında stoğu azaltmak için tamamlandı notunu işaretleyin.';

  @override
  String get dlCompleteHintIn =>
      'Onaylandı. Mallar ulaştığında stok eklemek için tamamlandı notunu işaretleyin.';

  @override
  String get dlCompleteOut => 'Gönderildi olarak işaretle (tamamlandı)';

  @override
  String get dlCompleteIn => 'Alındı olarak işaretle (tamamlandı)';

  @override
  String get dlSlipTitle => 'Teslimat notu';

  @override
  String get dlSignSender => 'Gönderen';

  @override
  String get dlSignReceiver => 'Alınan kişi';

  @override
  String get navGroupExpenses => 'Giderler';

  @override
  String get navGroupCash => 'Nakit';

  @override
  String get navStockCount => 'Stok sayımı';

  @override
  String get navExpenses => 'Giderler';

  @override
  String get navSuppliers => 'Tedarikçiler';

  @override
  String get navEmployees => 'Çalışanlar';

  @override
  String get navExpenseReport => 'Gider raporu';

  @override
  String get navPaymentReport => 'Ödeme raporu';

  @override
  String get navChecks => 'Çekler';

  @override
  String get navCashBankReport => 'Kasa ve banka raporu';

  @override
  String get navCashFlow => 'Nakit akış raporu';

  @override
  String get commonEdit => 'Düzenle';

  @override
  String get supTitle => 'Tedarikçiler';

  @override
  String get supSearch => 'Ad, şirket veya EIN\'\'yi arayın';

  @override
  String get supEdit => 'Tedarikçiyi düzenle';

  @override
  String get supNew => 'Yeni tedarikçi';

  @override
  String get supName => 'İsim';

  @override
  String get supCompanyName => 'Şirket adı';

  @override
  String get supType => 'Tür';

  @override
  String get supTypeBusiness => 'Business';

  @override
  String get supTypeIndividual => 'Bireysel';

  @override
  String get supEin => 'EIN';

  @override
  String get supSsn => 'SSN';

  @override
  String get supEmail => 'E-posta';

  @override
  String get supPhone => 'Telefon';

  @override
  String get supFax => 'Faks';

  @override
  String get supAddress => 'Address';

  @override
  String get supCity => 'City';

  @override
  String get supState => 'Devlet';

  @override
  String get supZip => 'ZIP';

  @override
  String get supRouting => 'Yönlendirme numarası';

  @override
  String get supAccount => 'Hesap numarası';

  @override
  String get supCurrency => 'Para birimi';

  @override
  String get supPriceList => 'Fiyat listesi';

  @override
  String get supPriceListBuy => 'Satın Al (SATIN AL)';

  @override
  String get supPriceListSell => 'İndirim (SAT)';

  @override
  String get supOpeningBalance => 'Açılış bakiyesi';

  @override
  String get supContacts => 'Kişiler';

  @override
  String get supContactName => 'Kişi adı';

  @override
  String get supAddContact => 'Kişi ekle';

  @override
  String get supEmpty => 'Henüz tedarikçi yok.';

  @override
  String get empTitle => 'Çalışanlar';

  @override
  String get empEdit => 'Çalışanı düzenle';

  @override
  String get empNew => 'Yeni çalışan';

  @override
  String get empFullName => 'Tam ad';

  @override
  String get empEmail => 'E-posta';

  @override
  String get empSsn => 'SSN';

  @override
  String get empSsnHint => 'Sadece son 4 hane saklanır.';

  @override
  String get empRouting => 'Yönlendirme numarası';

  @override
  String get empAccount => 'Hesap numarası';

  @override
  String get empCategory => 'Kategori';

  @override
  String get empActive => 'Aktif';

  @override
  String get empInactive => 'aktif değil';

  @override
  String get empEmpty => 'Henüz çalışan yok.';

  @override
  String get expTitle => 'Giderler';

  @override
  String get expNew => 'Yeni gider';

  @override
  String get expEdit => 'Gideri düzenle';

  @override
  String get expFilter => 'Ödeme durumuna göre filtrele';

  @override
  String get expFilterAll => 'Tümü';

  @override
  String get expTitleField => 'Başlık';

  @override
  String get expSupplier => 'Tedarikçi';

  @override
  String get expEmployee => 'Çalışan (cebinden ödenen)';

  @override
  String get expCategory => 'Kategori';

  @override
  String get expTags => 'Etiketler';

  @override
  String get expDate => 'Harcama tarihi';

  @override
  String get expDueDate => 'Son tarih';

  @override
  String get expTotalWithTax => 'Toplam (vergi dahil)';

  @override
  String get expTaxRate => 'Satış vergisi oranı %';

  @override
  String expPreview(String subtotal, String tax) {
    return 'Ara toplam $subtotal · Vergi $tax';
  }

  @override
  String get expPaymentStatus => 'Ödeme durumu';

  @override
  String get expPayAccount => 'Hesaptan ödendi';

  @override
  String get expPayMethod => 'Yöntem';

  @override
  String get expPayDate => 'Ödeme tarihi';

  @override
  String get expPayAmount => 'Tutar';

  @override
  String get expRecordPayment => 'Kayıt ödemesi';

  @override
  String get expNumber => 'Hayır.';

  @override
  String get expPayee => 'Tedarikçi / çalışan';

  @override
  String get expStatus => 'Durum';

  @override
  String get expTotal => 'Toplam';

  @override
  String get expOpen => 'Açık tutar';

  @override
  String get expSubtotal => 'Ara toplam';

  @override
  String get expTax => 'Satış vergisi';

  @override
  String get expPayments => 'Ödemeler';

  @override
  String get expNoPayments => 'Henüz ödeme yapılmadı.';

  @override
  String get expEmpty => 'Bu görünümde masraf yok.';

  @override
  String get expStatusUnpaid => 'Ödeme yapmak';

  @override
  String get expStatusPaid => 'Ücretli';

  @override
  String get expStatusEmployeePaid => 'Çalışan tarafından ödenir';

  @override
  String get chkTitle => 'Çekler';

  @override
  String get chkDirection => 'Yön';

  @override
  String get chkDirReceived => 'Alındı';

  @override
  String get chkDirIssued => 'Verildi';

  @override
  String get chkNumber => 'No\'\'yu kontrol edin.';

  @override
  String get chkBank => 'Banka';

  @override
  String get chkFrom => 'Alındığı yer';

  @override
  String get chkTo => 'Verildiği kişi';

  @override
  String get chkAmount => 'Tutar';

  @override
  String get chkDueDate => 'Son tarih';

  @override
  String get chkAccount => 'Hesap';

  @override
  String get chkAdd => 'Kontrol ekle';

  @override
  String get chkStatus => 'Durum';

  @override
  String get chkActions => 'Eylemler';

  @override
  String get chkClear => 'Temizle';

  @override
  String get chkBounce => 'Zıpladı';

  @override
  String get chkChooseAccount => 'Çekin takas edildiği nakit hesabını seçin.';

  @override
  String get chkEmpty => 'Bu görünümde kontrol yok.';

  @override
  String get chkStatusPending => 'Beklemede';

  @override
  String get chkStatusCleared => 'Temizlendi';

  @override
  String get chkStatusBounced => 'Zıpladı';

  @override
  String get cashMovementsTitle => 'Manuel nakit hareketleri';

  @override
  String get cashAccount => 'Hesap';

  @override
  String get cashDirection => 'Yön';

  @override
  String get cashDirIn => 'İçinde';

  @override
  String get cashDirOut => 'Çıkış';

  @override
  String get cashAmount => 'Tutar';

  @override
  String get cashDate => 'Date';

  @override
  String get cashDescription => 'Açıklama';

  @override
  String get cashAddMovement => 'Hareket ekle';

  @override
  String get cashNoMovements => 'Bu hesapta hareket yok.';

  @override
  String get rptExpenseTitle => 'Gider raporu';

  @override
  String get rptPaymentTitle => 'Ödeme raporu';

  @override
  String get rptCashBankTitle => 'Kasa ve banka raporu';

  @override
  String get rptCashFlowTitle => 'Nakit akışı tahmini';

  @override
  String get rptCashFlowMode => 'Tahmin dönemi';

  @override
  String get rptCategory => 'Kategori';

  @override
  String get rptCount => 'Sayı';

  @override
  String get rptPaid => 'Ücretli';

  @override
  String get rptOpen => 'Açık';

  @override
  String get rptTotal => 'Toplam';

  @override
  String get rptTotalPaid => 'Toplam ödenen';

  @override
  String get rptMethod => 'Yöntem';

  @override
  String get rptInflow => 'Giriş';

  @override
  String get rptOutflow => 'Çıkış';

  @override
  String get rptNet => 'Net';

  @override
  String get rptEmpty => 'Bu döneme ait veri yok.';

  @override
  String get rptTodayBalance => 'Bugün bakiye';

  @override
  String get rptOverdueReceipts => 'Vadesi geçmiş makbuzlar';

  @override
  String get rptOverduePayments => 'Vadesi geçmiş ödemeler';

  @override
  String get rptTwelveWeeks => '12 hafta';

  @override
  String get rptTwelveMonths => '12 ay';

  @override
  String get rptPeriod => 'Dönem';

  @override
  String get rptReceipts => 'Makbuzlar';

  @override
  String get rptPayments => 'Ödemeler';

  @override
  String get rptClosing => 'Kapanış bakiyesi';

  @override
  String get scTitle => 'Stok sayımı';

  @override
  String get scWarehouse => 'Depo';

  @override
  String get scNote => 'Sayım notu (isteğe bağlı)';

  @override
  String get scSave => 'Sayıyı kaydet';

  @override
  String get scSystem => 'Sistem adeti';

  @override
  String get scCounted => 'Sayılan miktar';

  @override
  String get scDifference => 'Fark';

  @override
  String get scEmpty => 'Takip edilen ürün yok.';

  @override
  String scSaved(String lines, String net) {
    return 'Sayı kaydedildi: $lines satır(lar) düzeltildi, net değişiklik $net.';
  }

  @override
  String get pdOpen => 'Ayrıntılar';

  @override
  String get pdTabStock => 'Hisse geçmişi';

  @override
  String get pdTabPrices => 'Fiyat geçmişi';

  @override
  String get pdTabSales => 'Satış';

  @override
  String get pdTabPurchases => 'Alımlar';

  @override
  String get pdWhen => 'Date';

  @override
  String get pdWarehouse => 'Depo';

  @override
  String get pdType => 'Tür';

  @override
  String get pdQuantity => 'Miktar';

  @override
  String get pdReference => 'Referans';

  @override
  String get pdBy => 'Yazar';

  @override
  String get pdInvoice => 'Fatura';

  @override
  String get pdUnitPrice => 'Birim fiyat';

  @override
  String get pdAmount => 'Tutar';

  @override
  String get pdDeliveryNote => 'Teslimat notu';

  @override
  String get pdCounterparty => 'Karşı taraf';

  @override
  String get pdEmpty => 'Henüz geçmiş yok.';

  @override
  String get quoteFormUsdPerUnit => 'USD başına 1 birim';

  @override
  String get authEmailInvalid =>
      'Geçerli bir e-posta adresi girin, örneğin ad@ornek.com.';

  @override
  String get authNameShort => 'En az 2 karakter kullanın.';

  @override
  String get authPhoneInvalid =>
      'Geçerli, 10 haneli bir ABD cep telefonu numarası girin.';

  @override
  String get authPasswordRules =>
      'Şifre en az 8 karakter olmalı; bir büyük harf, bir küçük harf ve bir rakam içermelidir.';

  @override
  String get authRuleLength => 'En az 8 karakter';

  @override
  String get authRuleUpper => 'Bir büyük harf';

  @override
  String get authRuleLower => 'Bir küçük harf';

  @override
  String get authRuleDigit => 'Bir rakam';

  @override
  String get authVerifyTitle => 'İletişim bilgilerinizi doğrulayın';

  @override
  String get authVerifySub =>
      'E-postanıza ve cep telefonunuza 6 haneli kod gönderiyoruz. Devam etmek için her kodu girin.';

  @override
  String get authVerifyEmailLabel => 'E-posta';

  @override
  String get authVerifySmsLabel => 'Cep telefonu';

  @override
  String get authVerifySendEmail => 'E-posta kodu gönder';

  @override
  String get authVerifySendSms => 'SMS kodu gönder';

  @override
  String get authVerifyResend => 'Yeni kod gönder';

  @override
  String get authVerifyCode => '6 haneli kod';

  @override
  String get authVerifyConfirm => 'Doğrula';

  @override
  String get authVerifySent =>
      'Kod gönderildi. 10 dakika içinde geçerliliğini yitirir.';

  @override
  String get authVerifyNotDelivered =>
      'Kod şu anda gönderilemedi. Birkaç dakika sonra tekrar deneyin.';

  @override
  String get authVerifyWrongCode =>
      'Kod yanlış veya süresi dolmuş. Yeni bir kod isteyin.';

  @override
  String get authVerifyDone => 'Doğrulandı';

  @override
  String get authVerifyContinue => 'Devam';

  @override
  String get authVerifyNeedBoth =>
      'Devam etmek için e-postanızı ve cep telefonunuzu doğrulayın.';

  @override
  String get authEmailTaken =>
      'Bu e-posta ile zaten bir hesap var. Bunun yerine giriş yapın.';

  @override
  String get authMobileTaken =>
      'Bu numara ile zaten bir hesap var. Bunun yerine giriş yapın.';

  @override
  String get authCheckFailed =>
      'Şu anda kontrol edilemedi. Alandan çıkıp tekrar deneyin.';

  @override
  String get authRuleMatch => 'Şifreler eşleşiyor';

  @override
  String get gsAgreeAccuracyText =>
      'Girdiğim şirket bilgilerinin doğru olduğunu ve bu kuruluş adına hareket etmeye yetkili olduğumu beyan ederim.';

  @override
  String get gsAgreeCommLink => 'Elektronik İletişim Onayı';

  @override
  String get gsAgreeCommText =>
      'Hesabım ve vergi beyannamelerim hakkında Ayanlab\'dan e-posta, kısa mesaj ve uygulama içi bildirim almayı kabul ediyorum.';

  @override
  String get gsAgreeEsignLink => 'E-İmza Onayı';

  @override
  String get gsAgreeEsignText =>
      'E-Sign Onayı\'nda açıklandığı gibi kayıtları elektronik olarak almayı ve imzalamayı kabul ediyorum.';

  @override
  String get gsAgreementsSub =>
      'Her belgeyi okuyun ve devam etmek için işaretleyin. Beşi de işaretlendiğinde düğme açılır.';

  @override
  String get gsAgreementsTitle => 'Son bir adım';

  @override
  String get gsAgreePrivacyLink => 'Gizlilik Bildirimi';

  @override
  String get gsAgreePrivacyText =>
      'Gizlilik Bildirimi\'ni okudum ve kişisel bilgilerimin burada açıklandığı gibi işlenmesine ve paylaşılmasına onay veriyorum.';

  @override
  String get gsAgreeTermsLink => 'Hizmet Koşulları';

  @override
  String get gsAgreeTermsText =>
      'Hizmet Koşulları\'nı okudum ve kabul ediyorum.';

  @override
  String get gsBack => 'Geri';

  @override
  String get gsCheckApproval => 'Kuruluş onaylandı';

  @override
  String get gsCheckCompany => 'Şirket profili kaydedildi';

  @override
  String get gsCheckDocuments => 'Gerekli belgeler yüklendi';

  @override
  String get gsCheckEmail => 'E-posta doğrulandı';

  @override
  String get gsCheckMobile => 'Telefon doğrulandı';

  @override
  String get gsCompanySub =>
      'IRS ve eyalet belgelerinizde yer alan yasal işletme bilgilerinizi girin.';

  @override
  String get gsCompanyTitle => 'Şirket bilgileri';

  @override
  String get gsContinue => 'Devam';

  @override
  String get gsDocOptional => 'İsteğe bağlı';

  @override
  String get gsDocRequired => 'Zorunlu';

  @override
  String get gsDocsWebOnly =>
      'Şimdilik belgeler yalnızca web uygulamasından yüklenebilir.';

  @override
  String get gsDocumentsNeedCompany => 'Önce şirket bilgilerinizi kaydedin.';

  @override
  String get gsDocumentsSub =>
      'Gerekli belgeleri web uygulamasından yükleyin, ardından kuruluşu incelemeye gönderin.';

  @override
  String get gsDocumentsTitle => 'Belgeler ve onay';

  @override
  String get gsEinLocked => 'EIN onaydan sonra değiştirilemez.';

  @override
  String get gsEntityCCorporation => 'C corporation';

  @override
  String get gsEntityLLC => 'Limited liability company (LLC)';

  @override
  String get gsEntityNonprofit => 'Kâr amacı gütmeyen kuruluş';

  @override
  String get gsEntityPartnership => 'Ortaklık';

  @override
  String get gsEntitySCorporation => 'S corporation';

  @override
  String get gsEntitySoleProprietorship => 'Şahıs işletmesi';

  @override
  String get gsErrEin => '9 haneli EIN girin, ör. 12-3456789.';

  @override
  String get gsErrEmail => 'Geçerli bir e-posta adresi girin.';

  @override
  String gsErrLength(int min, int max) {
    return '$min ile $max arası karakter girin.';
  }

  @override
  String get gsErrPercent => '1 ile 100 arasında tam sayı girin.';

  @override
  String get gsErrPhone => 'Geçerli 10 haneli bir ABD telefon numarası girin.';

  @override
  String get gsErrRequired => 'Bu alan zorunludur.';

  @override
  String get gsErrUrl => 'http:// veya https:// ile başlayın.';

  @override
  String get gsErrZip => '5 haneli posta kodu veya ZIP+4 girin.';

  @override
  String get gsFAddress1 => 'Cadde adresi';

  @override
  String get gsFAddress2 => 'Daire / birim (isteğe bağlı)';

  @override
  String get gsFBusinessEmail => 'İşletme e-postası (isteğe bağlı)';

  @override
  String get gsFCity => 'Şehir';

  @override
  String get gsFDba => 'DBA / ticari ad (isteğe bağlı)';

  @override
  String get gsFEin => 'EIN (İşveren Kimlik Numarası)';

  @override
  String get gsFEntityType => 'Tüzel kişilik türü';

  @override
  String get gsFIndustry => 'Sektör (isteğe bağlı)';

  @override
  String get gsFLegalName => 'Yasal işletme adı';

  @override
  String get gsFOwnerName => 'Ad soyad';

  @override
  String get gsFOwnerPercent => 'Sahiplik yüzdesi';

  @override
  String get gsFOwnerTitle => 'Unvan (ör. Owner, CEO veya Managing Member)';

  @override
  String get gsFPhone => 'İşletme telefonu (ABD)';

  @override
  String get gsFState => 'Eyalet';

  @override
  String get gsFStateFormed => 'Kuruluş eyaleti';

  @override
  String get gsFWebsite => 'Web sitesi (isteğe bağlı)';

  @override
  String get gsFZip => 'Posta kodu';

  @override
  String get gsHomeOpening =>
      'Her şey onaylandı. Uygulamayı bir sonraki açışınızda çalışma alanı açılır.';

  @override
  String get gsHomeSub =>
      'Bu adımları tamamlayın. Hepsi bittiğinde diğer sayfalar açılır.';

  @override
  String gsHomeTitle(String name) {
    return 'Hoş geldiniz, $name';
  }

  @override
  String get gsHomeWaiting =>
      'Kuruluşunuz onay bekliyor. Onaylandığında erişiminiz açılır.';

  @override
  String get gsLockedHint =>
      'E-posta, telefon ve şirket doğrulanıp onaylandığında açılır';

  @override
  String get gsNavCompany => 'Şirket';

  @override
  String get gsNavDocuments => 'Belgeler ve onay';

  @override
  String get gsNavHome => 'Başlarken';

  @override
  String get gsNavProfile => 'Profil';

  @override
  String get gsNavVerifyEmail => 'E-postayı doğrula';

  @override
  String get gsNavVerifyMobile => 'Telefonu doğrula';

  @override
  String get gsNo => 'Hayır';

  @override
  String get gsOpen => 'Aç';

  @override
  String get gsProfileName => 'Ad';

  @override
  String get gsProfileOrg => 'Kuruluş';

  @override
  String get gsProfileSub => 'Hesap bilgileriniz ve doğrulama durumunuz.';

  @override
  String get gsProfileTitle => 'Profil';

  @override
  String gsReviewStatus(String status) {
    return 'İnceleme durumu: $status';
  }

  @override
  String get gsSaveContinue => 'Kaydet ve devam et';

  @override
  String get gsSectionAddress => 'İşletme adresi';

  @override
  String get gsSectionContact => 'İletişim';

  @override
  String get gsSectionOwner => 'Sahip veya imza yetkilisi';

  @override
  String get gsStepAgreements => '3. Sözleşmeler';

  @override
  String get gsStepCompany => '2. Şirket';

  @override
  String get gsSubmitReview => 'İncelemeye gönder';

  @override
  String get gsVerifyEmailLabel => 'E-posta';

  @override
  String get gsVerifyEmailSub =>
      'E-postanıza gönderdiğimiz 6 haneli kodu girin.';

  @override
  String get gsVerifyMobileLabel => 'Telefon';

  @override
  String get gsVerifyMobileSub =>
      'Telefonunuza gönderdiğimiz 6 haneli kodu girin.';

  @override
  String get gsYes => 'Evet';

  @override
  String get authEmailLabel => 'E-posta';

  @override
  String get gsStepOrg => '1. Kuruluş';

  @override
  String get gsOrgTitle => 'Kuruluşunuzu seçin';

  @override
  String get gsOrgSub =>
      'Ayanlab\'ı zaten kullanan bir şirkete katılın veya yeni bir kuruluş oluşturun. Katılmak için yönetici onayı gerekir.';

  @override
  String get gsOrgJoinTitle => 'Mevcut bir kuruluşa katıl';

  @override
  String get gsOrgSearchHint => 'Kuruluş adı veya kodu';

  @override
  String get gsOrgSearch => 'Ara';

  @override
  String get gsOrgNone => 'Aramanızla eşleşen onaylı bir kuruluş yok.';

  @override
  String get gsOrgRequest => 'Katılma isteği gönder';

  @override
  String get gsOrgCreateTitle => 'Yeni kuruluş oluştur';

  @override
  String get gsOrgCreateSub =>
      'Kuruluşun yöneticisi olacaksınız. Sonraki adımda şirket bilgilerini gireceksiniz.';

  @override
  String get gsOrgCreateButton => 'Kuruluşu oluştur';

  @override
  String gsJoinedPending(String name) {
    return '$name kuruluşuna katılma isteğiniz gönderildi. Bir yönetici onayladığında erişim açılır.';
  }

  @override
  String get gsCompanyJoinedNote =>
      'Yalnızca kuruluşunuzun yöneticisi şirket bilgilerini düzenleyebilir.';

  @override
  String get gsCompanyEditSub =>
      'Yasal işletme bilgilerinizi güncelleyin. Değişiklikler platform kurallarına göre denetlenir.';

  @override
  String get gsSaveChanges => 'Değişiklikleri kaydet';

  @override
  String get gsSignUp => 'Kaydol';

  @override
  String get gsStepAccount => 'Kullanıcı kaydı';

  @override
  String get gsStepOrgV => 'Kuruluş seçimi';

  @override
  String get gsStepCompanyV => 'Şirket adı';

  @override
  String get gsStepAgreementsV => 'Sözleşmeler';

  @override
  String get gsWizardSub => 'Dört kısa adım. Çıkarsanız cevaplarınız saklanır.';

  @override
  String get gsAccountSub =>
      'Adınız, iletişim bilgileriniz ve bir şifre. E-posta ve telefonu doğrulamak için kod göndeririz.';

  @override
  String gsAccountDone(String email) {
    return '$email için hesap oluşturuldu.';
  }

  @override
  String get gsCompanyJoinSub =>
      'Bu kuruluşa katılıyorsunuz. Şirket bilgilerini yöneticisi yönetir.';

  @override
  String get gsBrandTagline =>
      'ABD\'deki küçük işletmeler için muhasebe ve stok';
}
