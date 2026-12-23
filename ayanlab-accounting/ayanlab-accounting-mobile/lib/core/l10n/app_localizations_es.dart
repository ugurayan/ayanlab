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

  @override
  String get customersColCompany => 'Company';

  @override
  String get customersColTaxId => 'EIN / SSN';

  @override
  String get customersColCurrency => 'Currency';

  @override
  String get quotesConvertUsdOnly =>
      'Por ahora solo se pueden convertir cotizaciones en USD';

  @override
  String get quoteFormNamePlaceholder => 'p.ej. Cotización de licencia anual';

  @override
  String get quoteFormCustomer => 'Cliente';

  @override
  String get quoteFormCustomerPlaceholder =>
      'Escriba al menos 3 letras para buscar clientes';

  @override
  String get quoteFormCustomerHint =>
      'Buscar por nombre, empresa, correo electrónico o identificación fiscal.';

  @override
  String get quoteFormTypeMore => 'Escriba al menos 3 letras para buscar.';

  @override
  String get quoteFormNoMatch =>
      'No se encontró ningún cliente coincidente. Añade uno nuevo desde el panel.';

  @override
  String get quoteFormAddNewCustomer => 'Agregar nuevo cliente';

  @override
  String get quoteFormChangeCustomer => 'Cambiar';

  @override
  String get quoteFormTerms => 'Términos';

  @override
  String get quoteFormTermSameDay => 'Mismo día';

  @override
  String quoteFormTermDays(String days) {
    return 'Neto $days';
  }

  @override
  String get quoteFormCurrency => 'Currency';

  @override
  String get quoteFormChangeCurrency => 'Cambiar moneda';

  @override
  String quoteFormExchangeRate(String code) {
    return 'Tipo de cambio (USD por 1 $code)';
  }

  @override
  String get quoteFormNeedRate => 'Ingrese un tipo de cambio para esta moneda.';

  @override
  String get quoteFormConditionsPlaceholder =>
      'Periodo de vigencia, condiciones de pago y otras notas para el cliente.';

  @override
  String get quoteFormColAmount => 'Amount';

  @override
  String get quoteFormSubtotal => 'Subtotal';

  @override
  String get quoteFormTaxNote =>
      'Impuesto sobre las ventas (calculado al guardar)';

  @override
  String get quoteFormUsdEquivalent => 'USD equivalente';

  @override
  String get customerDrawerTitle => 'Agregar información del cliente';

  @override
  String get customerDrawerType => 'Type';

  @override
  String get customerDrawerTypeBusiness => 'Negocios';

  @override
  String get customerDrawerTypeIndividual => 'Individual';

  @override
  String get customerDrawerTypeBusinessNote =>
      'Incluye LLC, corporaciones, sociedades y todas las demás empresas.';

  @override
  String get customerDrawerTypeIndividualNote =>
      'Persona que actúa en nombre propio.';

  @override
  String get customerDrawerTaxIdEin => 'EIN';

  @override
  String get customerDrawerTaxIdSsn => 'número de seguro social';

  @override
  String get customerDrawerTaxIdInvalid => 'Ingrese 9 dígitos.';

  @override
  String get customerDrawerCompanyName => 'Company name';

  @override
  String get customerDrawerShortName => 'Nombre para mostrar';

  @override
  String get customerDrawerFullName => 'Nombre completo';

  @override
  String get customerDrawerPhone => 'Teléfono';

  @override
  String get customerDrawerEmail => 'Correo electrónico';

  @override
  String get customerDrawerAddress => 'Dirección';

  @override
  String get customerDrawerForeignAddress =>
      'La dirección está fuera de los Estados Unidos';

  @override
  String get customerDrawerZip => 'Código postal';

  @override
  String get customerDrawerCity => 'ciudad';

  @override
  String get customerDrawerStateCounty => 'Estado, condado';

  @override
  String get customerDrawerState => 'Estado';

  @override
  String get customerDrawerCounty => 'Condado';

  @override
  String get customerDrawerExemption =>
      'Certificado de exención de impuestos sobre las ventas';

  @override
  String get customerDrawerCurrency => 'Currency';

  @override
  String get customerDrawerRateType => 'Tipo de cambio';

  @override
  String get customerDrawerRateBuy => 'Comprar';

  @override
  String get customerDrawerRateSell => 'Vender';

  @override
  String get customerDrawerOk => 'Aceptar';

  @override
  String get commonLoading => 'Cargando…';

  @override
  String get navTransferApprovals => 'Transferir aprobaciones';

  @override
  String get whTitle => 'Almacenes';

  @override
  String get whAdd => 'Agregar almacén';

  @override
  String get whSearch => 'Buscar por nombre o dirección';

  @override
  String get whColName => 'Almacén';

  @override
  String get whColAddress => 'Dirección';

  @override
  String get whColProducts => 'Productos';

  @override
  String get whColUnits => 'Unidades en stock';

  @override
  String get whColValue => 'Valor de venta (sin IVA)';

  @override
  String get whEmpty => 'Aún no hay almacenes.';

  @override
  String get whNoMatch => 'Ningún almacén coincide con tu búsqueda.';

  @override
  String get whDefaultBadge => 'Predeterminado';

  @override
  String get whInactiveBadge => 'Inactivo';

  @override
  String get whNewTitle => 'Nuevo almacén';

  @override
  String get whEditTitle => 'Editar almacén';

  @override
  String get whEdit => 'Editar';

  @override
  String get whBack => 'Atrás';

  @override
  String get whCancel => 'Cancelar';

  @override
  String get whSave => 'Ahorrar';

  @override
  String get whSectionInfo => 'Almacén';

  @override
  String get whFieldName => 'Nombre oficial';

  @override
  String get whFieldDisplayName => 'Nombre para mostrar';

  @override
  String get whFieldDisplayHint =>
      'Se muestra en listas. Déjelo vacío para usar el nombre oficial.';

  @override
  String get whSectionAddress => 'Dirección';

  @override
  String get whSearchLabel => 'Buscar dirección (Google)';

  @override
  String get whSearchPlaceholder =>
      'Empiece a escribir una dirección postal...';

  @override
  String get whSearchHint =>
      'Escriba al menos 3 caracteres. Elija un resultado para completar los campos de dirección.';

  @override
  String get whFieldAddress1 => 'Línea de dirección 1';

  @override
  String get whFieldAddress2 => 'Línea de dirección 2';

  @override
  String get whFieldAddress2Hint => 'Habitación, piso, suite, etc.';

  @override
  String get whFieldCity => 'ciudad';

  @override
  String get whFieldState => 'Estado';

  @override
  String get whFieldZip => 'Código postal';

  @override
  String get whSectionMore => 'Detalles del almacén';

  @override
  String get whFieldDescription => 'Descripción';

  @override
  String get whFieldDefault =>
      'Almacén predeterminado (se utiliza cuando una transacción no tiene almacén)';

  @override
  String get whFieldActive => 'Activo';

  @override
  String get whAddressHeading => 'Dirección';

  @override
  String get whNoAddress => 'No hay dirección registrada.';

  @override
  String get whTabProducts => 'Productos';

  @override
  String get whTabHistory => 'Historial de acciones';

  @override
  String get whColProduct => 'Nombre del producto';

  @override
  String get whColOnHand => 'Cantidad de existencias';

  @override
  String get whColCost => 'Compra (sin IVA)';

  @override
  String get whColSale => 'Venta (sin IVA)';

  @override
  String get whProductsEmpty => 'No hay productos en este almacén.';

  @override
  String get whColDate => 'Fecha';

  @override
  String get whColMovement => 'Movimiento';

  @override
  String get whColQuantity => 'Cantidad';

  @override
  String get whColReference => 'Reference';

  @override
  String get whHistoryEmpty => 'Aún no hay movimientos de stock.';

  @override
  String get trNew => 'Nueva transferencia';

  @override
  String get trNewTitle => 'Traslado nuevo almacén';

  @override
  String get trEditTitle => 'Editar transferencia de almacén';

  @override
  String get trBack => 'Atrás';

  @override
  String get trEdit => 'Editar';

  @override
  String get trPrint => 'Imprimir';

  @override
  String get trSaveNew => 'Guardar transferencia';

  @override
  String get trSaveEdit => 'Guardar cambios';

  @override
  String get trApprovalsTitle => 'Transferir aprobaciones';

  @override
  String get trFilterLabel => 'Filtrar transferencias por estado';

  @override
  String get trFilterAll => 'Todos';

  @override
  String get trEmpty => 'Ninguna transferencia coincide con este filtro.';

  @override
  String get trColTitle => 'Título';

  @override
  String get trColStatus => 'Estado';

  @override
  String get trFieldTitle => 'Transferir nombre';

  @override
  String get trFieldIssueDate => 'Creado el';

  @override
  String get trFieldShipAt => 'Enviado a';

  @override
  String get trStatusInProgress => 'En progreso';

  @override
  String get trStatusChangesRequested => 'Cambios solicitados';

  @override
  String get trStatusApproved => 'Aprobado';

  @override
  String get trStatusCompleted => 'Completed';

  @override
  String get trStatusRejected => 'Rejected';

  @override
  String get trApprove => 'Aprobar';

  @override
  String get trRequestChanges => 'Solicitar cambios';

  @override
  String get trReject => 'Reject';

  @override
  String get trComplete => 'Marcar como enviado (completado)';

  @override
  String get trCompleteHint =>
      'Aprobado. Cuando la mercancía haya salido del almacén de origen, marcar la transferencia como completada para actualizar el stock.';

  @override
  String get trNoteLabel => 'Nota (obligatoria para cambios o rechazo)';

  @override
  String get trNoteRequiredChanges => 'Describa lo que debe corregirse.';

  @override
  String get trNoteRequiredReject =>
      'Indique el motivo del rechazo de la transferencia.';

  @override
  String get trLastNote => 'Última nota';

  @override
  String get trResubmitHint =>
      'Edite y guarde la transferencia para enviarla nuevamente para su aprobación.';

  @override
  String get trEventsHeading => 'Historia';

  @override
  String get trEventCreated => 'Creado';

  @override
  String get trEventUpdated => 'Editado';

  @override
  String get trEventResubmitted => 'Reenviado para aprobación';

  @override
  String get trEventApproved => 'Aprobado';

  @override
  String get trEventChangesRequested => 'Cambios solicitados';

  @override
  String get trEventRejected => 'Rejected';

  @override
  String get trEventCompleted => 'Completado (stock movido)';

  @override
  String get trSlipTitle => 'Boleta de transferencia de almacén';

  @override
  String get trApprovedBy => 'Aprobado el';

  @override
  String get navDeliveryApprovals => 'Aprobaciones de entrega';

  @override
  String get whFieldCode => 'Código de almacén';

  @override
  String get whFieldCodeHint =>
      'Código único corto, por ejemplo WH-001. Déjelo vacío para generar uno.';

  @override
  String get whFieldType => 'Tipo de almacén';

  @override
  String get whFieldContactName => 'Persona de contacto';

  @override
  String get whFieldContactPhone => 'Teléfono de contacto';

  @override
  String get whFieldNegative =>
      'Permitir que el stock pase a negativo (los envíos no se bloquean)';

  @override
  String get whNegativeAllowed => 'Stock negativo permitido';

  @override
  String get whTypeOwn => 'Almacén propio';

  @override
  String get whTypeWarehouseOnly => 'Solo almacén';

  @override
  String get whTypeThirdParty => 'Terceros (3PL)';

  @override
  String get whTypeTransit => 'Tránsito / consignación';

  @override
  String get dlApprovalsTitle => 'Aprobaciones de albaranes';

  @override
  String get dlNewOut => 'Nuevo albarán de entrega saliente';

  @override
  String get dlNewIn => 'Nuevo albarán de entrega entrante';

  @override
  String get dlColDirection => 'Direction';

  @override
  String get dlDirOut => 'Saliente';

  @override
  String get dlDirIn => 'Entrante';

  @override
  String get dlFormOut => 'Albarán de entrega de salida';

  @override
  String get dlFormIn => 'Albarán de entrega entrante';

  @override
  String get dlSaveNew => 'Guardar albarán de entrega';

  @override
  String get dlSaveEdit => 'Guardar cambios';

  @override
  String get dlCompletedHint =>
      'Completado. Se han registrado movimientos de existencias.';

  @override
  String get dlCompleteHintOut =>
      'Aprobado. Cuando la mercancía haya salido del almacén marcar la nota como completada para reducir stock.';

  @override
  String get dlCompleteHintIn =>
      'Aprobado. Cuando llegue la mercancía, marque la nota como completada para agregar stock.';

  @override
  String get dlCompleteOut => 'Marcar como enviado (completado)';

  @override
  String get dlCompleteIn => 'Marcar como recibido (completado)';

  @override
  String get dlSlipTitle => 'Albarán de entrega';

  @override
  String get dlSignSender => 'Enviado por';

  @override
  String get dlSignReceiver => 'Recibido por';

  @override
  String get navGroupExpenses => 'Gastos';

  @override
  String get navGroupCash => 'Efectivo';

  @override
  String get navStockCount => 'Recuento de existencias';

  @override
  String get navExpenses => 'Gastos';

  @override
  String get navSuppliers => 'Proveedores';

  @override
  String get navEmployees => 'Empleados';

  @override
  String get navExpenseReport => 'Informe de gastos';

  @override
  String get navPaymentReport => 'Informe de pagos';

  @override
  String get navChecks => 'Cheques';

  @override
  String get navCashBankReport => 'Informe de efectivo y banco';

  @override
  String get navCashFlow => 'Informe de flujo de caja';

  @override
  String get commonEdit => 'Editar';

  @override
  String get supTitle => 'Proveedores';

  @override
  String get supSearch => 'Buscar nombre, empresa o EIN';

  @override
  String get supEdit => 'Editar proveedor';

  @override
  String get supNew => 'Nuevo proveedor';

  @override
  String get supName => 'Nombre';

  @override
  String get supCompanyName => 'Company name';

  @override
  String get supType => 'Type';

  @override
  String get supTypeBusiness => 'Negocios';

  @override
  String get supTypeIndividual => 'Individual';

  @override
  String get supEin => 'EIN';

  @override
  String get supSsn => 'número de seguro social';

  @override
  String get supEmail => 'Correo electrónico';

  @override
  String get supPhone => 'Teléfono';

  @override
  String get supFax => 'Fax';

  @override
  String get supAddress => 'Dirección';

  @override
  String get supCity => 'ciudad';

  @override
  String get supState => 'Estado';

  @override
  String get supZip => 'ZIP';

  @override
  String get supRouting => 'Routing number';

  @override
  String get supAccount => 'Account number';

  @override
  String get supCurrency => 'Currency';

  @override
  String get supPriceList => 'Lista de precios';

  @override
  String get supPriceListBuy => 'Comprar (COMPRAR)';

  @override
  String get supPriceListSell => 'Venta (VENDER)';

  @override
  String get supOpeningBalance => 'Saldo inicial';

  @override
  String get supContacts => 'Contactos';

  @override
  String get supContactName => 'Nombre de contacto';

  @override
  String get supAddContact => 'Agregar contacto';

  @override
  String get supEmpty => 'Aún no hay proveedores.';

  @override
  String get empTitle => 'Empleados';

  @override
  String get empEdit => 'Editar empleado';

  @override
  String get empNew => 'Nuevo empleado';

  @override
  String get empFullName => 'Nombre completo';

  @override
  String get empEmail => 'Correo electrónico';

  @override
  String get empSsn => 'número de seguro social';

  @override
  String get empSsnHint => 'Solo se almacenan los últimos 4 dígitos.';

  @override
  String get empRouting => 'Routing number';

  @override
  String get empAccount => 'Account number';

  @override
  String get empCategory => 'Category';

  @override
  String get empActive => 'Activo';

  @override
  String get empInactive => 'inactivo';

  @override
  String get empEmpty => 'Aún no hay empleados.';

  @override
  String get expTitle => 'Gastos';

  @override
  String get expNew => 'Nuevo gasto';

  @override
  String get expEdit => 'Editar gasto';

  @override
  String get expFilter => 'Filtrar por estado de pago';

  @override
  String get expFilterAll => 'Todos';

  @override
  String get expTitleField => 'Título';

  @override
  String get expSupplier => 'Proveedor';

  @override
  String get expEmployee => 'Empleado (pagado de bolsillo)';

  @override
  String get expCategory => 'Category';

  @override
  String get expTags => 'Etiquetas';

  @override
  String get expDate => 'Fecha de gasto';

  @override
  String get expDueDate => 'Due date';

  @override
  String get expTotalWithTax => 'Total (impuestos incluidos)';

  @override
  String get expTaxRate => '% de tasa de impuesto sobre las ventas';

  @override
  String expPreview(String subtotal, String tax) {
    return 'Subtotal $subtotal · Impuestos $tax';
  }

  @override
  String get expPaymentStatus => 'Estado de pago';

  @override
  String get expPayAccount => 'Pagado desde cuenta';

  @override
  String get expPayMethod => 'Método';

  @override
  String get expPayDate => 'Fecha de pago';

  @override
  String get expPayAmount => 'Amount';

  @override
  String get expRecordPayment => 'Registrar pago';

  @override
  String get expNumber => 'No.';

  @override
  String get expPayee => 'Proveedor/empleado';

  @override
  String get expStatus => 'Estado';

  @override
  String get expTotal => 'Total';

  @override
  String get expOpen => 'Cantidad abierta';

  @override
  String get expSubtotal => 'Subtotal';

  @override
  String get expTax => 'Impuesto sobre las ventas';

  @override
  String get expPayments => 'Payments';

  @override
  String get expNoPayments => 'Aún no hay pagos.';

  @override
  String get expEmpty => 'Sin gastos en esta vista.';

  @override
  String get expStatusUnpaid => 'Para pagar';

  @override
  String get expStatusPaid => 'Pagado';

  @override
  String get expStatusEmployeePaid => 'Pagado por el empleado';

  @override
  String get chkTitle => 'Cheques';

  @override
  String get chkDirection => 'Direction';

  @override
  String get chkDirReceived => 'Recibido';

  @override
  String get chkDirIssued => 'Emitido';

  @override
  String get chkNumber => 'Marque no.';

  @override
  String get chkBank => 'Banco';

  @override
  String get chkFrom => 'Recibido de';

  @override
  String get chkTo => 'Emitido a';

  @override
  String get chkAmount => 'Amount';

  @override
  String get chkDueDate => 'Due date';

  @override
  String get chkAccount => 'Cuenta';

  @override
  String get chkAdd => 'Agregar cheque';

  @override
  String get chkStatus => 'Estado';

  @override
  String get chkActions => 'Comportamiento';

  @override
  String get chkClear => 'Borrar';

  @override
  String get chkBounce => 'Rebotado';

  @override
  String get chkChooseAccount =>
      'Elija la cuenta de efectivo en la que se liquida el cheque.';

  @override
  String get chkEmpty => 'No hay controles en esta vista.';

  @override
  String get chkStatusPending => 'Pending';

  @override
  String get chkStatusCleared => 'Despejado';

  @override
  String get chkStatusBounced => 'Rebotado';

  @override
  String get cashMovementsTitle => 'Movimientos de efectivo manuales';

  @override
  String get cashAccount => 'Cuenta';

  @override
  String get cashDirection => 'Direction';

  @override
  String get cashDirIn => 'En';

  @override
  String get cashDirOut => 'Fuera';

  @override
  String get cashAmount => 'Amount';

  @override
  String get cashDate => 'Fecha';

  @override
  String get cashDescription => 'Descripción';

  @override
  String get cashAddMovement => 'Agregar movimiento';

  @override
  String get cashNoMovements => 'No hay movimientos para esta cuenta.';

  @override
  String get rptExpenseTitle => 'Informe de gastos';

  @override
  String get rptPaymentTitle => 'Informe de pagos';

  @override
  String get rptCashBankTitle => 'Informe de efectivo y banco';

  @override
  String get rptCashFlowTitle => 'Previsión de flujo de caja';

  @override
  String get rptCashFlowMode => 'Período de pronóstico';

  @override
  String get rptCategory => 'Category';

  @override
  String get rptCount => 'Contar';

  @override
  String get rptPaid => 'Pagado';

  @override
  String get rptOpen => 'Open';

  @override
  String get rptTotal => 'Total';

  @override
  String get rptTotalPaid => 'Total pagado';

  @override
  String get rptMethod => 'Método';

  @override
  String get rptInflow => 'Afluencia';

  @override
  String get rptOutflow => 'Salida';

  @override
  String get rptNet => 'Neto';

  @override
  String get rptEmpty => 'No hay datos para este período.';

  @override
  String get rptTodayBalance => 'Saldo hoy';

  @override
  String get rptOverdueReceipts => 'Recibos vencidos';

  @override
  String get rptOverduePayments => 'Pagos vencidos';

  @override
  String get rptTwelveWeeks => '12 semanas';

  @override
  String get rptTwelveMonths => '12 meses';

  @override
  String get rptPeriod => 'Período';

  @override
  String get rptReceipts => 'Recibos';

  @override
  String get rptPayments => 'Payments';

  @override
  String get rptClosing => 'Saldo final';

  @override
  String get scTitle => 'Recuento de existencias';

  @override
  String get scWarehouse => 'Almacén';

  @override
  String get scNote => 'Nota de conteo (opcional)';

  @override
  String get scSave => 'Guardar recuento';

  @override
  String get scSystem => 'Cantidad del sistema';

  @override
  String get scCounted => 'Cantidad contada';

  @override
  String get scDifference => 'Diferencia';

  @override
  String get scEmpty => 'No hay productos rastreados.';

  @override
  String scSaved(String lines, String net) {
    return 'Recuento guardado: $lines línea(s) ajustada(s), cambio neto $net.';
  }

  @override
  String get pdOpen => 'Detalles';

  @override
  String get pdTabStock => 'Historial de acciones';

  @override
  String get pdTabPrices => 'Historial de precios';

  @override
  String get pdTabSales => 'Sales';

  @override
  String get pdTabPurchases => 'Compras';

  @override
  String get pdWhen => 'Fecha';

  @override
  String get pdWarehouse => 'Almacén';

  @override
  String get pdType => 'Type';

  @override
  String get pdQuantity => 'Cantidad';

  @override
  String get pdReference => 'Reference';

  @override
  String get pdBy => 'Por';

  @override
  String get pdInvoice => 'Factura';

  @override
  String get pdUnitPrice => 'Precio unitario';

  @override
  String get pdAmount => 'Amount';

  @override
  String get pdDeliveryNote => 'Albarán de entrega';

  @override
  String get pdCounterparty => 'Contraparte';

  @override
  String get pdEmpty => 'Aún no hay historial.';

  @override
  String get quoteFormUsdPerUnit => 'USD por 1 unidad';

  @override
  String get authEmailInvalid =>
      'Enter a valid email address, for example name@example.com.';

  @override
  String get authNameShort => 'Use at least 2 characters.';

  @override
  String get authPhoneInvalid => 'Enter a valid 10-digit US mobile number.';

  @override
  String get authPasswordRules =>
      'Password must have at least 8 characters, with an uppercase letter, a lowercase letter and a number.';

  @override
  String get authRuleLength => 'At least 8 characters';

  @override
  String get authRuleUpper => 'One uppercase letter';

  @override
  String get authRuleLower => 'One lowercase letter';

  @override
  String get authRuleDigit => 'One number';

  @override
  String get authVerifyTitle => 'Verify your contact details';

  @override
  String get authVerifySub =>
      'We send a 6-digit code to your email and to your mobile. Enter each code to continue.';

  @override
  String get authVerifyEmailLabel => 'Email';

  @override
  String get authVerifySmsLabel => 'Mobile';

  @override
  String get authVerifySendEmail => 'Send email code';

  @override
  String get authVerifySendSms => 'Send SMS code';

  @override
  String get authVerifyResend => 'Send a new code';

  @override
  String get authVerifyCode => '6-digit code';

  @override
  String get authVerifyConfirm => 'Verify';

  @override
  String get authVerifySent => 'Code sent. It expires in 10 minutes.';

  @override
  String get authVerifyNotDelivered =>
      'We could not deliver the code right now. Try again in a few minutes.';

  @override
  String get authVerifyWrongCode =>
      'The code is wrong or has expired. Request a new one.';

  @override
  String get authVerifyDone => 'Verified';

  @override
  String get authVerifyContinue => 'Continue';

  @override
  String get authVerifyNeedBoth =>
      'Verify both your email and mobile to continue.';

  @override
  String get authRuleMatch => 'Passwords match';
}
