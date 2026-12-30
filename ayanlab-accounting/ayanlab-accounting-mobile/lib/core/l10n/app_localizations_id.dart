// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appName => 'Akuntansi Ayanlab';

  @override
  String get appTagline => 'Pajak penjualan untuk usaha kecil di AS';

  @override
  String get commonLanguage => 'Language';

  @override
  String get commonUnexpectedError =>
      'Ada yang tidak beres. Silakan coba lagi.';

  @override
  String get commonSave => 'Menyimpan';

  @override
  String get commonCancel => 'Membatalkan';

  @override
  String get commonRemove => 'Remove';

  @override
  String get commonAdd => 'Tambahkan';

  @override
  String get commonSelect => 'Select';

  @override
  String get commonYes => 'Ya';

  @override
  String get commonNo => 'Tidak';

  @override
  String get commonNone => '—';

  @override
  String get commonOnFile => 'Dalam berkas';

  @override
  String get navDashboard => 'Dasbor';

  @override
  String get navInvoices => 'Faktur';

  @override
  String get navCustomers => 'Pelanggan';

  @override
  String get navProducts => 'Produk';

  @override
  String get navReports => 'Pajak penjualan';

  @override
  String get navSettings => 'Pengaturan';

  @override
  String get dashboardTitle => 'Dasbor';

  @override
  String get dashboardOpenReceivable => 'Piutang terbuka';

  @override
  String get dashboardOpenInvoices => 'Faktur yang belum dibayar';

  @override
  String get dashboardTaxCollected => 'Pajak yang dipungut (semua faktur)';

  @override
  String get statusDraft => 'Draf';

  @override
  String get statusSent => 'Sent';

  @override
  String get statusPartiallyPaid => 'Dibayar sebagian';

  @override
  String get statusPaid => 'Berbayar';

  @override
  String get statusVoid => 'Batal';

  @override
  String get invoicesTitle => 'Faktur';

  @override
  String get invoicesNew => 'Faktur baru';

  @override
  String get invoicesColNumber => 'Tidak.';

  @override
  String get invoicesColDate => 'Tanggal';

  @override
  String get invoicesColState => 'Negara Bagian';

  @override
  String get invoicesColStatus => 'Status';

  @override
  String get invoicesColTax => 'Pajak';

  @override
  String get invoicesColTotal => 'Jumlah';

  @override
  String get invoicesColBalance => 'Keseimbangan';

  @override
  String get invoicesEmpty => 'Belum ada faktur.';

  @override
  String get invoicesSend => 'Send';

  @override
  String get invoicesRecordPayment => 'Catatan pembayaran';

  @override
  String get invoicesPaymentAmountPrompt => 'Jumlah pembayaran';

  @override
  String get invoiceFormTitle => 'Faktur baru';

  @override
  String get invoiceFormCustomer => 'Pelanggan';

  @override
  String get invoiceFormIssueDate => 'Tanggal faktur';

  @override
  String get invoiceFormColProduct => 'Produk';

  @override
  String get invoiceFormColDescription => 'Deskripsi';

  @override
  String get invoiceFormColQty => 'Jumlah';

  @override
  String get invoiceFormColUnitPrice => 'Harga satuan';

  @override
  String get invoiceFormColTaxable => 'Kena Pajak';

  @override
  String get invoiceFormAddLine => 'Tambahkan baris';

  @override
  String get invoiceFormRemoveLine => 'Remove';

  @override
  String get invoiceFormSubtotal => 'Subtotal';

  @override
  String get invoiceFormStateTax => 'Pajak negara';

  @override
  String get invoiceFormLocalTax => 'Pajak daerah';

  @override
  String get invoiceFormTotal => 'Jumlah';

  @override
  String get invoiceFormTaxHint => 'Pilih pelanggan untuk menghitung pajak.';

  @override
  String get invoiceFormSaveDraft => 'Simpan sebagai draf';

  @override
  String get invoiceFormDiscard => 'Buang';

  @override
  String get customersTitle => 'Pelanggan';

  @override
  String get customersAdd => 'Tambahkan pelanggan';

  @override
  String get customersFieldName => 'Nama';

  @override
  String get customersFieldEmail => 'E-mail';

  @override
  String get customersFieldShipState => 'Status pengiriman';

  @override
  String get customersFieldShipCity => 'Kota pengiriman';

  @override
  String get customersFieldShipZip => 'Kode pos';

  @override
  String get customersFieldExemption => 'Sertifikat pengecualian';

  @override
  String get customersColName => 'Nama';

  @override
  String get customersColEmail => 'E-mail';

  @override
  String get customersColShipState => 'Status pengiriman';

  @override
  String get customersColExempt => 'Dikecualikan';

  @override
  String get productsTitle => 'Produk';

  @override
  String get productsAdd => 'Tambahkan produk';

  @override
  String get productsFieldName => 'Nama';

  @override
  String get productsFieldUnitPrice => 'Harga satuan';

  @override
  String get productsFieldTaxable => 'Kena Pajak';

  @override
  String get productsColName => 'Nama';

  @override
  String get productsColUnitPrice => 'Harga satuan';

  @override
  String get productsColTaxable => 'Kena Pajak';

  @override
  String get reportsTitle => 'Laporan pajak penjualan';

  @override
  String get reportsFrom => 'From';

  @override
  String get reportsTo => 'To';

  @override
  String get reportsRun => 'Dapatkan laporan';

  @override
  String get reportsColState => 'Negara Bagian';

  @override
  String get reportsColInvoices => 'Faktur';

  @override
  String get reportsColSales => 'Sales';

  @override
  String get reportsColStateTax => 'Pajak negara';

  @override
  String get reportsColLocalTax => 'Pajak daerah';

  @override
  String get reportsColTotalTax => 'Total pajak';

  @override
  String get reportsEmpty => 'Tidak ada data untuk periode ini.';

  @override
  String get settingsTitle => 'Pengaturan bisnis';

  @override
  String get settingsNote =>
      'Pilih negara bagian di mana Anda harus memungut pajak penjualan.';

  @override
  String get settingsFieldName => 'Nama bisnis';

  @override
  String get settingsFieldState => 'Negara bagian asal (2 huruf)';

  @override
  String get settingsFieldNexus =>
      'Negara bagian pajak penjualan (dipisahkan koma)';

  @override
  String settingsSaved(String name, String nexus, String state) {
    return 'Tersimpan: $name · $state · status pajak penjualan: $nexus';
  }

  @override
  String get invoiceFormProductOptional => 'Produk (opsional)';

  @override
  String get invoiceFormSaving => 'Menyimpan…';

  @override
  String mobilePaymentRecorded(String amount, String number) {
    return '$number: $amount dikumpulkan';
  }

  @override
  String mobileLoadFailed(String error) {
    return 'Tidak dapat memuat: $error';
  }

  @override
  String mobileInvoiceSubtitle(String date, String state, String tax) {
    return '$date · $state · pajak $tax';
  }

  @override
  String get dashboardPanelReceivables => 'Piutang';

  @override
  String get dashboardPanelTax => 'Pajak penjualan';

  @override
  String get dashboardGaugeCollected => 'Dikumpulkan';

  @override
  String get dashboardGaugeOverdue => 'Overdue';

  @override
  String get dashboardStatUnpaid => 'Saldo yang belum dibayar';

  @override
  String get dashboardStatOverdue => 'Saldo yang sudah jatuh tempo';

  @override
  String get dashboardStatInvoices => 'Faktur diterbitkan';

  @override
  String get dashboardStatTax => 'Pajak atas faktur yang diterbitkan';

  @override
  String get dashboardPanelCollections => 'Koleksi yang diharapkan';

  @override
  String get dashboardPanelMonthly => 'Ditagih vs ditagih';

  @override
  String get dashboardPanelTaxStates => 'Pajak penjualan menurut negara bagian';

  @override
  String get dashboardKpiOverdue => 'Overdue';

  @override
  String get dashboardKpiCollected => 'Dikumpulkan';

  @override
  String get dashboardKpiUnpaid => 'Tidak dibayar';

  @override
  String get dashboardChartWeekTitle =>
      '12 minggu berikutnya, sesuai tanggal jatuh tempo';

  @override
  String get dashboardChartOverdueBucket => 'Overdue';

  @override
  String get dashboardLegendInvoiced => 'Ditagih';

  @override
  String get dashboardLegendCollected => 'Dikumpulkan';

  @override
  String get dashboardLegendExpected => 'Diharapkan';

  @override
  String get dashboardNoData => 'Belum ada data.';

  @override
  String get dashboardStateUnknown => 'Tidak ada negara bagian';

  @override
  String get settingsAccountTitle => 'Akun';

  @override
  String get settingsAccountNote =>
      'Profil ruang kerja untuk akun ini. Proses masuk belum tersambung.';

  @override
  String get settingsBusinessTitle => 'Detail bisnis';

  @override
  String get notificationsTitle => 'Pemberitahuan';

  @override
  String get notificationsOpen => 'Buka notifikasi';

  @override
  String get notificationsEmpty => 'Tidak ada faktur yang lewat jatuh tempo.';

  @override
  String notificationsOverdue(String amount, String number) {
    return '$number sudah lewat jatuh tempo: $amount sudah jatuh tempo';
  }

  @override
  String get navStockGroup => 'Stok';

  @override
  String get navWarehouses => 'Gudang';

  @override
  String get navTransfers => 'Transfer';

  @override
  String get navDeliveriesOut => 'Pengiriman keluar';

  @override
  String get navDeliveriesIn => 'Pengiriman masuk';

  @override
  String get navPriceLists => 'Daftar harga';

  @override
  String get navMovements => 'Riwayat stok';

  @override
  String get navStockReport => 'Laporan stok';

  @override
  String get stockProductsTitle => 'Produk & layanan';

  @override
  String get stockWarehousesTitle => 'Gudang';

  @override
  String get stockTransfersTitle => 'Transfer gudang';

  @override
  String get stockDeliveriesOutTitle => 'Catatan pengiriman keluar';

  @override
  String get stockDeliveriesInTitle => 'Catatan pengiriman masuk';

  @override
  String get stockPriceListsTitle => 'Daftar harga';

  @override
  String get stockHistoryTitle => 'Riwayat stok';

  @override
  String get stockReportTitle => 'Stok tersedia';

  @override
  String get stockHistoryEmpty => 'Belum ada pergerakan stok.';

  @override
  String get stockFieldSku => 'SKU';

  @override
  String get stockFieldBarcode => 'Kode batang';

  @override
  String get stockFieldCategory => 'Kategori';

  @override
  String get stockFieldUnit => 'Satuan ukuran';

  @override
  String get stockFieldPurchasePrice => 'Harga pembelian';

  @override
  String get stockFieldTrack => 'Lacak stok';

  @override
  String get stockFieldOpeningStock => 'Pembukaan stok';

  @override
  String get stockFieldOpeningWarehouse => 'Membuka gudang stok';

  @override
  String get stockFieldCritical => 'Tingkat stok kritis';

  @override
  String get stockFieldCriticalAlert => 'Peringatan ketika stok hampir habis';

  @override
  String get stockChooseWarehouse => 'Pilih gudang';

  @override
  String get stockChooseCustomer => 'Pilih pelanggan';

  @override
  String get stockChooseProduct => 'Pilih produk';

  @override
  String get stockAddWarehouse => 'Tambahkan gudang';

  @override
  String get stockFieldWarehouseName => 'Nama gudang';

  @override
  String get stockFieldAddress => 'Alamat';

  @override
  String get stockFieldState => 'Negara Bagian';

  @override
  String get stockFieldFromWarehouse => 'Dari gudang';

  @override
  String get stockFieldToWarehouse => 'Ke gudang';

  @override
  String get stockFieldDeliveredBy => 'Dikirim oleh';

  @override
  String get stockFieldReceivedBy => 'Diterima oleh';

  @override
  String get stockFieldIssueDate => 'Tanggal';

  @override
  String get stockCreateTransfer => 'Buat transfer';

  @override
  String get stockFieldShipFrom => 'Dikirim dari gudang';

  @override
  String get stockFieldReceiveInto => 'Terima ke gudang';

  @override
  String get stockFieldCustomer => 'Pelanggan';

  @override
  String get stockFieldCounterpartyOut => 'Nama pelanggan';

  @override
  String get stockFieldCounterpartyIn => 'Nama pemasok';

  @override
  String get stockFieldTitle => 'Judul';

  @override
  String get stockFieldShipAddress => 'Alamat pengiriman';

  @override
  String get stockFieldCity => 'Kota';

  @override
  String get stockFieldZip => 'Kode pos';

  @override
  String get stockFieldDeliveryMethod => 'Metode pengiriman';

  @override
  String get stockMethodCarrier => 'Pembawa';

  @override
  String get stockMethodCourier => 'Kurir';

  @override
  String get stockFieldDriver => 'Nama pengemudi';

  @override
  String get stockFieldVehiclePlate => 'Plat kendaraan';

  @override
  String get stockCreateDeliveryOut => 'Buat catatan pengiriman keluar';

  @override
  String get stockCreateDeliveryIn => 'Buat catatan pengiriman masuk';

  @override
  String get stockFieldListName => 'Nama daftar harga';

  @override
  String get stockFieldScope => 'Diskon berlaku untuk';

  @override
  String get stockScopeAll => 'Semua produk';

  @override
  String get stockScopeCategory => 'Kategori';

  @override
  String get stockScopeSelected => 'Produk pilihan';

  @override
  String get stockFieldBulkDiscount => 'Diskon %';

  @override
  String get stockColSelect => 'Select';

  @override
  String get stockColDiscount => 'Diskon %';

  @override
  String get stockColNewPrice => 'Harga baru';

  @override
  String get stockCreatePriceList => 'Buat daftar harga';

  @override
  String get stockColProduct => 'Produk';

  @override
  String get stockColQuantity => 'Kuantitas';

  @override
  String get stockAddLine => 'Tambahkan baris';

  @override
  String get stockColNumber => 'Nomor';

  @override
  String get stockColDate => 'Tanggal';

  @override
  String get stockColFrom => 'From';

  @override
  String get stockColTo => 'To';

  @override
  String get stockColMovement => 'Gerakan';

  @override
  String get stockColWarehouse => 'Gudang';

  @override
  String get stockColCounterparty => 'Pelanggan / pemasok';

  @override
  String get stockColSku => 'SKU';

  @override
  String get stockColProductCode => 'Produk';

  @override
  String get stockColOnHand => 'Di tangan';

  @override
  String get stockColCostValue => 'Nilai biaya';

  @override
  String get stockColSaleValue => 'Nilai jual';

  @override
  String get stockColProfit => 'Potensi keuntungan';

  @override
  String get stockTotalSaleValue => 'Perkiraan nilai penjualan';

  @override
  String get stockTotalCostValue => 'Perkiraan nilai biaya';

  @override
  String get stockTotalProfit => 'Potensi keuntungan';

  @override
  String get stockUnitEach => 'Masing-masing';

  @override
  String get stockUnitBox => 'Kotak';

  @override
  String get stockUnitPair => 'Pasangan';

  @override
  String get stockUnitPound => 'Pon';

  @override
  String get stockUnitKilogram => 'Kilogram';

  @override
  String get stockUnitLiter => 'Liter';

  @override
  String get stockUnitHour => 'Jam';

  @override
  String get stockTypeOpening => 'Pembukaan stok';

  @override
  String get stockTypeDeliveryOut => 'Pengiriman keluar';

  @override
  String get stockTypeDeliveryIn => 'Pengiriman masuk';

  @override
  String get stockTypeTransferOut => 'Transfer keluar';

  @override
  String get stockTypeTransferIn => 'Transfer masuk';

  @override
  String get navCash => 'Uang tunai & bank';

  @override
  String get navTemplates => 'Templat';

  @override
  String get cashTitle => 'Uang tunai & bank';

  @override
  String get cashReportTitle => 'Laporan uang tunai/bank';

  @override
  String get cashAccountsTitle => 'Akun';

  @override
  String get cashPeriodDay => 'Hari';

  @override
  String get cashPeriodWeek => 'Minggu';

  @override
  String get cashPeriodMonth => 'Bulan';

  @override
  String get cashPeriodYear => 'Tahun';

  @override
  String get cashTotalInflow => 'Jumlah uang masuk';

  @override
  String get cashTotalBalance => 'Jumlah saldo';

  @override
  String get cashColName => 'Akun';

  @override
  String get cashColType => 'Jenis';

  @override
  String get cashColInflow => 'Uang tunai';

  @override
  String get cashColBalance => 'Keseimbangan';

  @override
  String get cashReportEmpty => 'Belum ada akun.';

  @override
  String get cashTypeCash => 'Uang tunai';

  @override
  String get cashTypeBank => 'Bank';

  @override
  String get cashFieldName => 'Nama akun';

  @override
  String get cashFieldType => 'Jenis';

  @override
  String get cashFieldCurrency => 'Mata uang';

  @override
  String get cashFieldOpeningBalance => 'Saldo pembukaan';

  @override
  String get cashFieldOpeningDate => 'Tanggal pembukaan';

  @override
  String get cashAdd => 'Simpan akun';

  @override
  String get cashColCurrency => 'Mata uang';

  @override
  String get cashColOpening => 'Saldo pembukaan';

  @override
  String get cashColOpeningDate => 'Tanggal pembukaan';

  @override
  String get cashColActive => 'Aktif';

  @override
  String get cashDeactivate => 'Menonaktifkan';

  @override
  String get cashActivate => 'Aktifkan';

  @override
  String get cashEmpty => 'Belum ada akun.';

  @override
  String get templatesTitle => 'Templat dokumen';

  @override
  String get templatesTypeInvoice => 'Templat faktur';

  @override
  String get templatesTypeQuote => 'Templat kutipan';

  @override
  String get templatesFieldName => 'Nama templat';

  @override
  String get templatesFieldTitle => 'Judul dokumen';

  @override
  String get templatesFieldHeader => 'Catatan tajuk';

  @override
  String get templatesFieldFooter => 'Catatan kaki';

  @override
  String get templatesFieldTaxBreakdown => 'Tampilkan rincian pajak';

  @override
  String get templatesFieldDefault => 'Tetapkan sebagai bawaan';

  @override
  String get templatesAdd => 'Simpan templat';

  @override
  String get templatesColName => 'Templat';

  @override
  String get templatesColTitle => 'Judul';

  @override
  String get templatesColFooter => 'Catatan kaki';

  @override
  String get templatesColTaxBreakdown => 'Rincian pajak';

  @override
  String get templatesColDefault => 'Bawaan';

  @override
  String get templatesDefaultBadge => 'Bawaan';

  @override
  String get templatesMakeDefault => 'Jadikan default';

  @override
  String get templatesEmpty => 'Belum ada templat.';

  @override
  String get navQuotes => 'Kutipan';

  @override
  String get quotesTitle => 'Kutipan';

  @override
  String get quotesNew => 'Kutipan baru';

  @override
  String get quotesFormTitle => 'Kutipan baru';

  @override
  String get quotesEmpty => 'Belum ada penawaran.';

  @override
  String get quotesColNumber => 'Kutipan';

  @override
  String get quotesColCustomer => 'Pelanggan';

  @override
  String get quotesColDate => 'Tanggal';

  @override
  String get quotesColStatus => 'Status';

  @override
  String get quotesColTotal => 'Jumlah';

  @override
  String get quotesColProduct => 'Produk';

  @override
  String get quotesColDescription => 'Deskripsi';

  @override
  String get quotesColQty => 'Jumlah';

  @override
  String get quotesColUnitPrice => 'Harga satuan';

  @override
  String get quotesColTaxable => 'Kena Pajak';

  @override
  String get quotesStatusDraft => 'Draf';

  @override
  String get quotesStatusSent => 'Sent';

  @override
  String get quotesStatusAccepted => 'Diterima';

  @override
  String get quotesStatusRejected => 'Ditolak';

  @override
  String get quotesStatusConverted => 'Dikonversi menjadi faktur';

  @override
  String get quotesSend => 'Send';

  @override
  String get quotesAccept => 'Terima';

  @override
  String get quotesReject => 'Tolak';

  @override
  String get quotesConvert => 'Konversikan ke faktur';

  @override
  String get quotesConvertedNote => 'Ditagih';

  @override
  String get quotesFieldCustomer => 'Pelanggan';

  @override
  String get quotesFieldTitle => 'Judul kutipan';

  @override
  String get quotesFieldIssueDate => 'Tanggal penerbitan';

  @override
  String get quotesFieldValidUntil => 'Berlaku hingga';

  @override
  String get quotesFieldConditions => 'Kondisi';

  @override
  String get quotesAddLine => 'Tambahkan baris';

  @override
  String get quotesTotalEstimate => 'Perkiraan total';

  @override
  String get quotesSave => 'Simpan kutipan';

  @override
  String get quotesConvertedMsg => 'Dikonversi menjadi faktur';

  @override
  String get navSalesReport => 'Laporan penjualan';

  @override
  String get navCollectionsReport => 'Laporan koleksi';

  @override
  String get navIncomeReport => 'Pendapatan & pengeluaran';

  @override
  String get salesReportTitle => 'Laporan penjualan';

  @override
  String get salesReportWithTax => 'Sudah termasuk pajak';

  @override
  String get salesReportWithoutTax => 'Tidak termasuk pajak';

  @override
  String get salesReportColAmount => 'Amount';

  @override
  String get salesReportEmpty => 'Tidak ada faktur pada periode ini.';

  @override
  String get salesReportTotal => 'Jumlah';

  @override
  String get collectionsTitle => 'Laporan koleksi';

  @override
  String get collectionsUnplanned => 'Tidak direncanakan';

  @override
  String get collectionsOverdue => 'Overdue';

  @override
  String get collectionsCollected => 'Dikumpulkan dalam periode';

  @override
  String get collectionsAvgOverdue => 'Rata-rata. terlambat';

  @override
  String get collectionsDays => 'hari';

  @override
  String get collectionsColBucket => 'Ember';

  @override
  String get collectionsColCount => 'Faktur';

  @override
  String get collectionsColAmount => 'Saldo terbuka';

  @override
  String get collectionsBucketUnplanned =>
      'Tidak direncanakan (tidak ada tanggal jatuh tempo)';

  @override
  String get collectionsBucketCurrent => 'Saat ini';

  @override
  String get collectionsBucketDays130 => '1–30 hari terlambat';

  @override
  String get collectionsBucketDays3160 => '31–60 hari terlambat';

  @override
  String get collectionsBucketDays6190 => '61–90 hari terlambat';

  @override
  String get collectionsBucketDays91120 => '91–120 hari terlambat';

  @override
  String get collectionsBucketDays120Plus => '120+ hari terlambat';

  @override
  String get incomeReportTitle => 'Laporan pendapatan & pengeluaran';

  @override
  String get incomeReportIncome => 'Pendapatan (ditagih)';

  @override
  String get incomeReportCollected => 'Dikumpulkan';

  @override
  String get incomeReportExpenses => 'Biaya';

  @override
  String get incomeReportNoExpenseModule =>
      'Pelacakan biaya belum tersedia, jadi biaya tidak termasuk.';

  @override
  String get navReportsHub => 'Laporan';

  @override
  String get navGroupSales => 'Sales';

  @override
  String get navGroupFinance => 'Keuangan';

  @override
  String get navGroupStock => 'Stok';

  @override
  String get loginTitle => 'Masuk';

  @override
  String get loginSubtitle => 'Gunakan akun platform Ayanlab Anda.';

  @override
  String get loginEmail => 'E-mail';

  @override
  String get loginPassword => 'Kata sandi';

  @override
  String get loginSubmit => 'Masuk';

  @override
  String get loginSigningIn => 'Masuk…';

  @override
  String get loginFailed => 'Email atau kata sandi tidak valid.';

  @override
  String get loginLoadingPermissions => 'Memuat akses Anda…';

  @override
  String get navLogout => 'Keluar';

  @override
  String get authCreateAccount => 'Buat akun';

  @override
  String get authHaveAccount => 'Sudah punya akun? Masuk';

  @override
  String get authForgotPassword => 'Lupa kata sandi?';

  @override
  String get authForgotUsername => 'Lupa nama pengguna?';

  @override
  String get authSignupTitle => 'Buat akun Anda';

  @override
  String get authSignupSub =>
      'Administrator Anda memberikan akses Anda setelah Anda bergabung.';

  @override
  String get authFirstName => 'Nama depan';

  @override
  String get authLastName => 'Nama belakang';

  @override
  String get authPhone => 'Ponsel (AS)';

  @override
  String get authConfirmPassword => 'Konfirmasi kata sandi';

  @override
  String get authPasswordShort => 'Gunakan minimal 8 karakter.';

  @override
  String get authPasswordMismatch => 'Kata sandi tidak cocok.';

  @override
  String get authSignupDone =>
      'Akun dibuat. Periksa email Anda untuk mengonfirmasinya, lalu masuk.';

  @override
  String get authForgotTitle => 'Setel ulang kata sandi Anda';

  @override
  String get authForgotSub =>
      'Masukkan email atau ponsel Anda. Jika akun ada, kami mengirimkan tautan reset.';

  @override
  String get authSendLink => 'Kirim tautan setel ulang';

  @override
  String get authSentGeneric =>
      'Jika ada akun, kami mengirimkan instruksi ke sana. Buka tautan di email Anda, atau tempelkan kode di bawah ini.';

  @override
  String get authEmailOrPhone => 'Email atau ponsel';

  @override
  String get authBackToLogin => 'Kembali untuk masuk';

  @override
  String get authResetTitle => 'Pilih kata sandi baru';

  @override
  String get authResetSub =>
      'Tempel kode dari email Anda dan pilih kata sandi baru.';

  @override
  String get authResetToken => 'Setel ulang kode';

  @override
  String get authNewPassword => 'Kata sandi baru';

  @override
  String get authResetSubmit => 'Tetapkan kata sandi baru';

  @override
  String get authResetDone =>
      'Kata sandi diperbarui. Masuk dengan kata sandi baru Anda.';

  @override
  String get authUsernameTitle => 'Lupa nama pengguna Anda?';

  @override
  String get authUsernameSub =>
      'Masukkan email atau ponsel Anda. Kami mengirimkan email masuk Anda ke alamat yang tercatat.';

  @override
  String get authUsernameSubmit => 'Kirim nama pengguna';

  @override
  String get authUsernameSent =>
      'Jika ada akun, kami mengirimkan nama penggunanya.';

  @override
  String get authPendingAccess =>
      'Akun Anda belum memiliki akses. Minta administrator organisasi Anda untuk menetapkan peran.';

  @override
  String get customersColCompany => 'Company';

  @override
  String get customersColTaxId => 'EIN / SSN';

  @override
  String get customersColCurrency => 'Mata uang';

  @override
  String get quotesConvertUsdOnly =>
      'Hanya kuotasi USD yang dapat dikonversi untuk saat ini';

  @override
  String get quoteFormNamePlaceholder => 'mis. Penawaran lisensi tahunan';

  @override
  String get quoteFormCustomer => 'Pelanggan';

  @override
  String get quoteFormCustomerPlaceholder =>
      'Ketikkan minimal 3 huruf untuk mencari pelanggan';

  @override
  String get quoteFormCustomerHint =>
      'Cari berdasarkan nama, perusahaan, email atau nomor pajak.';

  @override
  String get quoteFormTypeMore => 'Ketikkan setidaknya 3 huruf untuk dicari.';

  @override
  String get quoteFormNoMatch =>
      'Tidak ditemukan pelanggan yang cocok. Tambahkan yang baru dari panel.';

  @override
  String get quoteFormAddNewCustomer => 'Tambahkan pelanggan baru';

  @override
  String get quoteFormChangeCustomer => 'Ubah';

  @override
  String get quoteFormTerms => 'Syarat';

  @override
  String get quoteFormTermSameDay => 'Hari yang sama';

  @override
  String quoteFormTermDays(String days) {
    return 'Bersih $days';
  }

  @override
  String get quoteFormCurrency => 'Mata uang';

  @override
  String get quoteFormChangeCurrency => 'Ubah mata uang';

  @override
  String quoteFormExchangeRate(String code) {
    return 'Nilai tukar (USD per 1 $code)';
  }

  @override
  String get quoteFormNeedRate => 'Masukkan nilai tukar untuk mata uang ini.';

  @override
  String get quoteFormConditionsPlaceholder =>
      'Masa berlaku, syarat pembayaran dan catatan lainnya untuk pelanggan.';

  @override
  String get quoteFormColAmount => 'Amount';

  @override
  String get quoteFormSubtotal => 'Subtotal';

  @override
  String get quoteFormTaxNote =>
      'Pajak penjualan (dihitung berdasarkan penghematan)';

  @override
  String get quoteFormUsdEquivalent => 'USD setara';

  @override
  String get customerDrawerTitle => 'Tambahkan informasi pelanggan';

  @override
  String get customerDrawerType => 'Jenis';

  @override
  String get customerDrawerTypeBusiness => 'Bisnis';

  @override
  String get customerDrawerTypeIndividual => 'Individu';

  @override
  String get customerDrawerTypeBusinessNote =>
      'Termasuk LLC, korporasi, kemitraan, dan semua perusahaan lainnya.';

  @override
  String get customerDrawerTypeIndividualNote =>
      'Seseorang bertindak atas namanya sendiri.';

  @override
  String get customerDrawerTaxIdEin => 'EIN';

  @override
  String get customerDrawerTaxIdSsn => 'SSN';

  @override
  String get customerDrawerTaxIdInvalid => 'Masukkan 9 digit.';

  @override
  String get customerDrawerCompanyName => 'Company name';

  @override
  String get customerDrawerShortName => 'Nama tampilan';

  @override
  String get customerDrawerFullName => 'Nama lengkap';

  @override
  String get customerDrawerPhone => 'Telepon';

  @override
  String get customerDrawerEmail => 'E-mail';

  @override
  String get customerDrawerAddress => 'Alamat';

  @override
  String get customerDrawerForeignAddress =>
      'Alamat berada di luar Amerika Serikat';

  @override
  String get customerDrawerZip => 'Kode pos';

  @override
  String get customerDrawerCity => 'Kota';

  @override
  String get customerDrawerStateCounty => 'Negara bagian, kabupaten';

  @override
  String get customerDrawerState => 'Negara Bagian';

  @override
  String get customerDrawerCounty => 'Kabupaten';

  @override
  String get customerDrawerExemption => 'Sertifikat pembebasan pajak penjualan';

  @override
  String get customerDrawerCurrency => 'Mata uang';

  @override
  String get customerDrawerRateType => 'Nilai tukar';

  @override
  String get customerDrawerRateBuy => 'Beli';

  @override
  String get customerDrawerRateSell => 'Jual';

  @override
  String get customerDrawerOk => 'Oke';

  @override
  String get commonLoading => 'Memuat…';

  @override
  String get navTransferApprovals => 'Persetujuan transfer';

  @override
  String get whTitle => 'Gudang';

  @override
  String get whAdd => 'Tambahkan gudang';

  @override
  String get whSearch => 'Cari berdasarkan nama atau alamat';

  @override
  String get whColName => 'Gudang';

  @override
  String get whColAddress => 'Alamat';

  @override
  String get whColProducts => 'Produk';

  @override
  String get whColUnits => 'Unit tersedia';

  @override
  String get whColValue => 'Nilai jual (belum termasuk pajak)';

  @override
  String get whEmpty => 'Belum ada gudang.';

  @override
  String get whNoMatch => 'Tidak ada gudang yang cocok dengan pencarian Anda.';

  @override
  String get whDefaultBadge => 'Bawaan';

  @override
  String get whInactiveBadge => 'Tidak aktif';

  @override
  String get whNewTitle => 'Gudang baru';

  @override
  String get whEditTitle => 'Edit gudang';

  @override
  String get whEdit => 'Sunting';

  @override
  String get whBack => 'Kembali';

  @override
  String get whCancel => 'Membatalkan';

  @override
  String get whSave => 'Menyimpan';

  @override
  String get whSectionInfo => 'Gudang';

  @override
  String get whFieldName => 'Nama resmi';

  @override
  String get whFieldDisplayName => 'Nama tampilan';

  @override
  String get whFieldDisplayHint =>
      'Ditampilkan dalam daftar. Biarkan kosong untuk menggunakan nama resmi.';

  @override
  String get whSectionAddress => 'Alamat';

  @override
  String get whSearchLabel => 'Alamat pencarian (Google)';

  @override
  String get whSearchPlaceholder => 'Mulai mengetik alamat jalan…';

  @override
  String get whSearchHint =>
      'Ketik minimal 3 karakter. Pilih hasil untuk mengisi kolom alamat.';

  @override
  String get whFieldAddress1 => 'Baris alamat 1';

  @override
  String get whFieldAddress2 => 'Baris alamat 2';

  @override
  String get whFieldAddress2Hint => 'Kamar, lantai, suite, dll.';

  @override
  String get whFieldCity => 'Kota';

  @override
  String get whFieldState => 'Negara Bagian';

  @override
  String get whFieldZip => 'Kode pos';

  @override
  String get whSectionMore => 'Rincian gudang';

  @override
  String get whFieldDescription => 'Deskripsi';

  @override
  String get whFieldDefault =>
      'Gudang default (digunakan bila transaksi tidak memiliki gudang)';

  @override
  String get whFieldActive => 'Aktif';

  @override
  String get whAddressHeading => 'Alamat';

  @override
  String get whNoAddress => 'Tidak ada alamat dalam catatan.';

  @override
  String get whTabProducts => 'Produk';

  @override
  String get whTabHistory => 'Riwayat stok';

  @override
  String get whColProduct => 'Nama produk';

  @override
  String get whColOnHand => 'Jumlah stok';

  @override
  String get whColCost => 'Pembelian (belum termasuk pajak)';

  @override
  String get whColSale => 'Penjualan (belum termasuk pajak)';

  @override
  String get whProductsEmpty => 'Tidak ada produk di gudang ini.';

  @override
  String get whColDate => 'Tanggal';

  @override
  String get whColMovement => 'Gerakan';

  @override
  String get whColQuantity => 'Kuantitas';

  @override
  String get whColReference => 'Reference';

  @override
  String get whHistoryEmpty => 'Belum ada pergerakan stok.';

  @override
  String get trNew => 'Pemindahan baru';

  @override
  String get trNewTitle => 'Pemindahan gudang baru';

  @override
  String get trEditTitle => 'Edit transfer gudang';

  @override
  String get trBack => 'Kembali';

  @override
  String get trEdit => 'Sunting';

  @override
  String get trPrint => 'Cetak';

  @override
  String get trSaveNew => 'Simpan transfer';

  @override
  String get trSaveEdit => 'Simpan perubahan';

  @override
  String get trApprovalsTitle => 'Persetujuan transfer';

  @override
  String get trFilterLabel => 'Filter transfer berdasarkan status';

  @override
  String get trFilterAll => 'Semua';

  @override
  String get trEmpty => 'Tidak ada transfer yang cocok dengan filter ini.';

  @override
  String get trColTitle => 'Judul';

  @override
  String get trColStatus => 'Status';

  @override
  String get trFieldTitle => 'Nama transfer';

  @override
  String get trFieldIssueDate => 'Dibuat pada';

  @override
  String get trFieldShipAt => 'Dikirim pada';

  @override
  String get trStatusInProgress => 'Sedang berlangsung';

  @override
  String get trStatusChangesRequested => 'Perubahan diminta';

  @override
  String get trStatusApproved => 'Disetujui';

  @override
  String get trStatusCompleted => 'Completed';

  @override
  String get trStatusRejected => 'Ditolak';

  @override
  String get trApprove => 'Setuju';

  @override
  String get trRequestChanges => 'Permintaan perubahan';

  @override
  String get trReject => 'Tolak';

  @override
  String get trComplete => 'Tandai sebagai terkirim (selesai)';

  @override
  String get trCompleteHint =>
      'Disetujui. Apabila barang sudah keluar dari gudang sumber, tandai transfer telah selesai untuk mengupdate stok.';

  @override
  String get trNoteLabel =>
      'Catatan (diperlukan untuk perubahan atau penolakan)';

  @override
  String get trNoteRequiredChanges => 'Jelaskan apa yang perlu diperbaiki.';

  @override
  String get trNoteRequiredReject => 'Berikan alasan penolakan transfer.';

  @override
  String get trLastNote => 'Catatan terakhir';

  @override
  String get trResubmitHint =>
      'Edit dan simpan transfer untuk dikirim kembali untuk disetujui.';

  @override
  String get trEventsHeading => 'Sejarah';

  @override
  String get trEventCreated => 'Dibuat';

  @override
  String get trEventUpdated => 'Diedit';

  @override
  String get trEventResubmitted => 'Dikirim ulang untuk disetujui';

  @override
  String get trEventApproved => 'Disetujui';

  @override
  String get trEventChangesRequested => 'Perubahan diminta';

  @override
  String get trEventRejected => 'Ditolak';

  @override
  String get trEventCompleted => 'Selesai (stok dipindahkan)';

  @override
  String get trSlipTitle => 'Slip transfer gudang';

  @override
  String get trApprovedBy => 'Disetujui pada';

  @override
  String get navDeliveryApprovals => 'Persetujuan pengiriman';

  @override
  String get whFieldCode => 'Kode gudang';

  @override
  String get whFieldCodeHint =>
      'Kode unik pendek, misalnya WH-001. Biarkan kosong untuk menghasilkan satu.';

  @override
  String get whFieldType => 'Jenis gudang';

  @override
  String get whFieldContactName => 'Hubungi orang';

  @override
  String get whFieldContactPhone => 'Hubungi telepon';

  @override
  String get whFieldNegative =>
      'Biarkan stok menjadi negatif (pengiriman tidak diblokir)';

  @override
  String get whNegativeAllowed => 'Stok negatif diperbolehkan';

  @override
  String get whTypeOwn => 'Gudang sendiri';

  @override
  String get whTypeWarehouseOnly => 'Hanya gudang';

  @override
  String get whTypeThirdParty => 'Pihak ketiga (3PL)';

  @override
  String get whTypeTransit => 'Transit / konsinyasi';

  @override
  String get dlApprovalsTitle => 'Persetujuan nota pengiriman';

  @override
  String get dlNewOut => 'Catatan pengiriman keluar baru';

  @override
  String get dlNewIn => 'Catatan pengiriman masuk baru';

  @override
  String get dlColDirection => 'Direction';

  @override
  String get dlDirOut => 'Keluar';

  @override
  String get dlDirIn => 'Masuk';

  @override
  String get dlFormOut => 'Catatan pengiriman keluar';

  @override
  String get dlFormIn => 'Catatan pengiriman masuk';

  @override
  String get dlSaveNew => 'Simpan catatan pengiriman';

  @override
  String get dlSaveEdit => 'Simpan perubahan';

  @override
  String get dlCompletedHint => 'Selesai. Pergerakan saham telah dicatat.';

  @override
  String get dlCompleteHintOut =>
      'Disetujui. Apabila barang sudah keluar dari gudang, tandai catatan selesai untuk mengurangi stok.';

  @override
  String get dlCompleteHintIn =>
      'Disetujui. Jika barang sudah sampai, tandai catatan selesai untuk menambah stok.';

  @override
  String get dlCompleteOut => 'Tandai sebagai terkirim (selesai)';

  @override
  String get dlCompleteIn => 'Tandai sebagai diterima (selesai)';

  @override
  String get dlSlipTitle => 'Catatan pengiriman';

  @override
  String get dlSignSender => 'Dikirim oleh';

  @override
  String get dlSignReceiver => 'Diterima oleh';

  @override
  String get navGroupExpenses => 'Biaya';

  @override
  String get navGroupCash => 'Uang tunai';

  @override
  String get navStockCount => 'Jumlah stok';

  @override
  String get navExpenses => 'Biaya';

  @override
  String get navSuppliers => 'Pemasok';

  @override
  String get navEmployees => 'Karyawan';

  @override
  String get navExpenseReport => 'Laporan pengeluaran';

  @override
  String get navPaymentReport => 'Laporan pembayaran';

  @override
  String get navChecks => 'Pemeriksaan';

  @override
  String get navCashBankReport => 'Laporan uang tunai & bank';

  @override
  String get navCashFlow => 'Laporan arus kas';

  @override
  String get commonEdit => 'Sunting';

  @override
  String get supTitle => 'Pemasok';

  @override
  String get supSearch => 'Cari nama, perusahaan atau EIN';

  @override
  String get supEdit => 'Edit pemasok';

  @override
  String get supNew => 'Pemasok baru';

  @override
  String get supName => 'Nama';

  @override
  String get supCompanyName => 'Company name';

  @override
  String get supType => 'Jenis';

  @override
  String get supTypeBusiness => 'Bisnis';

  @override
  String get supTypeIndividual => 'Individu';

  @override
  String get supEin => 'EIN';

  @override
  String get supSsn => 'SSN';

  @override
  String get supEmail => 'E-mail';

  @override
  String get supPhone => 'Telepon';

  @override
  String get supFax => 'Faks';

  @override
  String get supAddress => 'Alamat';

  @override
  String get supCity => 'Kota';

  @override
  String get supState => 'Negara Bagian';

  @override
  String get supZip => 'ZIP';

  @override
  String get supRouting => 'Nomor perutean';

  @override
  String get supAccount => 'Nomor rekening';

  @override
  String get supCurrency => 'Mata uang';

  @override
  String get supPriceList => 'Daftar harga';

  @override
  String get supPriceListBuy => 'Pembelian (BELI)';

  @override
  String get supPriceListSell => 'Penjualan (JUAL)';

  @override
  String get supOpeningBalance => 'Saldo pembukaan';

  @override
  String get supContacts => 'Kontak';

  @override
  String get supContactName => 'Nama kontak';

  @override
  String get supAddContact => 'Tambahkan kontak';

  @override
  String get supEmpty => 'Belum ada pemasok.';

  @override
  String get empTitle => 'Karyawan';

  @override
  String get empEdit => 'Edit karyawan';

  @override
  String get empNew => 'Karyawan baru';

  @override
  String get empFullName => 'Nama lengkap';

  @override
  String get empEmail => 'E-mail';

  @override
  String get empSsn => 'SSN';

  @override
  String get empSsnHint => 'Hanya 4 digit terakhir yang disimpan.';

  @override
  String get empRouting => 'Nomor perutean';

  @override
  String get empAccount => 'Nomor rekening';

  @override
  String get empCategory => 'Kategori';

  @override
  String get empActive => 'Aktif';

  @override
  String get empInactive => 'tidak aktif';

  @override
  String get empEmpty => 'Belum ada karyawan.';

  @override
  String get expTitle => 'Biaya';

  @override
  String get expNew => 'Pengeluaran baru';

  @override
  String get expEdit => 'Edit biaya';

  @override
  String get expFilter => 'Filter berdasarkan status pembayaran';

  @override
  String get expFilterAll => 'Semua';

  @override
  String get expTitleField => 'Judul';

  @override
  String get expSupplier => 'Pemasok';

  @override
  String get expEmployee => 'Karyawan (dibayar dari saku)';

  @override
  String get expCategory => 'Kategori';

  @override
  String get expTags => 'Tag';

  @override
  String get expDate => 'Tanggal pengeluaran';

  @override
  String get expDueDate => 'Tanggal jatuh tempo';

  @override
  String get expTotalWithTax => 'Total (termasuk pajak)';

  @override
  String get expTaxRate => 'Tarif pajak penjualan%';

  @override
  String expPreview(String subtotal, String tax) {
    return 'Subtotal $subtotal · Pajak $tax';
  }

  @override
  String get expPaymentStatus => 'Status pembayaran';

  @override
  String get expPayAccount => 'Dibayar dari akun';

  @override
  String get expPayMethod => 'Metode';

  @override
  String get expPayDate => 'Tanggal pembayaran';

  @override
  String get expPayAmount => 'Amount';

  @override
  String get expRecordPayment => 'Catatan pembayaran';

  @override
  String get expNumber => 'Tidak.';

  @override
  String get expPayee => 'Pemasok / karyawan';

  @override
  String get expStatus => 'Status';

  @override
  String get expTotal => 'Jumlah';

  @override
  String get expOpen => 'Jumlah terbuka';

  @override
  String get expSubtotal => 'Subtotal';

  @override
  String get expTax => 'Pajak penjualan';

  @override
  String get expPayments => 'Pembayaran';

  @override
  String get expNoPayments => 'Belum ada pembayaran.';

  @override
  String get expEmpty => 'Tidak ada biaya dalam tampilan ini.';

  @override
  String get expStatusUnpaid => 'Untuk membayar';

  @override
  String get expStatusPaid => 'Berbayar';

  @override
  String get expStatusEmployeePaid => 'Dibayar oleh karyawan';

  @override
  String get chkTitle => 'Pemeriksaan';

  @override
  String get chkDirection => 'Direction';

  @override
  String get chkDirReceived => 'Diterima';

  @override
  String get chkDirIssued => 'Dikeluarkan';

  @override
  String get chkNumber => 'Periksa no.';

  @override
  String get chkBank => 'Bank';

  @override
  String get chkFrom => 'Diterima dari';

  @override
  String get chkTo => 'Dikeluarkan ke';

  @override
  String get chkAmount => 'Amount';

  @override
  String get chkDueDate => 'Tanggal jatuh tempo';

  @override
  String get chkAccount => 'Akun';

  @override
  String get chkAdd => 'Tambahkan cek';

  @override
  String get chkStatus => 'Status';

  @override
  String get chkActions => 'Tindakan';

  @override
  String get chkClear => 'Bersih';

  @override
  String get chkBounce => 'Terpental';

  @override
  String get chkChooseAccount =>
      'Pilih rekening tunai tempat cek tersebut dicairkan.';

  @override
  String get chkEmpty => 'Tidak ada pemeriksaan dalam tampilan ini.';

  @override
  String get chkStatusPending => 'Pending';

  @override
  String get chkStatusCleared => 'Dibersihkan';

  @override
  String get chkStatusBounced => 'Terpental';

  @override
  String get cashMovementsTitle => 'Pergerakan uang tunai secara manual';

  @override
  String get cashAccount => 'Akun';

  @override
  String get cashDirection => 'Direction';

  @override
  String get cashDirIn => 'Masuk';

  @override
  String get cashDirOut => 'Keluar';

  @override
  String get cashAmount => 'Amount';

  @override
  String get cashDate => 'Tanggal';

  @override
  String get cashDescription => 'Deskripsi';

  @override
  String get cashAddMovement => 'Tambahkan gerakan';

  @override
  String get cashNoMovements => 'Tidak ada pergerakan untuk akun ini.';

  @override
  String get rptExpenseTitle => 'Laporan pengeluaran';

  @override
  String get rptPaymentTitle => 'Laporan pembayaran';

  @override
  String get rptCashBankTitle => 'Laporan uang tunai & bank';

  @override
  String get rptCashFlowTitle => 'Perkiraan arus kas';

  @override
  String get rptCashFlowMode => 'Periode perkiraan';

  @override
  String get rptCategory => 'Kategori';

  @override
  String get rptCount => 'Hitung';

  @override
  String get rptPaid => 'Berbayar';

  @override
  String get rptOpen => 'Open';

  @override
  String get rptTotal => 'Jumlah';

  @override
  String get rptTotalPaid => 'Jumlah yang dibayar';

  @override
  String get rptMethod => 'Metode';

  @override
  String get rptInflow => 'Aliran masuk';

  @override
  String get rptOutflow => 'Aliran keluar';

  @override
  String get rptNet => 'Bersih';

  @override
  String get rptEmpty => 'Tidak ada data untuk periode ini.';

  @override
  String get rptTodayBalance => 'Seimbang hari ini';

  @override
  String get rptOverdueReceipts => 'Penerimaan yang sudah lewat jatuh tempo';

  @override
  String get rptOverduePayments => 'Pembayaran yang telah jatuh tempo';

  @override
  String get rptTwelveWeeks => '12 minggu';

  @override
  String get rptTwelveMonths => '12 bulan';

  @override
  String get rptPeriod => 'Periode';

  @override
  String get rptReceipts => 'Kwitansi';

  @override
  String get rptPayments => 'Pembayaran';

  @override
  String get rptClosing => 'Menutup saldo';

  @override
  String get scTitle => 'Jumlah stok';

  @override
  String get scWarehouse => 'Gudang';

  @override
  String get scNote => 'Hitung catatan (opsional)';

  @override
  String get scSave => 'Simpan hitungan';

  @override
  String get scSystem => 'Jumlah sistem';

  @override
  String get scCounted => 'Jumlah terhitung';

  @override
  String get scDifference => 'Perbedaan';

  @override
  String get scEmpty => 'Tidak ada produk yang dilacak.';

  @override
  String scSaved(String lines, String net) {
    return 'Jumlah yang disimpan: $lines garis yang disesuaikan, perubahan bersih $net.';
  }

  @override
  String get pdOpen => 'Detail';

  @override
  String get pdTabStock => 'Riwayat stok';

  @override
  String get pdTabPrices => 'Riwayat harga';

  @override
  String get pdTabSales => 'Sales';

  @override
  String get pdTabPurchases => 'Pembelian';

  @override
  String get pdWhen => 'Tanggal';

  @override
  String get pdWarehouse => 'Gudang';

  @override
  String get pdType => 'Jenis';

  @override
  String get pdQuantity => 'Kuantitas';

  @override
  String get pdReference => 'Reference';

  @override
  String get pdBy => 'Oleh';

  @override
  String get pdInvoice => 'Faktur';

  @override
  String get pdUnitPrice => 'Harga satuan';

  @override
  String get pdAmount => 'Amount';

  @override
  String get pdDeliveryNote => 'Catatan pengiriman';

  @override
  String get pdCounterparty => 'Pihak lawan';

  @override
  String get pdEmpty => 'Belum ada riwayat.';

  @override
  String get quoteFormUsdPerUnit => 'USD per 1 unit';

  @override
  String get authEmailInvalid =>
      'Masukkan alamat email yang valid, misalnya nama@contoh.com.';

  @override
  String get authNameShort => 'Gunakan minimal 2 karakter.';

  @override
  String get authPhoneInvalid =>
      'Masukkan nomor ponsel AS yang valid, 10 digit.';

  @override
  String get authPasswordRules =>
      'Kata sandi harus minimal 8 karakter, dengan huruf besar, huruf kecil, dan angka.';

  @override
  String get authRuleLength => 'Minimal 8 karakter';

  @override
  String get authRuleUpper => 'Satu huruf besar';

  @override
  String get authRuleLower => 'Satu huruf kecil';

  @override
  String get authRuleDigit => 'Satu angka';

  @override
  String get authVerifyTitle => 'Verifikasi detail kontak Anda';

  @override
  String get authVerifySub =>
      'Kami mengirim kode 6 digit ke email dan ponsel Anda. Masukkan setiap kode untuk melanjutkan.';

  @override
  String get authVerifyEmailLabel => 'Email';

  @override
  String get authVerifySmsLabel => 'Ponsel';

  @override
  String get authVerifySendEmail => 'Kirim kode email';

  @override
  String get authVerifySendSms => 'Kirim kode SMS';

  @override
  String get authVerifyResend => 'Kirim kode baru';

  @override
  String get authVerifyCode => 'Kode 6 digit';

  @override
  String get authVerifyConfirm => 'Verifikasi';

  @override
  String get authVerifySent => 'Kode terkirim. Berlaku 10 menit.';

  @override
  String get authVerifyNotDelivered =>
      'Kode belum bisa dikirim sekarang. Coba lagi beberapa menit lagi.';

  @override
  String get authVerifyWrongCode =>
      'Kode salah atau sudah kedaluwarsa. Minta kode baru.';

  @override
  String get authVerifyDone => 'Terverifikasi';

  @override
  String get authVerifyContinue => 'Lanjutkan';

  @override
  String get authVerifyNeedBoth =>
      'Verifikasi email dan ponsel untuk melanjutkan.';

  @override
  String get authEmailTaken =>
      'Email ini sudah punya akun. Silakan masuk saja.';

  @override
  String get authMobileTaken =>
      'Nomor ini sudah punya akun. Silakan masuk saja.';

  @override
  String get authCheckFailed =>
      'Belum bisa memeriksa sekarang. Keluar dari kolom ini lalu coba lagi.';

  @override
  String get authRuleMatch => 'Kata sandi cocok';

  @override
  String get gsAgreeAccuracyText =>
      'Saya menyatakan bahwa informasi perusahaan yang saya masukkan akurat dan saya berwenang bertindak atas nama organisasi ini.';

  @override
  String get gsAgreeCommLink => 'Persetujuan Komunikasi Elektronik';

  @override
  String get gsAgreeCommText =>
      'Saya setuju menerima email, pesan teks, dan pemberitahuan dalam aplikasi dari Ayanlab mengenai akun dan pelaporan pajak saya.';

  @override
  String get gsAgreeEsignLink => 'Persetujuan Tanda Tangan Elektronik';

  @override
  String get gsAgreeEsignText =>
      'Saya setuju menerima dan menandatangani dokumen secara elektronik sebagaimana diuraikan dalam Persetujuan E-Sign.';

  @override
  String get gsAgreementsSub =>
      'Baca setiap dokumen dan centang untuk melanjutkan. Tombol aktif saat kelima dokumen dicentang.';

  @override
  String get gsAgreementsTitle => 'Satu langkah terakhir';

  @override
  String get gsAgreePrivacyLink => 'Pemberitahuan Privasi';

  @override
  String get gsAgreePrivacyText =>
      'Saya telah membaca Pemberitahuan Privasi dan menyetujui pemrosesan serta pembagian informasi pribadi saya sebagaimana diuraikan di dalamnya.';

  @override
  String get gsAgreeTermsLink => 'Ketentuan Layanan';

  @override
  String get gsAgreeTermsText =>
      'Saya telah membaca dan menyetujui Ketentuan Layanan.';

  @override
  String get gsBack => 'Kembali';

  @override
  String get gsCheckApproval => 'Organisasi disetujui';

  @override
  String get gsCheckCompany => 'Profil perusahaan tersimpan';

  @override
  String get gsCheckDocuments => 'Dokumen wajib sudah diunggah';

  @override
  String get gsCheckEmail => 'Email terverifikasi';

  @override
  String get gsCheckMobile => 'Ponsel terverifikasi';

  @override
  String get gsCompanySub =>
      'Masukkan detail bisnis resmi Anda seperti yang tercantum di dokumen IRS dan negara bagian.';

  @override
  String get gsCompanyTitle => 'Informasi perusahaan';

  @override
  String get gsContinue => 'Lanjutkan';

  @override
  String get gsDocOptional => 'Opsional';

  @override
  String get gsDocRequired => 'Wajib';

  @override
  String get gsDocsWebOnly =>
      'Untuk saat ini dokumen hanya diunggah di aplikasi web.';

  @override
  String get gsDocumentsNeedCompany =>
      'Simpan informasi perusahaan Anda terlebih dahulu.';

  @override
  String get gsDocumentsSub =>
      'Unggah dokumen wajib di aplikasi web, lalu kirim organisasi untuk ditinjau.';

  @override
  String get gsDocumentsTitle => 'Dokumen & persetujuan';

  @override
  String get gsEinLocked => 'EIN tidak dapat diubah setelah disetujui.';

  @override
  String get gsEntityCCorporation => 'Perseroan C';

  @override
  String get gsEntityLLC => 'Perseroan terbatas (LLC)';

  @override
  String get gsEntityNonprofit => 'Organisasi nirlaba';

  @override
  String get gsEntityPartnership => 'Persekutuan';

  @override
  String get gsEntitySCorporation => 'Perseroan S';

  @override
  String get gsEntitySoleProprietorship => 'Usaha perseorangan';

  @override
  String get gsErrEin => 'Masukkan EIN 9 digit, misalnya 12-3456789.';

  @override
  String get gsErrEmail => 'Masukkan alamat email yang valid.';

  @override
  String gsErrLength(int min, int max) {
    return 'Masukkan $min sampai $max karakter.';
  }

  @override
  String get gsErrPercent => 'Masukkan bilangan bulat dari 1 sampai 100.';

  @override
  String get gsErrPhone => 'Masukkan nomor telepon AS 10 digit yang valid.';

  @override
  String get gsErrRequired => 'Kolom ini wajib diisi.';

  @override
  String get gsErrUrl => 'Mulai dengan http:// atau https://';

  @override
  String get gsErrZip => 'Masukkan kode pos 5 digit atau ZIP+4.';

  @override
  String get gsFAddress1 => 'Alamat jalan';

  @override
  String get gsFAddress2 => 'Suite / unit (opsional)';

  @override
  String get gsFBusinessEmail => 'Email bisnis (opsional)';

  @override
  String get gsFCity => 'Kota';

  @override
  String get gsFDba => 'DBA / nama dagang (opsional)';

  @override
  String get gsFEin => 'EIN (Nomor Identifikasi Pemberi Kerja)';

  @override
  String get gsFEntityType => 'Jenis entitas';

  @override
  String get gsFIndustry => 'Industri (opsional)';

  @override
  String get gsFLegalName => 'Nama bisnis resmi';

  @override
  String get gsFOwnerName => 'Nama lengkap';

  @override
  String get gsFOwnerPercent => 'Persentase kepemilikan';

  @override
  String get gsFOwnerTitle =>
      'Jabatan (misalnya Owner, CEO, atau Managing Member)';

  @override
  String get gsFPhone => 'Telepon bisnis (AS)';

  @override
  String get gsFState => 'Negara bagian';

  @override
  String get gsFStateFormed => 'Negara bagian pendirian';

  @override
  String get gsFWebsite => 'Situs web (opsional)';

  @override
  String get gsFZip => 'Kode pos';

  @override
  String get gsHomeOpening =>
      'Semua sudah disetujui. Ruang kerja terbuka saat aplikasi dibuka lagi.';

  @override
  String get gsHomeSub =>
      'Selesaikan langkah-langkah ini. Halaman lain terbuka setelah semuanya selesai.';

  @override
  String gsHomeTitle(String name) {
    return 'Selamat datang, $name';
  }

  @override
  String get gsHomeWaiting =>
      'Organisasi Anda menunggu persetujuan. Akses diberikan segera setelah disetujui.';

  @override
  String get gsLockedHint =>
      'Terbuka setelah email, ponsel, dan perusahaan terverifikasi dan disetujui';

  @override
  String get gsNavCompany => 'Perusahaan';

  @override
  String get gsNavDocuments => 'Dokumen & persetujuan';

  @override
  String get gsNavHome => 'Mulai';

  @override
  String get gsNavProfile => 'Profil';

  @override
  String get gsNavVerifyEmail => 'Verifikasi email';

  @override
  String get gsNavVerifyMobile => 'Verifikasi ponsel';

  @override
  String get gsNo => 'Tidak';

  @override
  String get gsOpen => 'Buka';

  @override
  String get gsProfileName => 'Nama';

  @override
  String get gsProfileOrg => 'Organisasi';

  @override
  String get gsProfileSub => 'Detail akun dan status verifikasi Anda.';

  @override
  String get gsProfileTitle => 'Profil';

  @override
  String gsReviewStatus(String status) {
    return 'Status tinjauan: $status';
  }

  @override
  String get gsSaveContinue => 'Simpan dan lanjutkan';

  @override
  String get gsSectionAddress => 'Alamat bisnis';

  @override
  String get gsSectionContact => 'Kontak';

  @override
  String get gsSectionOwner => 'Pemilik atau penandatangan';

  @override
  String get gsStepAgreements => '3. Perjanjian';

  @override
  String get gsStepCompany => '2. Perusahaan';

  @override
  String get gsSubmitReview => 'Kirim untuk ditinjau';

  @override
  String get gsVerifyEmailLabel => 'Email';

  @override
  String get gsVerifyEmailSub =>
      'Masukkan kode 6 digit yang kami kirim ke email Anda.';

  @override
  String get gsVerifyMobileLabel => 'Ponsel';

  @override
  String get gsVerifyMobileSub =>
      'Masukkan kode 6 digit yang kami kirim ke ponsel Anda.';

  @override
  String get gsYes => 'Ya';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get gsStepOrg => '1. Organisasi';

  @override
  String get gsOrgTitle => 'Pilih organisasi Anda';

  @override
  String get gsOrgSub =>
      'Bergabung dengan perusahaan yang sudah memakai Ayanlab, atau buat organisasi baru. Bergabung memerlukan persetujuan admin.';

  @override
  String get gsOrgJoinTitle => 'Bergabung dengan organisasi yang ada';

  @override
  String get gsOrgSearchHint => 'Nama atau kode organisasi';

  @override
  String get gsOrgSearch => 'Cari';

  @override
  String get gsOrgNone =>
      'Tidak ada organisasi yang disetujui yang cocok dengan pencarian Anda.';

  @override
  String get gsOrgRequest => 'Minta bergabung';

  @override
  String get gsOrgCreateTitle => 'Buat organisasi baru';

  @override
  String get gsOrgCreateSub =>
      'Anda akan menjadi admin organisasi. Selanjutnya Anda mengisi detail perusahaan.';

  @override
  String get gsOrgCreateButton => 'Buat organisasi';

  @override
  String gsJoinedPending(String name) {
    return 'Permintaan Anda untuk bergabung dengan $name telah dikirim. Akses dibuka setelah admin menyetujuinya.';
  }

  @override
  String get gsCompanyJoinedNote =>
      'Hanya admin organisasi Anda yang dapat mengubah detail perusahaannya.';

  @override
  String get gsCompanyEditSub =>
      'Perbarui detail bisnis resmi Anda. Perubahan diperiksa sesuai aturan platform.';

  @override
  String get gsSaveChanges => 'Simpan perubahan';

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
