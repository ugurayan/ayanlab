// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'Contabilidade Ayanlab';

  @override
  String get appTagline =>
      'Imposto sobre vendas para pequenas empresas dos EUA';

  @override
  String get commonLanguage => 'Language';

  @override
  String get commonUnexpectedError =>
      'Algo deu errado. Por favor, tente novamente.';

  @override
  String get commonSave => 'Salvar';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonRemove => 'Remove';

  @override
  String get commonAdd => 'Adicionar';

  @override
  String get commonSelect => 'Select';

  @override
  String get commonYes => 'Sim';

  @override
  String get commonNo => 'Não';

  @override
  String get commonNone => '—';

  @override
  String get commonOnFile => 'Em arquivo';

  @override
  String get navDashboard => 'Painel';

  @override
  String get navInvoices => 'Faturas';

  @override
  String get navCustomers => 'Clientes';

  @override
  String get navProducts => 'Produtos';

  @override
  String get navReports => 'Imposto sobre vendas';

  @override
  String get navSettings => 'Configurações';

  @override
  String get dashboardTitle => 'Painel';

  @override
  String get dashboardOpenReceivable => 'Contas a receber em aberto';

  @override
  String get dashboardOpenInvoices => 'Faturas não pagas';

  @override
  String get dashboardTaxCollected => 'Imposto cobrado (todas as faturas)';

  @override
  String get statusDraft => 'Rascunho';

  @override
  String get statusSent => 'Sent';

  @override
  String get statusPartiallyPaid => 'Parcialmente pago';

  @override
  String get statusPaid => 'Pago';

  @override
  String get statusVoid => 'Vazio';

  @override
  String get invoicesTitle => 'Faturas';

  @override
  String get invoicesNew => 'Nova fatura';

  @override
  String get invoicesColNumber => 'Não.';

  @override
  String get invoicesColDate => 'Data';

  @override
  String get invoicesColState => 'Estado';

  @override
  String get invoicesColStatus => 'Estado';

  @override
  String get invoicesColTax => 'Imposto';

  @override
  String get invoicesColTotal => 'Total';

  @override
  String get invoicesColBalance => 'Equilíbrio';

  @override
  String get invoicesEmpty => 'Ainda não há faturas.';

  @override
  String get invoicesSend => 'Send';

  @override
  String get invoicesRecordPayment => 'Registrar pagamento';

  @override
  String get invoicesPaymentAmountPrompt => 'Valor do pagamento';

  @override
  String get invoiceFormTitle => 'Nova fatura';

  @override
  String get invoiceFormCustomer => 'Cliente';

  @override
  String get invoiceFormIssueDate => 'Data da fatura';

  @override
  String get invoiceFormColProduct => 'Produto';

  @override
  String get invoiceFormColDescription => 'Descrição';

  @override
  String get invoiceFormColQty => 'Qtd';

  @override
  String get invoiceFormColUnitPrice => 'Preço unitário';

  @override
  String get invoiceFormColTaxable => 'Tributável';

  @override
  String get invoiceFormAddLine => 'Adicionar linha';

  @override
  String get invoiceFormRemoveLine => 'Remove';

  @override
  String get invoiceFormSubtotal => 'Subtotal';

  @override
  String get invoiceFormStateTax => 'Imposto estadual';

  @override
  String get invoiceFormLocalTax => 'Imposto local';

  @override
  String get invoiceFormTotal => 'Total';

  @override
  String get invoiceFormTaxHint =>
      'Selecione um cliente para calcular o imposto.';

  @override
  String get invoiceFormSaveDraft => 'Salvar como rascunho';

  @override
  String get invoiceFormDiscard => 'Descartar';

  @override
  String get customersTitle => 'Clientes';

  @override
  String get customersAdd => 'Adicionar cliente';

  @override
  String get customersFieldName => 'Nome';

  @override
  String get customersFieldEmail => 'E-mail';

  @override
  String get customersFieldShipState => 'Estado de envio';

  @override
  String get customersFieldShipCity => 'Cidade de envio';

  @override
  String get customersFieldShipZip => 'Código postal';

  @override
  String get customersFieldExemption => 'Certificado de isenção';

  @override
  String get customersColName => 'Nome';

  @override
  String get customersColEmail => 'E-mail';

  @override
  String get customersColShipState => 'Estado de envio';

  @override
  String get customersColExempt => 'Isento';

  @override
  String get productsTitle => 'Produtos';

  @override
  String get productsAdd => 'Adicionar produto';

  @override
  String get productsFieldName => 'Nome';

  @override
  String get productsFieldUnitPrice => 'Preço unitário';

  @override
  String get productsFieldTaxable => 'Tributável';

  @override
  String get productsColName => 'Nome';

  @override
  String get productsColUnitPrice => 'Preço unitário';

  @override
  String get productsColTaxable => 'Tributável';

  @override
  String get reportsTitle => 'Relatório de imposto sobre vendas';

  @override
  String get reportsFrom => 'From';

  @override
  String get reportsTo => 'To';

  @override
  String get reportsRun => 'Obter relatório';

  @override
  String get reportsColState => 'Estado';

  @override
  String get reportsColInvoices => 'Faturas';

  @override
  String get reportsColSales => 'Sales';

  @override
  String get reportsColStateTax => 'Imposto estadual';

  @override
  String get reportsColLocalTax => 'Imposto local';

  @override
  String get reportsColTotalTax => 'Imposto total';

  @override
  String get reportsEmpty => 'Não há dados para este período.';

  @override
  String get settingsTitle => 'Configurações de negócios';

  @override
  String get settingsNote =>
      'Escolha os estados onde você deve coletar impostos sobre vendas.';

  @override
  String get settingsFieldName => 'Nome da empresa';

  @override
  String get settingsFieldState => 'Estado de origem (2 letras)';

  @override
  String get settingsFieldNexus =>
      'Estados de imposto sobre vendas (separados por vírgula)';

  @override
  String settingsSaved(String name, String nexus, String state) {
    return 'Salvo: $name · $state · estados de imposto sobre vendas: $nexus';
  }

  @override
  String get invoiceFormProductOptional => 'Produto (opcional)';

  @override
  String get invoiceFormSaving => 'Economizando…';

  @override
  String mobilePaymentRecorded(String amount, String number) {
    return '$number: $amount coletado';
  }

  @override
  String mobileLoadFailed(String error) {
    return 'Não foi possível carregar: $error';
  }

  @override
  String mobileInvoiceSubtitle(String date, String state, String tax) {
    return '$date · $state · imposto $tax';
  }

  @override
  String get dashboardPanelReceivables => 'Contas a receber';

  @override
  String get dashboardPanelTax => 'Imposto sobre vendas';

  @override
  String get dashboardGaugeCollected => 'Coletado';

  @override
  String get dashboardGaugeOverdue => 'Overdue';

  @override
  String get dashboardStatUnpaid => 'Saldo não pago';

  @override
  String get dashboardStatOverdue => 'Saldo vencido';

  @override
  String get dashboardStatInvoices => 'Faturas emitidas';

  @override
  String get dashboardStatTax => 'Imposto sobre faturas emitidas';

  @override
  String get dashboardPanelCollections => 'Coleções esperadas';

  @override
  String get dashboardPanelMonthly => 'Faturado vs coletado';

  @override
  String get dashboardPanelTaxStates => 'Imposto sobre vendas por estado';

  @override
  String get dashboardKpiOverdue => 'Overdue';

  @override
  String get dashboardKpiCollected => 'Coletado';

  @override
  String get dashboardKpiUnpaid => 'Não pago';

  @override
  String get dashboardChartWeekTitle =>
      'Próximas 12 semanas, até a data de vencimento';

  @override
  String get dashboardChartOverdueBucket => 'Overdue';

  @override
  String get dashboardLegendInvoiced => 'Faturado';

  @override
  String get dashboardLegendCollected => 'Coletado';

  @override
  String get dashboardLegendExpected => 'Esperado';

  @override
  String get dashboardNoData => 'Ainda não há dados.';

  @override
  String get dashboardStateUnknown => 'Sem estado';

  @override
  String get settingsAccountTitle => 'Conta';

  @override
  String get settingsAccountNote =>
      'Perfil do espaço de trabalho para esta conta. O login ainda não está conectado.';

  @override
  String get settingsBusinessTitle => 'Detalhes do negócio';

  @override
  String get notificationsTitle => 'Notificações';

  @override
  String get notificationsOpen => 'Abrir notificações';

  @override
  String get notificationsEmpty => 'Sem faturas vencidas.';

  @override
  String notificationsOverdue(String amount, String number) {
    return '$number está vencido: $amount devido';
  }

  @override
  String get navStockGroup => 'Estoque';

  @override
  String get navWarehouses => 'Armazéns';

  @override
  String get navTransfers => 'Transferências';

  @override
  String get navDeliveriesOut => 'Entregas de saída';

  @override
  String get navDeliveriesIn => 'Entregas recebidas';

  @override
  String get navPriceLists => 'Listas de preços';

  @override
  String get navMovements => 'Histórico de ações';

  @override
  String get navStockReport => 'Relatório de estoque';

  @override
  String get stockProductsTitle => 'Produtos e serviços';

  @override
  String get stockWarehousesTitle => 'Armazéns';

  @override
  String get stockTransfersTitle => 'Transferências de armazém';

  @override
  String get stockDeliveriesOutTitle => 'Notas de entrega de saída';

  @override
  String get stockDeliveriesInTitle => 'Notas de entrega recebidas';

  @override
  String get stockPriceListsTitle => 'Listas de preços';

  @override
  String get stockHistoryTitle => 'Histórico de ações';

  @override
  String get stockReportTitle => 'Estoque disponível';

  @override
  String get stockHistoryEmpty => 'Ainda não há movimentos de estoque.';

  @override
  String get stockFieldSku => 'SKU';

  @override
  String get stockFieldBarcode => 'Código de barras';

  @override
  String get stockFieldCategory => 'Categoria';

  @override
  String get stockFieldUnit => 'Unidade de medida';

  @override
  String get stockFieldPurchasePrice => 'Preço de compra';

  @override
  String get stockFieldTrack => 'Acompanhar estoque';

  @override
  String get stockFieldOpeningStock => 'Estoque de abertura';

  @override
  String get stockFieldOpeningWarehouse => 'Abertura de armazém de estoque';

  @override
  String get stockFieldCritical => 'Nível crítico de estoque';

  @override
  String get stockFieldCriticalAlert => 'Alerta quando o estoque estiver baixo';

  @override
  String get stockChooseWarehouse => 'Escolha o armazém';

  @override
  String get stockChooseCustomer => 'Escolha o cliente';

  @override
  String get stockChooseProduct => 'Escolha o produto';

  @override
  String get stockAddWarehouse => 'Adicionar armazém';

  @override
  String get stockFieldWarehouseName => 'Nome do armazém';

  @override
  String get stockFieldAddress => 'Endereço';

  @override
  String get stockFieldState => 'Estado';

  @override
  String get stockFieldFromWarehouse => 'Do armazém';

  @override
  String get stockFieldToWarehouse => 'Para armazém';

  @override
  String get stockFieldDeliveredBy => 'Entregue por';

  @override
  String get stockFieldReceivedBy => 'Recebido por';

  @override
  String get stockFieldIssueDate => 'Data';

  @override
  String get stockCreateTransfer => 'Criar transferência';

  @override
  String get stockFieldShipFrom => 'Enviar do armazém';

  @override
  String get stockFieldReceiveInto => 'Receber no armazém';

  @override
  String get stockFieldCustomer => 'Cliente';

  @override
  String get stockFieldCounterpartyOut => 'Nome do cliente';

  @override
  String get stockFieldCounterpartyIn => 'Nome do fornecedor';

  @override
  String get stockFieldTitle => 'Título';

  @override
  String get stockFieldShipAddress => 'Endereço de entrega';

  @override
  String get stockFieldCity => 'Cidade';

  @override
  String get stockFieldZip => 'Código postal';

  @override
  String get stockFieldDeliveryMethod => 'Método de envio';

  @override
  String get stockMethodCarrier => 'Transportadora';

  @override
  String get stockMethodCourier => 'Correio';

  @override
  String get stockFieldDriver => 'Nome do motorista';

  @override
  String get stockFieldVehiclePlate => 'Placa do veículo';

  @override
  String get stockCreateDeliveryOut => 'Criar nota de entrega de saída';

  @override
  String get stockCreateDeliveryIn => 'Criar nota de entrega recebida';

  @override
  String get stockFieldListName => 'Nome da lista de preços';

  @override
  String get stockFieldScope => 'O desconto se aplica a';

  @override
  String get stockScopeAll => 'Todos os produtos';

  @override
  String get stockScopeCategory => 'Uma categoria';

  @override
  String get stockScopeSelected => 'Produtos selecionados';

  @override
  String get stockFieldBulkDiscount => 'Desconto %';

  @override
  String get stockColSelect => 'Select';

  @override
  String get stockColDiscount => 'Desconto %';

  @override
  String get stockColNewPrice => 'Novo preço';

  @override
  String get stockCreatePriceList => 'Criar lista de preços';

  @override
  String get stockColProduct => 'Produto';

  @override
  String get stockColQuantity => 'Quantidade';

  @override
  String get stockAddLine => 'Adicionar linha';

  @override
  String get stockColNumber => 'Número';

  @override
  String get stockColDate => 'Data';

  @override
  String get stockColFrom => 'From';

  @override
  String get stockColTo => 'To';

  @override
  String get stockColMovement => 'Movimento';

  @override
  String get stockColWarehouse => 'Armazém';

  @override
  String get stockColCounterparty => 'Cliente/fornecedor';

  @override
  String get stockColSku => 'SKU';

  @override
  String get stockColProductCode => 'Produto';

  @override
  String get stockColOnHand => 'Disponível';

  @override
  String get stockColCostValue => 'Valor de custo';

  @override
  String get stockColSaleValue => 'Valor de venda';

  @override
  String get stockColProfit => 'Lucro potencial';

  @override
  String get stockTotalSaleValue => 'Valor estimado de vendas';

  @override
  String get stockTotalCostValue => 'Valor de custo estimado';

  @override
  String get stockTotalProfit => 'Lucro potencial';

  @override
  String get stockUnitEach => 'Cada';

  @override
  String get stockUnitBox => 'Caixa';

  @override
  String get stockUnitPair => 'Par';

  @override
  String get stockUnitPound => 'Libra';

  @override
  String get stockUnitKilogram => 'Quilograma';

  @override
  String get stockUnitLiter => 'Litro';

  @override
  String get stockUnitHour => 'Hora';

  @override
  String get stockTypeOpening => 'Estoque de abertura';

  @override
  String get stockTypeDeliveryOut => 'Entrega de saída';

  @override
  String get stockTypeDeliveryIn => 'Entrega recebida';

  @override
  String get stockTypeTransferOut => 'Transferir';

  @override
  String get stockTypeTransferIn => 'Transferência';

  @override
  String get navCash => 'Dinheiro e bancos';

  @override
  String get navTemplates => 'Modelos';

  @override
  String get cashTitle => 'Dinheiro e bancos';

  @override
  String get cashReportTitle => 'Caixa/relatório bancário';

  @override
  String get cashAccountsTitle => 'Contas';

  @override
  String get cashPeriodDay => 'Dia';

  @override
  String get cashPeriodWeek => 'Semana';

  @override
  String get cashPeriodMonth => 'Mês';

  @override
  String get cashPeriodYear => 'Ano';

  @override
  String get cashTotalInflow => 'Total de caixa';

  @override
  String get cashTotalBalance => 'Saldo total';

  @override
  String get cashColName => 'Conta';

  @override
  String get cashColType => 'Tipo';

  @override
  String get cashColInflow => 'Ganhe dinheiro';

  @override
  String get cashColBalance => 'Equilíbrio';

  @override
  String get cashReportEmpty => 'Nenhuma conta ainda.';

  @override
  String get cashTypeCash => 'Dinheiro';

  @override
  String get cashTypeBank => 'Banco';

  @override
  String get cashFieldName => 'Nome da conta';

  @override
  String get cashFieldType => 'Tipo';

  @override
  String get cashFieldCurrency => 'Currency';

  @override
  String get cashFieldOpeningBalance => 'Saldo inicial';

  @override
  String get cashFieldOpeningDate => 'Data de abertura';

  @override
  String get cashAdd => 'Salvar conta';

  @override
  String get cashColCurrency => 'Currency';

  @override
  String get cashColOpening => 'Saldo inicial';

  @override
  String get cashColOpeningDate => 'Data de abertura';

  @override
  String get cashColActive => 'Ativo';

  @override
  String get cashDeactivate => 'Desativar';

  @override
  String get cashActivate => 'Ativar';

  @override
  String get cashEmpty => 'Nenhuma conta ainda.';

  @override
  String get templatesTitle => 'Modelos de documento';

  @override
  String get templatesTypeInvoice => 'Modelos de fatura';

  @override
  String get templatesTypeQuote => 'Modelos de cotação';

  @override
  String get templatesFieldName => 'Nome do modelo';

  @override
  String get templatesFieldTitle => 'Título do documento';

  @override
  String get templatesFieldHeader => 'Nota de cabeçalho';

  @override
  String get templatesFieldFooter => 'Nota de rodapé';

  @override
  String get templatesFieldTaxBreakdown => 'Mostrar detalhamento de impostos';

  @override
  String get templatesFieldDefault => 'Definir como padrão';

  @override
  String get templatesAdd => 'Salvar modelo';

  @override
  String get templatesColName => 'Modelo';

  @override
  String get templatesColTitle => 'Título';

  @override
  String get templatesColFooter => 'Nota de rodapé';

  @override
  String get templatesColTaxBreakdown => 'Detalhamento fiscal';

  @override
  String get templatesColDefault => 'Padrão';

  @override
  String get templatesDefaultBadge => 'Padrão';

  @override
  String get templatesMakeDefault => 'Tornar padrão';

  @override
  String get templatesEmpty => 'Ainda não há modelos.';

  @override
  String get navQuotes => 'Citações';

  @override
  String get quotesTitle => 'Citações';

  @override
  String get quotesNew => 'Nova cotação';

  @override
  String get quotesFormTitle => 'Nova cotação';

  @override
  String get quotesEmpty => 'Nenhuma cotação ainda.';

  @override
  String get quotesColNumber => 'Citação';

  @override
  String get quotesColCustomer => 'Cliente';

  @override
  String get quotesColDate => 'Data';

  @override
  String get quotesColStatus => 'Estado';

  @override
  String get quotesColTotal => 'Total';

  @override
  String get quotesColProduct => 'Produto';

  @override
  String get quotesColDescription => 'Descrição';

  @override
  String get quotesColQty => 'Qtd';

  @override
  String get quotesColUnitPrice => 'Preço unitário';

  @override
  String get quotesColTaxable => 'Tributável';

  @override
  String get quotesStatusDraft => 'Rascunho';

  @override
  String get quotesStatusSent => 'Sent';

  @override
  String get quotesStatusAccepted => 'Aceito';

  @override
  String get quotesStatusRejected => 'Rejeitado';

  @override
  String get quotesStatusConverted => 'Convertido em fatura';

  @override
  String get quotesSend => 'Send';

  @override
  String get quotesAccept => 'Aceitar';

  @override
  String get quotesReject => 'Rejeitar';

  @override
  String get quotesConvert => 'Converter em fatura';

  @override
  String get quotesConvertedNote => 'Faturado';

  @override
  String get quotesFieldCustomer => 'Cliente';

  @override
  String get quotesFieldTitle => 'Título da citação';

  @override
  String get quotesFieldIssueDate => 'Data de emissão';

  @override
  String get quotesFieldValidUntil => 'Válido até';

  @override
  String get quotesFieldConditions => 'Condições';

  @override
  String get quotesAddLine => 'Adicionar linha';

  @override
  String get quotesTotalEstimate => 'Total estimado';

  @override
  String get quotesSave => 'Salvar cotação';

  @override
  String get quotesConvertedMsg => 'Convertido em fatura';

  @override
  String get navSalesReport => 'Relatório de vendas';

  @override
  String get navCollectionsReport => 'Relatório de coleções';

  @override
  String get navIncomeReport => 'Receitas e despesas';

  @override
  String get salesReportTitle => 'Relatório de vendas';

  @override
  String get salesReportWithTax => 'Impostos incluídos';

  @override
  String get salesReportWithoutTax => 'Impostos excluídos';

  @override
  String get salesReportColAmount => 'Amount';

  @override
  String get salesReportEmpty => 'Não há faturas neste período.';

  @override
  String get salesReportTotal => 'Total';

  @override
  String get collectionsTitle => 'Relatório de coleções';

  @override
  String get collectionsUnplanned => 'Não planejado';

  @override
  String get collectionsOverdue => 'Overdue';

  @override
  String get collectionsCollected => 'Coletados no período';

  @override
  String get collectionsAvgOverdue => 'Méd. atrasado';

  @override
  String get collectionsDays => 'dias';

  @override
  String get collectionsColBucket => 'Balde';

  @override
  String get collectionsColCount => 'Faturas';

  @override
  String get collectionsColAmount => 'Saldo aberto';

  @override
  String get collectionsBucketUnplanned =>
      'Não planejado (sem data de vencimento)';

  @override
  String get collectionsBucketCurrent => 'Atual';

  @override
  String get collectionsBucketDays130 => '1–30 dias de atraso';

  @override
  String get collectionsBucketDays3160 => '31–60 dias de atraso';

  @override
  String get collectionsBucketDays6190 => '61–90 dias de atraso';

  @override
  String get collectionsBucketDays91120 => '91–120 dias de atraso';

  @override
  String get collectionsBucketDays120Plus => '120+ dias de atraso';

  @override
  String get incomeReportTitle => 'Relatório de receitas e despesas';

  @override
  String get incomeReportIncome => 'Renda (faturada)';

  @override
  String get incomeReportCollected => 'Coletado';

  @override
  String get incomeReportExpenses => 'Despesas';

  @override
  String get incomeReportNoExpenseModule =>
      'O rastreamento de despesas ainda não está disponível, portanto as despesas não estão incluídas.';

  @override
  String get navReportsHub => 'Relatórios';

  @override
  String get navGroupSales => 'Sales';

  @override
  String get navGroupFinance => 'Finanças';

  @override
  String get navGroupStock => 'Estoque';

  @override
  String get loginTitle => 'Entrar';

  @override
  String get loginSubtitle => 'Use sua conta da plataforma Ayanlab.';

  @override
  String get loginEmail => 'E-mail';

  @override
  String get loginPassword => 'Senha';

  @override
  String get loginSubmit => 'Entrar';

  @override
  String get loginSigningIn => 'Fazendo login…';

  @override
  String get loginFailed => 'E-mail ou senha inválidos.';

  @override
  String get loginLoadingPermissions => 'Carregando seu acesso…';

  @override
  String get navLogout => 'sair';

  @override
  String get authCreateAccount => 'Criar uma conta';

  @override
  String get authHaveAccount => 'Já tem uma conta? Faça login';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authForgotUsername => 'Esqueceu o nome de usuário?';

  @override
  String get authSignupTitle => 'Crie sua conta';

  @override
  String get authSignupSub =>
      'Seu administrador atribui seu acesso após você ingressar.';

  @override
  String get authFirstName => 'Primeiro nome';

  @override
  String get authLastName => 'Sobrenome';

  @override
  String get authPhone => 'Celular (EUA)';

  @override
  String get authConfirmPassword => 'Confirme a senha';

  @override
  String get authPasswordShort => 'Use pelo menos 8 caracteres.';

  @override
  String get authPasswordMismatch => 'Passwords do not match.';

  @override
  String get authSignupDone =>
      'Conta criada. Verifique seu e-mail para confirmar e faça login.';

  @override
  String get authForgotTitle => 'Redefinir sua senha';

  @override
  String get authForgotSub =>
      'Digite seu e-mail ou celular. Se existir uma conta, enviaremos um link de redefinição.';

  @override
  String get authSendLink => 'Enviar link de redefinição';

  @override
  String get authSentGeneric =>
      'Se existir uma conta, enviamos instruções para ela. Abra o link em seu e-mail ou cole o código abaixo.';

  @override
  String get authEmailOrPhone => 'E-mail ou celular';

  @override
  String get authBackToLogin => 'Voltar para fazer login';

  @override
  String get authResetTitle => 'Escolha uma nova senha';

  @override
  String get authResetSub =>
      'Cole o código do seu e-mail e escolha uma nova senha.';

  @override
  String get authResetToken => 'Redefinir código';

  @override
  String get authNewPassword => 'Nova senha';

  @override
  String get authResetSubmit => 'Definir nova senha';

  @override
  String get authResetDone =>
      'Senha atualizada. Faça login com sua nova senha.';

  @override
  String get authUsernameTitle => 'Esqueceu seu nome de usuário?';

  @override
  String get authUsernameSub =>
      'Digite seu e-mail ou celular. Enviamos seu e-mail de login para o endereço registrado.';

  @override
  String get authUsernameSubmit => 'Enviar nome de usuário';

  @override
  String get authUsernameSent =>
      'Se existir uma conta, enviamos o nome de usuário para ela.';

  @override
  String get authPendingAccess =>
      'Sua conta ainda não tem acesso. Peça ao administrador da sua organização para atribuir uma função.';
}
