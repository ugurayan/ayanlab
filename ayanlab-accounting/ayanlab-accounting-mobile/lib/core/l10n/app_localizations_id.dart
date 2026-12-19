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
}
