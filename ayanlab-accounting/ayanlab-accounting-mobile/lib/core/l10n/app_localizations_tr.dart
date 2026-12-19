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
}
