// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Contabilidad Ayanlab';

  @override
  String get appTagline =>
      'Impuesto sobre las ventas para pequeñas empresas estadounidenses';

  @override
  String get commonLanguage => 'Language';

  @override
  String get commonUnexpectedError =>
      'Algo salió mal. Por favor inténtalo de nuevo.';

  @override
  String get commonSave => 'Ahorrar';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonRemove => 'Remove';

  @override
  String get commonAdd => 'Añadir';

  @override
  String get commonSelect => 'Select';

  @override
  String get commonYes => 'Sí';

  @override
  String get commonNo => 'No';

  @override
  String get commonNone => '—';

  @override
  String get commonOnFile => 'En archivo';

  @override
  String get navDashboard => 'Panel de control';

  @override
  String get navInvoices => 'Facturas';

  @override
  String get navCustomers => 'Clientes';

  @override
  String get navProducts => 'Productos';

  @override
  String get navReports => 'Impuesto sobre las ventas';

  @override
  String get navSettings => 'Configuración';

  @override
  String get dashboardTitle => 'Panel de control';

  @override
  String get dashboardOpenReceivable => 'Cuentas por cobrar abiertas';

  @override
  String get dashboardOpenInvoices => 'Facturas impagas';

  @override
  String get dashboardTaxCollected =>
      'Impuestos recaudados (todas las facturas)';

  @override
  String get statusDraft => 'Borrador';

  @override
  String get statusSent => 'Sent';

  @override
  String get statusPartiallyPaid => 'Pago parcial';

  @override
  String get statusPaid => 'Pagado';

  @override
  String get statusVoid => 'Vacío';

  @override
  String get invoicesTitle => 'Facturas';

  @override
  String get invoicesNew => 'Nueva factura';

  @override
  String get invoicesColNumber => 'No.';

  @override
  String get invoicesColDate => 'Fecha';

  @override
  String get invoicesColState => 'Estado';

  @override
  String get invoicesColStatus => 'Estado';

  @override
  String get invoicesColTax => 'Impuestos';

  @override
  String get invoicesColTotal => 'Total';

  @override
  String get invoicesColBalance => 'Equilibrio';

  @override
  String get invoicesEmpty => 'Aún no hay facturas.';

  @override
  String get invoicesSend => 'Send';

  @override
  String get invoicesRecordPayment => 'Registrar pago';

  @override
  String get invoicesPaymentAmountPrompt => 'Monto del pago';

  @override
  String get invoiceFormTitle => 'Nueva factura';

  @override
  String get invoiceFormCustomer => 'Cliente';

  @override
  String get invoiceFormIssueDate => 'Fecha de la factura';

  @override
  String get invoiceFormColProduct => 'Producto';

  @override
  String get invoiceFormColDescription => 'Descripción';

  @override
  String get invoiceFormColQty => 'Cantidad';

  @override
  String get invoiceFormColUnitPrice => 'Precio unitario';

  @override
  String get invoiceFormColTaxable => 'Sujeto a impuestos';

  @override
  String get invoiceFormAddLine => 'Agregar línea';

  @override
  String get invoiceFormRemoveLine => 'Remove';

  @override
  String get invoiceFormSubtotal => 'Subtotal';

  @override
  String get invoiceFormStateTax => 'Impuesto estatal';

  @override
  String get invoiceFormLocalTax => 'Impuesto local';

  @override
  String get invoiceFormTotal => 'Total';

  @override
  String get invoiceFormTaxHint =>
      'Seleccione un cliente para calcular el impuesto.';

  @override
  String get invoiceFormSaveDraft => 'Guardar como borrador';

  @override
  String get invoiceFormDiscard => 'Descartar';

  @override
  String get customersTitle => 'Clientes';

  @override
  String get customersAdd => 'Agregar cliente';

  @override
  String get customersFieldName => 'Nombre';

  @override
  String get customersFieldEmail => 'Correo electrónico';

  @override
  String get customersFieldShipState => 'Estado de envío';

  @override
  String get customersFieldShipCity => 'Ciudad de envío';

  @override
  String get customersFieldShipZip => 'Código postal';

  @override
  String get customersFieldExemption => 'Certificado de exención';

  @override
  String get customersColName => 'Nombre';

  @override
  String get customersColEmail => 'Correo electrónico';

  @override
  String get customersColShipState => 'Estado de envío';

  @override
  String get customersColExempt => 'Exento';

  @override
  String get productsTitle => 'Productos';

  @override
  String get productsAdd => 'Agregar producto';

  @override
  String get productsFieldName => 'Nombre';

  @override
  String get productsFieldUnitPrice => 'Precio unitario';

  @override
  String get productsFieldTaxable => 'Sujeto a impuestos';

  @override
  String get productsColName => 'Nombre';

  @override
  String get productsColUnitPrice => 'Precio unitario';

  @override
  String get productsColTaxable => 'Sujeto a impuestos';

  @override
  String get reportsTitle => 'Informe de impuestos sobre las ventas';

  @override
  String get reportsFrom => 'From';

  @override
  String get reportsTo => 'To';

  @override
  String get reportsRun => 'Obtener informe';

  @override
  String get reportsColState => 'Estado';

  @override
  String get reportsColInvoices => 'Facturas';

  @override
  String get reportsColSales => 'Sales';

  @override
  String get reportsColStateTax => 'Impuesto estatal';

  @override
  String get reportsColLocalTax => 'Impuesto local';

  @override
  String get reportsColTotalTax => 'Impuesto total';

  @override
  String get reportsEmpty => 'No hay datos para este período.';

  @override
  String get settingsTitle => 'Configuración empresarial';

  @override
  String get settingsNote =>
      'Elija los estados donde debe cobrar el impuesto sobre las ventas.';

  @override
  String get settingsFieldName => 'Nombre de la empresa';

  @override
  String get settingsFieldState => 'Estado de origen (2 letras)';

  @override
  String get settingsFieldNexus =>
      'Estados de impuestos sobre las ventas (separados por comas)';

  @override
  String settingsSaved(String name, String nexus, String state) {
    return 'Guardado: $name · $state · estados de impuestos sobre las ventas: $nexus';
  }

  @override
  String get invoiceFormProductOptional => 'Producto (opcional)';

  @override
  String get invoiceFormSaving => 'Guardando…';

  @override
  String mobilePaymentRecorded(String amount, String number) {
    return '$number: $amount recogido';
  }

  @override
  String mobileLoadFailed(String error) {
    return 'No se pudo cargar: $error';
  }

  @override
  String mobileInvoiceSubtitle(String date, String state, String tax) {
    return '$date · $state · impuestos $tax';
  }

  @override
  String get dashboardPanelReceivables => 'Cuentas por cobrar';

  @override
  String get dashboardPanelTax => 'Impuesto sobre las ventas';

  @override
  String get dashboardGaugeCollected => 'Recogido';

  @override
  String get dashboardGaugeOverdue => 'Overdue';

  @override
  String get dashboardStatUnpaid => 'Saldo impago';

  @override
  String get dashboardStatOverdue => 'Saldo vencido';

  @override
  String get dashboardStatInvoices => 'Facturas emitidas';

  @override
  String get dashboardStatTax => 'Impuesto sobre facturas emitidas';

  @override
  String get dashboardPanelCollections => 'Colecciones esperadas';

  @override
  String get dashboardPanelMonthly => 'Facturado vs cobrado';

  @override
  String get dashboardPanelTaxStates => 'Impuesto sobre las ventas por estado';

  @override
  String get dashboardKpiOverdue => 'Overdue';

  @override
  String get dashboardKpiCollected => 'Recogido';

  @override
  String get dashboardKpiUnpaid => 'Sin pagar';

  @override
  String get dashboardChartWeekTitle =>
      'Próximas 12 semanas, antes de la fecha prevista';

  @override
  String get dashboardChartOverdueBucket => 'Overdue';

  @override
  String get dashboardLegendInvoiced => 'Facturado';

  @override
  String get dashboardLegendCollected => 'Recogido';

  @override
  String get dashboardLegendExpected => 'Esperado';

  @override
  String get dashboardNoData => 'Aún no hay datos.';

  @override
  String get dashboardStateUnknown => 'Sin estado';

  @override
  String get settingsAccountTitle => 'Cuenta';

  @override
  String get settingsAccountNote =>
      'Perfil del espacio de trabajo para esta cuenta. El inicio de sesión aún no está conectado.';

  @override
  String get settingsBusinessTitle => 'Detalles comerciales';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsOpen => 'Notificaciones abiertas';

  @override
  String get notificationsEmpty => 'Sin facturas vencidas.';

  @override
  String notificationsOverdue(String amount, String number) {
    return '$number está vencido: $amount vencido';
  }

  @override
  String get navStockGroup => 'Valores';

  @override
  String get navWarehouses => 'Almacenes';

  @override
  String get navTransfers => 'Transferencias';

  @override
  String get navDeliveriesOut => 'Entregas salientes';

  @override
  String get navDeliveriesIn => 'Entregas entrantes';

  @override
  String get navPriceLists => 'Listas de precios';

  @override
  String get navMovements => 'Historial de acciones';

  @override
  String get navStockReport => 'Informe de existencias';

  @override
  String get stockProductsTitle => 'Productos y servicios';

  @override
  String get stockWarehousesTitle => 'Almacenes';

  @override
  String get stockTransfersTitle => 'Traslados de almacén';

  @override
  String get stockDeliveriesOutTitle => 'Albaranes de salida';

  @override
  String get stockDeliveriesInTitle => 'Albaranes de entrega entrantes';

  @override
  String get stockPriceListsTitle => 'Listas de precios';

  @override
  String get stockHistoryTitle => 'Historial de acciones';

  @override
  String get stockReportTitle => 'Existencias disponibles';

  @override
  String get stockHistoryEmpty => 'Aún no hay movimientos de stock.';

  @override
  String get stockFieldSku => 'SKU';

  @override
  String get stockFieldBarcode => 'Código de barras';

  @override
  String get stockFieldCategory => 'Category';

  @override
  String get stockFieldUnit => 'Unidad de medida';

  @override
  String get stockFieldPurchasePrice => 'Precio de compra';

  @override
  String get stockFieldTrack => 'Seguimiento de existencias';

  @override
  String get stockFieldOpeningStock => 'Stock de apertura';

  @override
  String get stockFieldOpeningWarehouse => 'Apertura de almacén de stock';

  @override
  String get stockFieldCritical => 'Nivel de existencias crítico';

  @override
  String get stockFieldCriticalAlert => 'Alerta cuando el stock es bajo';

  @override
  String get stockChooseWarehouse => 'Elegir almacén';

  @override
  String get stockChooseCustomer => 'Elegir cliente';

  @override
  String get stockChooseProduct => 'Elegir producto';

  @override
  String get stockAddWarehouse => 'Agregar almacén';

  @override
  String get stockFieldWarehouseName => 'Nombre del almacén';

  @override
  String get stockFieldAddress => 'Dirección';

  @override
  String get stockFieldState => 'Estado';

  @override
  String get stockFieldFromWarehouse => 'Desde almacén';

  @override
  String get stockFieldToWarehouse => 'Al almacén';

  @override
  String get stockFieldDeliveredBy => 'Entregado por';

  @override
  String get stockFieldReceivedBy => 'Recibido por';

  @override
  String get stockFieldIssueDate => 'Fecha';

  @override
  String get stockCreateTransfer => 'Crear transferencia';

  @override
  String get stockFieldShipFrom => 'Envío desde almacén';

  @override
  String get stockFieldReceiveInto => 'Recibir en almacén';

  @override
  String get stockFieldCustomer => 'Cliente';

  @override
  String get stockFieldCounterpartyOut => 'Nombre del cliente';

  @override
  String get stockFieldCounterpartyIn => 'Nombre del proveedor';

  @override
  String get stockFieldTitle => 'Título';

  @override
  String get stockFieldShipAddress => 'Dirección de envío';

  @override
  String get stockFieldCity => 'ciudad';

  @override
  String get stockFieldZip => 'Código postal';

  @override
  String get stockFieldDeliveryMethod => 'Método de envío';

  @override
  String get stockMethodCarrier => 'Portador';

  @override
  String get stockMethodCourier => 'Mensajería';

  @override
  String get stockFieldDriver => 'Nombre del conductor';

  @override
  String get stockFieldVehiclePlate => 'Placa del vehículo';

  @override
  String get stockCreateDeliveryOut => 'Crear albarán de entrega saliente';

  @override
  String get stockCreateDeliveryIn => 'Crear albarán de entrega entrante';

  @override
  String get stockFieldListName => 'Nombre de la lista de precios';

  @override
  String get stockFieldScope => 'El descuento se aplica a';

  @override
  String get stockScopeAll => 'Todos los productos';

  @override
  String get stockScopeCategory => 'Una categoría';

  @override
  String get stockScopeSelected => 'Productos seleccionados';

  @override
  String get stockFieldBulkDiscount => '% de descuento';

  @override
  String get stockColSelect => 'Select';

  @override
  String get stockColDiscount => '% de descuento';

  @override
  String get stockColNewPrice => 'Nuevo precio';

  @override
  String get stockCreatePriceList => 'Crear lista de precios';

  @override
  String get stockColProduct => 'Producto';

  @override
  String get stockColQuantity => 'Cantidad';

  @override
  String get stockAddLine => 'Agregar línea';

  @override
  String get stockColNumber => 'Número';

  @override
  String get stockColDate => 'Fecha';

  @override
  String get stockColFrom => 'From';

  @override
  String get stockColTo => 'To';

  @override
  String get stockColMovement => 'Movimiento';

  @override
  String get stockColWarehouse => 'Almacén';

  @override
  String get stockColCounterparty => 'Cliente/proveedor';

  @override
  String get stockColSku => 'SKU';

  @override
  String get stockColProductCode => 'Producto';

  @override
  String get stockColOnHand => 'En mano';

  @override
  String get stockColCostValue => 'Valor de costo';

  @override
  String get stockColSaleValue => 'Valor de venta';

  @override
  String get stockColProfit => 'Beneficio potencial';

  @override
  String get stockTotalSaleValue => 'Valor de ventas estimado';

  @override
  String get stockTotalCostValue => 'Valor de costo estimado';

  @override
  String get stockTotalProfit => 'Beneficio potencial';

  @override
  String get stockUnitEach => 'Cada uno';

  @override
  String get stockUnitBox => 'Caja';

  @override
  String get stockUnitPair => 'Par';

  @override
  String get stockUnitPound => 'Libra';

  @override
  String get stockUnitKilogram => 'Kilogramo';

  @override
  String get stockUnitLiter => 'Litro';

  @override
  String get stockUnitHour => 'Hora';

  @override
  String get stockTypeOpening => 'Stock de apertura';

  @override
  String get stockTypeDeliveryOut => 'Entrega saliente';

  @override
  String get stockTypeDeliveryIn => 'Entrega entrante';

  @override
  String get stockTypeTransferOut => 'Transferir';

  @override
  String get stockTypeTransferIn => 'Transferir en';

  @override
  String get navCash => 'Efectivo y bancos';

  @override
  String get navTemplates => 'Plantillas';

  @override
  String get cashTitle => 'Efectivo y bancos';

  @override
  String get cashReportTitle => 'Informe de caja/banco';

  @override
  String get cashAccountsTitle => 'Cuentas';

  @override
  String get cashPeriodDay => 'Día';

  @override
  String get cashPeriodWeek => 'Semana';

  @override
  String get cashPeriodMonth => 'Mes';

  @override
  String get cashPeriodYear => 'Año';

  @override
  String get cashTotalInflow => 'Total efectivo ingresado';

  @override
  String get cashTotalBalance => 'Saldo total';

  @override
  String get cashColName => 'Cuenta';

  @override
  String get cashColType => 'Type';

  @override
  String get cashColInflow => 'Cobrar';

  @override
  String get cashColBalance => 'Equilibrio';

  @override
  String get cashReportEmpty => 'Aún no hay cuentas.';

  @override
  String get cashTypeCash => 'Efectivo';

  @override
  String get cashTypeBank => 'Banco';

  @override
  String get cashFieldName => 'Nombre de cuenta';

  @override
  String get cashFieldType => 'Type';

  @override
  String get cashFieldCurrency => 'Currency';

  @override
  String get cashFieldOpeningBalance => 'Saldo inicial';

  @override
  String get cashFieldOpeningDate => 'Fecha de apertura';

  @override
  String get cashAdd => 'Guardar cuenta';

  @override
  String get cashColCurrency => 'Currency';

  @override
  String get cashColOpening => 'Saldo inicial';

  @override
  String get cashColOpeningDate => 'Fecha de apertura';

  @override
  String get cashColActive => 'Activo';

  @override
  String get cashDeactivate => 'Desactivar';

  @override
  String get cashActivate => 'Activar';

  @override
  String get cashEmpty => 'Aún no hay cuentas.';

  @override
  String get templatesTitle => 'Plantillas de documentos';

  @override
  String get templatesTypeInvoice => 'Plantillas de facturas';

  @override
  String get templatesTypeQuote => 'Plantillas de cotizaciones';

  @override
  String get templatesFieldName => 'Nombre de la plantilla';

  @override
  String get templatesFieldTitle => 'Título del documento';

  @override
  String get templatesFieldHeader => 'Nota de encabezado';

  @override
  String get templatesFieldFooter => 'Nota al pie de página';

  @override
  String get templatesFieldTaxBreakdown => 'Mostrar desglose de impuestos';

  @override
  String get templatesFieldDefault => 'Establecer como predeterminado';

  @override
  String get templatesAdd => 'Guardar plantilla';

  @override
  String get templatesColName => 'Plantilla';

  @override
  String get templatesColTitle => 'Título';

  @override
  String get templatesColFooter => 'Nota al pie de página';

  @override
  String get templatesColTaxBreakdown => 'Desglose de impuestos';

  @override
  String get templatesColDefault => 'Predeterminado';

  @override
  String get templatesDefaultBadge => 'Predeterminado';

  @override
  String get templatesMakeDefault => 'Establecer como predeterminado';

  @override
  String get templatesEmpty => 'Aún no hay plantillas.';

  @override
  String get navQuotes => 'Citas';

  @override
  String get quotesTitle => 'Citas';

  @override
  String get quotesNew => 'Nueva cotización';

  @override
  String get quotesFormTitle => 'Nueva cotización';

  @override
  String get quotesEmpty => 'Sin comillas todavía.';

  @override
  String get quotesColNumber => 'Cita';

  @override
  String get quotesColCustomer => 'Cliente';

  @override
  String get quotesColDate => 'Fecha';

  @override
  String get quotesColStatus => 'Estado';

  @override
  String get quotesColTotal => 'Total';

  @override
  String get quotesColProduct => 'Producto';

  @override
  String get quotesColDescription => 'Descripción';

  @override
  String get quotesColQty => 'Cantidad';

  @override
  String get quotesColUnitPrice => 'Precio unitario';

  @override
  String get quotesColTaxable => 'Sujeto a impuestos';

  @override
  String get quotesStatusDraft => 'Borrador';

  @override
  String get quotesStatusSent => 'Sent';

  @override
  String get quotesStatusAccepted => 'Accepted';

  @override
  String get quotesStatusRejected => 'Rejected';

  @override
  String get quotesStatusConverted => 'Convertido a factura';

  @override
  String get quotesSend => 'Send';

  @override
  String get quotesAccept => 'Accept';

  @override
  String get quotesReject => 'Reject';

  @override
  String get quotesConvert => 'Convertir a factura';

  @override
  String get quotesConvertedNote => 'Facturado';

  @override
  String get quotesFieldCustomer => 'Cliente';

  @override
  String get quotesFieldTitle => 'Título de la cita';

  @override
  String get quotesFieldIssueDate => 'Fecha de emisión';

  @override
  String get quotesFieldValidUntil => 'Válido hasta';

  @override
  String get quotesFieldConditions => 'Condiciones';

  @override
  String get quotesAddLine => 'Agregar línea';

  @override
  String get quotesTotalEstimate => 'Total estimado';

  @override
  String get quotesSave => 'Guardar cotización';

  @override
  String get quotesConvertedMsg => 'Convertido a factura';

  @override
  String get navSalesReport => 'Informe de ventas';

  @override
  String get navCollectionsReport => 'Informe de cobranzas';

  @override
  String get navIncomeReport => 'Ingresos y gastos';

  @override
  String get salesReportTitle => 'Informe de ventas';

  @override
  String get salesReportWithTax => 'Impuestos incluidos';

  @override
  String get salesReportWithoutTax => 'Impuestos excluidos';

  @override
  String get salesReportColAmount => 'Amount';

  @override
  String get salesReportEmpty => 'No hay facturas en este período.';

  @override
  String get salesReportTotal => 'Total';

  @override
  String get collectionsTitle => 'Informe de cobranzas';

  @override
  String get collectionsUnplanned => 'No planificado';

  @override
  String get collectionsOverdue => 'Overdue';

  @override
  String get collectionsCollected => 'Recogido en periodo';

  @override
  String get collectionsAvgOverdue => 'Promedio. vencido';

  @override
  String get collectionsDays => 'días';

  @override
  String get collectionsColBucket => 'Cubo';

  @override
  String get collectionsColCount => 'Facturas';

  @override
  String get collectionsColAmount => 'Saldo abierto';

  @override
  String get collectionsBucketUnplanned =>
      'No planificado (sin fecha de vencimiento)';

  @override
  String get collectionsBucketCurrent => 'Actual';

  @override
  String get collectionsBucketDays130 => '1–30 días de retraso';

  @override
  String get collectionsBucketDays3160 => '31–60 días de retraso';

  @override
  String get collectionsBucketDays6190 => '61–90 días de retraso';

  @override
  String get collectionsBucketDays91120 => '91–120 días de retraso';

  @override
  String get collectionsBucketDays120Plus => '120+ días de retraso';

  @override
  String get incomeReportTitle => 'Informe de ingresos y gastos';

  @override
  String get incomeReportIncome => 'Ingresos (facturados)';

  @override
  String get incomeReportCollected => 'Recogido';

  @override
  String get incomeReportExpenses => 'Gastos';

  @override
  String get incomeReportNoExpenseModule =>
      'El seguimiento de gastos aún no está disponible, por lo que los gastos no están incluidos.';

  @override
  String get navReportsHub => 'Reportes';

  @override
  String get navGroupSales => 'Sales';

  @override
  String get navGroupFinance => 'Finanzas';

  @override
  String get navGroupStock => 'Valores';

  @override
  String get loginTitle => 'Iniciar sesión';

  @override
  String get loginSubtitle => 'Utilice su cuenta de la plataforma Ayanlab.';

  @override
  String get loginEmail => 'Correo electrónico';

  @override
  String get loginPassword => 'Contraseña';

  @override
  String get loginSubmit => 'Iniciar sesión';

  @override
  String get loginSigningIn => 'Iniciando sesión…';

  @override
  String get loginFailed => 'Correo electrónico o contraseña no válidos.';

  @override
  String get loginLoadingPermissions => 'Cargando tu acceso…';

  @override
  String get navLogout => 'desconectar';

  @override
  String get authCreateAccount => 'Crear una cuenta';

  @override
  String get authHaveAccount => '¿Ya tienes una cuenta? Iniciar sesión';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authForgotUsername => '¿Olvidaste tu nombre de usuario?';

  @override
  String get authSignupTitle => 'Crea tu cuenta';

  @override
  String get authSignupSub =>
      'Su administrador asigna su acceso después de unirse.';

  @override
  String get authFirstName => 'Nombre de pila';

  @override
  String get authLastName => 'Apellido';

  @override
  String get authPhone => 'Teléfono móvil (EE.UU.)';

  @override
  String get authConfirmPassword => 'Confirmar contraseña';

  @override
  String get authPasswordShort => 'Utilice al menos 8 caracteres.';

  @override
  String get authPasswordMismatch => 'Passwords do not match.';

  @override
  String get authSignupDone =>
      'Cuenta creada. Revise su correo electrónico para confirmarlo y luego inicie sesión.';

  @override
  String get authForgotTitle => 'Restablece tu contraseña';

  @override
  String get authForgotSub =>
      'Introduce tu correo electrónico o móvil. Si existe una cuenta, le enviamos un enlace de restablecimiento.';

  @override
  String get authSendLink => 'Enviar enlace de reinicio';

  @override
  String get authSentGeneric =>
      'Si existe una cuenta, le enviamos instrucciones. Abra el enlace en su correo electrónico o pegue el código a continuación.';

  @override
  String get authEmailOrPhone => 'Correo electrónico o móvil';

  @override
  String get authBackToLogin => 'Volver para iniciar sesión';

  @override
  String get authResetTitle => 'Elige una nueva contraseña';

  @override
  String get authResetSub =>
      'Pega el código de tu correo electrónico y elige una nueva contraseña.';

  @override
  String get authResetToken => 'Restablecer código';

  @override
  String get authNewPassword => 'Nueva contraseña';

  @override
  String get authResetSubmit => 'Establecer nueva contraseña';

  @override
  String get authResetDone =>
      'Contraseña actualizada. Inicia sesión con tu nueva contraseña.';

  @override
  String get authUsernameTitle => '¿Olvidaste tu nombre de usuario?';

  @override
  String get authUsernameSub =>
      'Introduce tu email o móvil. Enviamos su correo electrónico de inicio de sesión a la dirección registrada.';

  @override
  String get authUsernameSubmit => 'Enviar nombre de usuario';

  @override
  String get authUsernameSent =>
      'Si existe una cuenta, le enviamos el nombre de usuario.';

  @override
  String get authPendingAccess =>
      'Tu cuenta aún no tiene acceso. Pídale al administrador de su organización que le asigne un rol.';
}
