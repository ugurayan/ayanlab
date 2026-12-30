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

  @override
  String get customersColCompany => 'Company';

  @override
  String get customersColTaxId => 'EIN / SSN';

  @override
  String get customersColCurrency => 'Currency';

  @override
  String get quotesConvertUsdOnly =>
      'Apenas cotações em USD podem ser convertidas por enquanto';

  @override
  String get quoteFormNamePlaceholder =>
      'por exemplo. Cotação anual de licença';

  @override
  String get quoteFormCustomer => 'Cliente';

  @override
  String get quoteFormCustomerPlaceholder =>
      'Digite pelo menos 3 letras para pesquisar clientes';

  @override
  String get quoteFormCustomerHint =>
      'Pesquise por nome, empresa, email ou identificação fiscal.';

  @override
  String get quoteFormTypeMore => 'Digite pelo menos 3 letras para pesquisar.';

  @override
  String get quoteFormNoMatch =>
      'Nenhum cliente correspondente encontrado. Adicione um novo do painel.';

  @override
  String get quoteFormAddNewCustomer => 'Adicionar novo cliente';

  @override
  String get quoteFormChangeCustomer => 'Mudar';

  @override
  String get quoteFormTerms => 'Termos';

  @override
  String get quoteFormTermSameDay => 'Mesmo dia';

  @override
  String quoteFormTermDays(String days) {
    return 'Rede $days';
  }

  @override
  String get quoteFormCurrency => 'Currency';

  @override
  String get quoteFormChangeCurrency => 'Alterar moeda';

  @override
  String quoteFormExchangeRate(String code) {
    return 'Taxa de câmbio (USD por 1 $code)';
  }

  @override
  String get quoteFormNeedRate => 'Insira uma taxa de câmbio para esta moeda.';

  @override
  String get quoteFormConditionsPlaceholder =>
      'Prazo de validade, condições de pagamento e demais notas para o cliente.';

  @override
  String get quoteFormColAmount => 'Amount';

  @override
  String get quoteFormSubtotal => 'Subtotal';

  @override
  String get quoteFormTaxNote =>
      'Imposto sobre vendas (calculado ao economizar)';

  @override
  String get quoteFormUsdEquivalent => 'Equivalente em dólares';

  @override
  String get customerDrawerTitle => 'Adicionar informações do cliente';

  @override
  String get customerDrawerType => 'Tipo';

  @override
  String get customerDrawerTypeBusiness => 'Negócios';

  @override
  String get customerDrawerTypeIndividual => 'Individual';

  @override
  String get customerDrawerTypeBusinessNote =>
      'Inclui LLCs, corporações, parcerias e todas as outras empresas.';

  @override
  String get customerDrawerTypeIndividualNote =>
      'Uma pessoa agindo em seu próprio nome.';

  @override
  String get customerDrawerTaxIdEin => 'EIN';

  @override
  String get customerDrawerTaxIdSsn => 'SSN';

  @override
  String get customerDrawerTaxIdInvalid => 'Insira 9 dígitos.';

  @override
  String get customerDrawerCompanyName => 'Company name';

  @override
  String get customerDrawerShortName => 'Nome de exibição';

  @override
  String get customerDrawerFullName => 'Nome completo';

  @override
  String get customerDrawerPhone => 'Telefone';

  @override
  String get customerDrawerEmail => 'E-mail';

  @override
  String get customerDrawerAddress => 'Endereço';

  @override
  String get customerDrawerForeignAddress =>
      'O endereço está fora dos Estados Unidos';

  @override
  String get customerDrawerZip => 'Código postal';

  @override
  String get customerDrawerCity => 'Cidade';

  @override
  String get customerDrawerStateCounty => 'Estado, município';

  @override
  String get customerDrawerState => 'Estado';

  @override
  String get customerDrawerCounty => 'Condado';

  @override
  String get customerDrawerExemption =>
      'Certificado de isenção de imposto sobre vendas';

  @override
  String get customerDrawerCurrency => 'Currency';

  @override
  String get customerDrawerRateType => 'Taxa de câmbio';

  @override
  String get customerDrawerRateBuy => 'Comprar';

  @override
  String get customerDrawerRateSell => 'Vender';

  @override
  String get customerDrawerOk => 'OK';

  @override
  String get commonLoading => 'Carregando…';

  @override
  String get navTransferApprovals => 'Aprovações de transferência';

  @override
  String get whTitle => 'Armazéns';

  @override
  String get whAdd => 'Adicionar armazém';

  @override
  String get whSearch => 'Pesquise por nome ou endereço';

  @override
  String get whColName => 'Armazém';

  @override
  String get whColAddress => 'Endereço';

  @override
  String get whColProducts => 'Produtos';

  @override
  String get whColUnits => 'Unidades em estoque';

  @override
  String get whColValue => 'Valor de venda (sem impostos)';

  @override
  String get whEmpty => 'Ainda não há armazéns.';

  @override
  String get whNoMatch => 'Nenhum armazém corresponde à sua pesquisa.';

  @override
  String get whDefaultBadge => 'Padrão';

  @override
  String get whInactiveBadge => 'Inativo';

  @override
  String get whNewTitle => 'Novo armazém';

  @override
  String get whEditTitle => 'Editar armazém';

  @override
  String get whEdit => 'Editar';

  @override
  String get whBack => 'Voltar';

  @override
  String get whCancel => 'Cancelar';

  @override
  String get whSave => 'Salvar';

  @override
  String get whSectionInfo => 'Armazém';

  @override
  String get whFieldName => 'Nome oficial';

  @override
  String get whFieldDisplayName => 'Nome de exibição';

  @override
  String get whFieldDisplayHint =>
      'Mostrado em listas. Deixe em branco para usar o nome oficial.';

  @override
  String get whSectionAddress => 'Endereço';

  @override
  String get whSearchLabel => 'Pesquisar endereço (Google)';

  @override
  String get whSearchPlaceholder => 'Comece a digitar um endereço…';

  @override
  String get whSearchHint =>
      'Digite pelo menos 3 caracteres. Escolha um resultado para preencher os campos de endereço.';

  @override
  String get whFieldAddress1 => 'Endereço linha 1';

  @override
  String get whFieldAddress2 => 'Linha de endereço 2';

  @override
  String get whFieldAddress2Hint => 'Quarto, andar, suíte, etc.';

  @override
  String get whFieldCity => 'Cidade';

  @override
  String get whFieldState => 'Estado';

  @override
  String get whFieldZip => 'Código postal';

  @override
  String get whSectionMore => 'Detalhes do armazém';

  @override
  String get whFieldDescription => 'Descrição';

  @override
  String get whFieldDefault =>
      'Armazém padrão (usado quando uma transação não tem armazém)';

  @override
  String get whFieldActive => 'Ativo';

  @override
  String get whAddressHeading => 'Endereço';

  @override
  String get whNoAddress => 'Nenhum endereço registrado.';

  @override
  String get whTabProducts => 'Produtos';

  @override
  String get whTabHistory => 'Histórico de ações';

  @override
  String get whColProduct => 'Nome do produto';

  @override
  String get whColOnHand => 'Quantidade em estoque';

  @override
  String get whColCost => 'Compra (sem impostos)';

  @override
  String get whColSale => 'Venda (sem impostos)';

  @override
  String get whProductsEmpty => 'Não há produtos neste armazém.';

  @override
  String get whColDate => 'Data';

  @override
  String get whColMovement => 'Movimento';

  @override
  String get whColQuantity => 'Quantidade';

  @override
  String get whColReference => 'Reference';

  @override
  String get whHistoryEmpty => 'Ainda não há movimentos de estoque.';

  @override
  String get trNew => 'Nova transferência';

  @override
  String get trNewTitle => 'Nova transferência de armazém';

  @override
  String get trEditTitle => 'Editar transferência de armazém';

  @override
  String get trBack => 'Voltar';

  @override
  String get trEdit => 'Editar';

  @override
  String get trPrint => 'Imprimir';

  @override
  String get trSaveNew => 'Salvar transferência';

  @override
  String get trSaveEdit => 'Salvar alterações';

  @override
  String get trApprovalsTitle => 'Aprovações de transferência';

  @override
  String get trFilterLabel => 'Filtrar transferências por status';

  @override
  String get trFilterAll => 'Todos';

  @override
  String get trEmpty => 'Nenhuma transferência corresponde a este filtro.';

  @override
  String get trColTitle => 'Título';

  @override
  String get trColStatus => 'Estado';

  @override
  String get trFieldTitle => 'Nome da transferência';

  @override
  String get trFieldIssueDate => 'Criado em';

  @override
  String get trFieldShipAt => 'Enviado em';

  @override
  String get trStatusInProgress => 'Em andamento';

  @override
  String get trStatusChangesRequested => 'Alterações solicitadas';

  @override
  String get trStatusApproved => 'Aprovado';

  @override
  String get trStatusCompleted => 'Completed';

  @override
  String get trStatusRejected => 'Rejeitado';

  @override
  String get trApprove => 'Aprovar';

  @override
  String get trRequestChanges => 'Solicitar alterações';

  @override
  String get trReject => 'Rejeitar';

  @override
  String get trComplete => 'Marcar como enviado (concluído)';

  @override
  String get trCompleteHint =>
      'Aprovado. Quando a mercadoria tiver saído do armazém de origem, marque a transferência como concluída para atualizar o estoque.';

  @override
  String get trNoteLabel => 'Nota (obrigatória para alterações ou rejeição)';

  @override
  String get trNoteRequiredChanges => 'Descreva o que precisa ser corrigido.';

  @override
  String get trNoteRequiredReject =>
      'Forneça um motivo para rejeitar a transferência.';

  @override
  String get trLastNote => 'Última nota';

  @override
  String get trResubmitHint =>
      'Edite e salve a transferência para enviá-la de volta para aprovação.';

  @override
  String get trEventsHeading => 'História';

  @override
  String get trEventCreated => 'Criado';

  @override
  String get trEventUpdated => 'Editado';

  @override
  String get trEventResubmitted => 'Reenviado para aprovação';

  @override
  String get trEventApproved => 'Aprovado';

  @override
  String get trEventChangesRequested => 'Alterações solicitadas';

  @override
  String get trEventRejected => 'Rejeitado';

  @override
  String get trEventCompleted => 'Concluído (estoque movido)';

  @override
  String get trSlipTitle => 'Comprovante de transferência de armazém';

  @override
  String get trApprovedBy => 'Aprovado em';

  @override
  String get navDeliveryApprovals => 'Aprovações de entrega';

  @override
  String get whFieldCode => 'Código do armazém';

  @override
  String get whFieldCodeHint =>
      'Código curto e exclusivo, por exemplo WH-001. Deixe em branco para gerar um.';

  @override
  String get whFieldType => 'Tipo de armazém';

  @override
  String get whFieldContactName => 'Pessoa de contato';

  @override
  String get whFieldContactPhone => 'Telefone de contato';

  @override
  String get whFieldNegative =>
      'Permitir que o estoque fique negativo (as remessas não são bloqueadas)';

  @override
  String get whNegativeAllowed => 'Estoque negativo permitido';

  @override
  String get whTypeOwn => 'Armazém próprio';

  @override
  String get whTypeWarehouseOnly => 'Apenas armazém';

  @override
  String get whTypeThirdParty => 'Terceiros (3PL)';

  @override
  String get whTypeTransit => 'Trânsito/consignação';

  @override
  String get dlApprovalsTitle => 'Aprovações de notas de entrega';

  @override
  String get dlNewOut => 'Nova nota de entrega de saída';

  @override
  String get dlNewIn => 'Nova nota de entrega recebida';

  @override
  String get dlColDirection => 'Direction';

  @override
  String get dlDirOut => 'Saída';

  @override
  String get dlDirIn => 'Entrada';

  @override
  String get dlFormOut => 'Nota de entrega de saída';

  @override
  String get dlFormIn => 'Nota de entrega recebida';

  @override
  String get dlSaveNew => 'Salvar nota de entrega';

  @override
  String get dlSaveEdit => 'Salvar alterações';

  @override
  String get dlCompletedHint =>
      'Concluído. Os movimentos de estoque foram registrados.';

  @override
  String get dlCompleteHintOut =>
      'Aprovado. Quando a mercadoria sair do armazém, marque a nota como preenchida para reduzir o estoque.';

  @override
  String get dlCompleteHintIn =>
      'Aprovado. Quando a mercadoria chegar, marque a nota como concluída para adicionar estoque.';

  @override
  String get dlCompleteOut => 'Marcar como enviado (concluído)';

  @override
  String get dlCompleteIn => 'Marcar como recebido (concluído)';

  @override
  String get dlSlipTitle => 'Nota de entrega';

  @override
  String get dlSignSender => 'Enviado por';

  @override
  String get dlSignReceiver => 'Recebido por';

  @override
  String get navGroupExpenses => 'Despesas';

  @override
  String get navGroupCash => 'Dinheiro';

  @override
  String get navStockCount => 'Contagem de estoque';

  @override
  String get navExpenses => 'Despesas';

  @override
  String get navSuppliers => 'Fornecedores';

  @override
  String get navEmployees => 'Funcionários';

  @override
  String get navExpenseReport => 'Relatório de despesas';

  @override
  String get navPaymentReport => 'Relatório de pagamentos';

  @override
  String get navChecks => 'Verificações';

  @override
  String get navCashBankReport => 'Caixa e relatório bancário';

  @override
  String get navCashFlow => 'Relatório de fluxo de caixa';

  @override
  String get commonEdit => 'Editar';

  @override
  String get supTitle => 'Fornecedores';

  @override
  String get supSearch => 'Pesquise nome, empresa ou EIN';

  @override
  String get supEdit => 'Editar fornecedor';

  @override
  String get supNew => 'Novo fornecedor';

  @override
  String get supName => 'Nome';

  @override
  String get supCompanyName => 'Company name';

  @override
  String get supType => 'Tipo';

  @override
  String get supTypeBusiness => 'Negócios';

  @override
  String get supTypeIndividual => 'Individual';

  @override
  String get supEin => 'EIN';

  @override
  String get supSsn => 'SSN';

  @override
  String get supEmail => 'E-mail';

  @override
  String get supPhone => 'Telefone';

  @override
  String get supFax => 'Fax';

  @override
  String get supAddress => 'Endereço';

  @override
  String get supCity => 'Cidade';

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
  String get supPriceList => 'Lista de preços';

  @override
  String get supPriceListBuy => 'Compra (COMPRAR)';

  @override
  String get supPriceListSell => 'Venda (VENDA)';

  @override
  String get supOpeningBalance => 'Saldo inicial';

  @override
  String get supContacts => 'Contatos';

  @override
  String get supContactName => 'Nome do contato';

  @override
  String get supAddContact => 'Adicionar contato';

  @override
  String get supEmpty => 'Ainda não há fornecedores.';

  @override
  String get empTitle => 'Funcionários';

  @override
  String get empEdit => 'Editar funcionário';

  @override
  String get empNew => 'Novo funcionário';

  @override
  String get empFullName => 'Nome completo';

  @override
  String get empEmail => 'E-mail';

  @override
  String get empSsn => 'SSN';

  @override
  String get empSsnHint => 'Apenas os últimos 4 dígitos são armazenados.';

  @override
  String get empRouting => 'Routing number';

  @override
  String get empAccount => 'Account number';

  @override
  String get empCategory => 'Categoria';

  @override
  String get empActive => 'Ativo';

  @override
  String get empInactive => 'inativo';

  @override
  String get empEmpty => 'Ainda não há funcionários.';

  @override
  String get expTitle => 'Despesas';

  @override
  String get expNew => 'Novas despesas';

  @override
  String get expEdit => 'Editar despesa';

  @override
  String get expFilter => 'Filtrar por status de pagamento';

  @override
  String get expFilterAll => 'Todos';

  @override
  String get expTitleField => 'Título';

  @override
  String get expSupplier => 'Fornecedor';

  @override
  String get expEmployee => 'Funcionário (pago do bolso)';

  @override
  String get expCategory => 'Categoria';

  @override
  String get expTags => 'Tags';

  @override
  String get expDate => 'Data da despesa';

  @override
  String get expDueDate => 'Data de vencimento';

  @override
  String get expTotalWithTax => 'Total (incl. impostos)';

  @override
  String get expTaxRate => 'Taxa de imposto sobre vendas%';

  @override
  String expPreview(String subtotal, String tax) {
    return 'Subtotal $subtotal · Imposto $tax';
  }

  @override
  String get expPaymentStatus => 'Status do pagamento';

  @override
  String get expPayAccount => 'Pago da conta';

  @override
  String get expPayMethod => 'Método';

  @override
  String get expPayDate => 'Data de pagamento';

  @override
  String get expPayAmount => 'Amount';

  @override
  String get expRecordPayment => 'Registrar pagamento';

  @override
  String get expNumber => 'Não.';

  @override
  String get expPayee => 'Fornecedor/funcionário';

  @override
  String get expStatus => 'Estado';

  @override
  String get expTotal => 'Total';

  @override
  String get expOpen => 'Valor em aberto';

  @override
  String get expSubtotal => 'Subtotal';

  @override
  String get expTax => 'Imposto sobre vendas';

  @override
  String get expPayments => 'Pagamentos';

  @override
  String get expNoPayments => 'Nenhum pagamento ainda.';

  @override
  String get expEmpty => 'Sem despesas nesta visualização.';

  @override
  String get expStatusUnpaid => 'Para pagar';

  @override
  String get expStatusPaid => 'Pago';

  @override
  String get expStatusEmployeePaid => 'Pago pelo funcionário';

  @override
  String get chkTitle => 'Verificações';

  @override
  String get chkDirection => 'Direction';

  @override
  String get chkDirReceived => 'Recebido';

  @override
  String get chkDirIssued => 'Emitido';

  @override
  String get chkNumber => 'Verifique não.';

  @override
  String get chkBank => 'Banco';

  @override
  String get chkFrom => 'Recebido de';

  @override
  String get chkTo => 'Emitido para';

  @override
  String get chkAmount => 'Amount';

  @override
  String get chkDueDate => 'Data de vencimento';

  @override
  String get chkAccount => 'Conta';

  @override
  String get chkAdd => 'Adicionar cheque';

  @override
  String get chkStatus => 'Estado';

  @override
  String get chkActions => 'Ações';

  @override
  String get chkClear => 'Limpar';

  @override
  String get chkBounce => 'Rejeitado';

  @override
  String get chkChooseAccount =>
      'Escolha a conta em dinheiro na qual o cheque será compensado.';

  @override
  String get chkEmpty => 'Não há verificações nesta visualização.';

  @override
  String get chkStatusPending => 'Pending';

  @override
  String get chkStatusCleared => 'Limpo';

  @override
  String get chkStatusBounced => 'Rejeitado';

  @override
  String get cashMovementsTitle => 'Movimentos manuais de dinheiro';

  @override
  String get cashAccount => 'Conta';

  @override
  String get cashDirection => 'Direction';

  @override
  String get cashDirIn => 'Em';

  @override
  String get cashDirOut => 'Saída';

  @override
  String get cashAmount => 'Amount';

  @override
  String get cashDate => 'Data';

  @override
  String get cashDescription => 'Descrição';

  @override
  String get cashAddMovement => 'Adicionar movimento';

  @override
  String get cashNoMovements => 'Não há movimentos nesta conta.';

  @override
  String get rptExpenseTitle => 'Relatório de despesas';

  @override
  String get rptPaymentTitle => 'Relatório de pagamentos';

  @override
  String get rptCashBankTitle => 'Caixa e relatório bancário';

  @override
  String get rptCashFlowTitle => 'Previsão de fluxo de caixa';

  @override
  String get rptCashFlowMode => 'Período de previsão';

  @override
  String get rptCategory => 'Categoria';

  @override
  String get rptCount => 'Contagem';

  @override
  String get rptPaid => 'Pago';

  @override
  String get rptOpen => 'Open';

  @override
  String get rptTotal => 'Total';

  @override
  String get rptTotalPaid => 'Total pago';

  @override
  String get rptMethod => 'Método';

  @override
  String get rptInflow => 'Influxo';

  @override
  String get rptOutflow => 'Saída';

  @override
  String get rptNet => 'Rede';

  @override
  String get rptEmpty => 'Não há dados para este período.';

  @override
  String get rptTodayBalance => 'Balanço hoje';

  @override
  String get rptOverdueReceipts => 'Recibos vencidos';

  @override
  String get rptOverduePayments => 'Pagamentos em atraso';

  @override
  String get rptTwelveWeeks => '12 semanas';

  @override
  String get rptTwelveMonths => '12 meses';

  @override
  String get rptPeriod => 'Período';

  @override
  String get rptReceipts => 'Receitas';

  @override
  String get rptPayments => 'Pagamentos';

  @override
  String get rptClosing => 'Saldo final';

  @override
  String get scTitle => 'Contagem de estoque';

  @override
  String get scWarehouse => 'Armazém';

  @override
  String get scNote => 'Nota de contagem (opcional)';

  @override
  String get scSave => 'Contagem de salvamentos';

  @override
  String get scSystem => 'Quantidade do sistema';

  @override
  String get scCounted => 'Quantidade contada';

  @override
  String get scDifference => 'Diferença';

  @override
  String get scEmpty => 'Nenhum produto rastreado.';

  @override
  String scSaved(String lines, String net) {
    return 'Contagem salva: $lines linha(s) ajustada(s), variação líquida $net.';
  }

  @override
  String get pdOpen => 'Detalhes';

  @override
  String get pdTabStock => 'Histórico de ações';

  @override
  String get pdTabPrices => 'Histórico de preços';

  @override
  String get pdTabSales => 'Sales';

  @override
  String get pdTabPurchases => 'Compras';

  @override
  String get pdWhen => 'Data';

  @override
  String get pdWarehouse => 'Armazém';

  @override
  String get pdType => 'Tipo';

  @override
  String get pdQuantity => 'Quantidade';

  @override
  String get pdReference => 'Reference';

  @override
  String get pdBy => 'Por';

  @override
  String get pdInvoice => 'Fatura';

  @override
  String get pdUnitPrice => 'Preço unitário';

  @override
  String get pdAmount => 'Amount';

  @override
  String get pdDeliveryNote => 'Nota de entrega';

  @override
  String get pdCounterparty => 'Contraparte';

  @override
  String get pdEmpty => 'Sem histórico ainda.';

  @override
  String get quoteFormUsdPerUnit => 'USD por 1 unidade';

  @override
  String get authEmailInvalid =>
      'Digite um e-mail válido, por exemplo nome@exemplo.com.';

  @override
  String get authNameShort => 'Use pelo menos 2 caracteres.';

  @override
  String get authPhoneInvalid =>
      'Digite um número de celular dos EUA válido, com 10 dígitos.';

  @override
  String get authPasswordRules =>
      'A senha deve ter pelo menos 8 caracteres, com uma letra maiúscula, uma minúscula e um número.';

  @override
  String get authRuleLength => 'Pelo menos 8 caracteres';

  @override
  String get authRuleUpper => 'Uma letra maiúscula';

  @override
  String get authRuleLower => 'Uma letra minúscula';

  @override
  String get authRuleDigit => 'Um número';

  @override
  String get authVerifyTitle => 'Confirme seus dados de contato';

  @override
  String get authVerifySub =>
      'Enviamos um código de 6 dígitos para seu e-mail e seu celular. Digite cada código para continuar.';

  @override
  String get authVerifyEmailLabel => 'E-mail';

  @override
  String get authVerifySmsLabel => 'Celular';

  @override
  String get authVerifySendEmail => 'Enviar código por e-mail';

  @override
  String get authVerifySendSms => 'Enviar código por SMS';

  @override
  String get authVerifyResend => 'Enviar um novo código';

  @override
  String get authVerifyCode => 'Código de 6 dígitos';

  @override
  String get authVerifyConfirm => 'Confirmar';

  @override
  String get authVerifySent => 'Código enviado. Ele expira em 10 minutos.';

  @override
  String get authVerifyNotDelivered =>
      'Não foi possível enviar o código agora. Tente novamente em alguns minutos.';

  @override
  String get authVerifyWrongCode =>
      'O código está errado ou expirou. Solicite um novo.';

  @override
  String get authVerifyDone => 'Confirmado';

  @override
  String get authVerifyContinue => 'Continuar';

  @override
  String get authVerifyNeedBoth =>
      'Confirme seu e-mail e seu celular para continuar.';

  @override
  String get authEmailTaken =>
      'Este e-mail já tem uma conta. Entre em vez disso.';

  @override
  String get authMobileTaken =>
      'Este número já tem uma conta. Entre em vez disso.';

  @override
  String get authCheckFailed =>
      'Não foi possível verificar agora. Saia do campo e tente de novo.';

  @override
  String get authRuleMatch => 'As senhas coincidem';

  @override
  String get gsAgreeAccuracyText =>
      'Certifico que as informações da empresa que inseri são precisas e que estou autorizado a agir em nome desta organização.';

  @override
  String get gsAgreeCommLink => 'Consentimento para comunicações eletrônicas';

  @override
  String get gsAgreeCommText =>
      'Concordo em receber e-mails, mensagens de texto e avisos no app da Ayanlab sobre minha conta e minhas declarações de impostos.';

  @override
  String get gsAgreeEsignLink => 'Consentimento de assinatura eletrônica';

  @override
  String get gsAgreeEsignText =>
      'Concordo em receber e assinar registros eletronicamente, conforme descrito no Consentimento E-Sign.';

  @override
  String get gsAgreementsSub =>
      'Leia cada documento e marque-o para continuar. O botão é ativado quando os cinco estiverem marcados.';

  @override
  String get gsAgreementsTitle => 'Último passo';

  @override
  String get gsAgreePrivacyLink => 'Aviso de Privacidade';

  @override
  String get gsAgreePrivacyText =>
      'Li o Aviso de Privacidade e concordo com o tratamento e o compartilhamento dos meus dados pessoais conforme descrito nele.';

  @override
  String get gsAgreeTermsLink => 'Termos de Serviço';

  @override
  String get gsAgreeTermsText => 'Li e aceito os Termos de Serviço.';

  @override
  String get gsBack => 'Voltar';

  @override
  String get gsCheckApproval => 'Organização aprovada';

  @override
  String get gsCheckCompany => 'Perfil da empresa salvo';

  @override
  String get gsCheckDocuments => 'Documentos obrigatórios enviados';

  @override
  String get gsCheckEmail => 'E-mail verificado';

  @override
  String get gsCheckMobile => 'Celular verificado';

  @override
  String get gsCompanySub =>
      'Informe os dados legais do seu negócio como aparecem nos documentos do IRS e do estado.';

  @override
  String get gsCompanyTitle => 'Informações da empresa';

  @override
  String get gsContinue => 'Continuar';

  @override
  String get gsDocOptional => 'Opcional';

  @override
  String get gsDocRequired => 'Obrigatório';

  @override
  String get gsDocsWebOnly =>
      'Por enquanto, os documentos só podem ser enviados no aplicativo web.';

  @override
  String get gsDocumentsNeedCompany =>
      'Salve primeiro as informações da sua empresa.';

  @override
  String get gsDocumentsSub =>
      'Envie os documentos obrigatórios no aplicativo web e, em seguida, envie a organização para análise.';

  @override
  String get gsDocumentsTitle => 'Documentos e aprovação';

  @override
  String get gsEinLocked => 'O EIN não pode ser alterado após a aprovação.';

  @override
  String get gsEntityCCorporation => 'Corporação C';

  @override
  String get gsEntityLLC => 'Sociedade limitada (LLC)';

  @override
  String get gsEntityNonprofit => 'Organização sem fins lucrativos';

  @override
  String get gsEntityPartnership => 'Sociedade';

  @override
  String get gsEntitySCorporation => 'Corporação S';

  @override
  String get gsEntitySoleProprietorship => 'Empresa individual';

  @override
  String get gsErrEin => 'Digite um EIN de 9 dígitos, por exemplo 12-3456789.';

  @override
  String get gsErrEmail => 'Digite um e-mail válido.';

  @override
  String gsErrLength(int min, int max) {
    return 'Digite de $min a $max caracteres.';
  }

  @override
  String get gsErrPercent => 'Digite um número inteiro de 1 a 100.';

  @override
  String get gsErrPhone =>
      'Digite um número de telefone dos EUA válido, com 10 dígitos.';

  @override
  String get gsErrRequired => 'Este campo é obrigatório.';

  @override
  String get gsErrUrl => 'Comece com http:// ou https://';

  @override
  String get gsErrZip => 'Digite um CEP de 5 dígitos ou ZIP+4.';

  @override
  String get gsFAddress1 => 'Endereço';

  @override
  String get gsFAddress2 => 'Complemento (opcional)';

  @override
  String get gsFBusinessEmail => 'E-mail comercial (opcional)';

  @override
  String get gsFCity => 'Cidade';

  @override
  String get gsFDba => 'Nome fantasia / DBA (opcional)';

  @override
  String get gsFEin => 'EIN (número de identificação do empregador)';

  @override
  String get gsFEntityType => 'Tipo de entidade';

  @override
  String get gsFIndustry => 'Setor (opcional)';

  @override
  String get gsFLegalName => 'Razão social';

  @override
  String get gsFOwnerName => 'Nome completo';

  @override
  String get gsFOwnerPercent => 'Percentual de participação';

  @override
  String get gsFOwnerTitle =>
      'Cargo (por exemplo Owner, CEO ou Managing Member)';

  @override
  String get gsFPhone => 'Telefone comercial (EUA)';

  @override
  String get gsFState => 'Estado';

  @override
  String get gsFStateFormed => 'Estado de constituição';

  @override
  String get gsFWebsite => 'Site (opcional)';

  @override
  String get gsFZip => 'CEP';

  @override
  String get gsHomeOpening =>
      'Tudo aprovado. O espaço de trabalho abre na próxima vez que você iniciar o app.';

  @override
  String get gsHomeSub =>
      'Conclua estas etapas. As outras páginas abrem quando todas estiverem prontas.';

  @override
  String gsHomeTitle(String name) {
    return 'Bem-vindo, $name';
  }

  @override
  String get gsHomeWaiting =>
      'Sua organização aguarda aprovação. Você terá acesso assim que ela for aprovada.';

  @override
  String get gsLockedHint =>
      'Abre quando o e-mail, o celular e a empresa estiverem verificados e aprovados';

  @override
  String get gsNavCompany => 'Empresa';

  @override
  String get gsNavDocuments => 'Documentos e aprovação';

  @override
  String get gsNavHome => 'Primeiros passos';

  @override
  String get gsNavProfile => 'Perfil';

  @override
  String get gsNavVerifyEmail => 'Verificar e-mail';

  @override
  String get gsNavVerifyMobile => 'Verificar celular';

  @override
  String get gsNo => 'Não';

  @override
  String get gsOpen => 'Abrir';

  @override
  String get gsProfileName => 'Nome';

  @override
  String get gsProfileOrg => 'Organização';

  @override
  String get gsProfileSub => 'Os dados da sua conta e o status da verificação.';

  @override
  String get gsProfileTitle => 'Perfil';

  @override
  String gsReviewStatus(String status) {
    return 'Status da análise: $status';
  }

  @override
  String get gsSaveContinue => 'Salvar e continuar';

  @override
  String get gsSectionAddress => 'Endereço do negócio';

  @override
  String get gsSectionContact => 'Contato';

  @override
  String get gsSectionOwner => 'Proprietário ou signatário';

  @override
  String get gsStepAgreements => '3. Acordos';

  @override
  String get gsStepCompany => '2. Empresa';

  @override
  String get gsSubmitReview => 'Enviar para análise';

  @override
  String get gsVerifyEmailLabel => 'E-mail';

  @override
  String get gsVerifyEmailSub =>
      'Digite o código de 6 dígitos que enviamos para o seu e-mail.';

  @override
  String get gsVerifyMobileLabel => 'Celular';

  @override
  String get gsVerifyMobileSub =>
      'Digite o código de 6 dígitos que enviamos para o seu celular.';

  @override
  String get gsYes => 'Sim';

  @override
  String get authEmailLabel => 'E-mail';

  @override
  String get gsStepOrg => '1. Organização';

  @override
  String get gsOrgTitle => 'Escolha sua organização';

  @override
  String get gsOrgSub =>
      'Entre em uma empresa que já usa a Ayanlab ou crie uma nova organização. Para entrar, é preciso a aprovação do administrador.';

  @override
  String get gsOrgJoinTitle => 'Entrar em uma organização existente';

  @override
  String get gsOrgSearchHint => 'Nome ou código da organização';

  @override
  String get gsOrgSearch => 'Pesquisar';

  @override
  String get gsOrgNone =>
      'Nenhuma organização aprovada corresponde à sua pesquisa.';

  @override
  String get gsOrgRequest => 'Solicitar entrada';

  @override
  String get gsOrgCreateTitle => 'Criar nova organização';

  @override
  String get gsOrgCreateSub =>
      'Você será o administrador da organização. Depois, informará os dados da empresa.';

  @override
  String get gsOrgCreateButton => 'Criar organização';

  @override
  String gsJoinedPending(String name) {
    return 'Sua solicitação para entrar em $name foi enviada. O acesso será liberado quando um administrador aprová-la.';
  }

  @override
  String get gsCompanyJoinedNote =>
      'Apenas o administrador da sua organização pode editar os dados da empresa.';

  @override
  String get gsCompanyEditSub =>
      'Atualize os dados legais do seu negócio. As alterações são verificadas conforme as regras da plataforma.';

  @override
  String get gsSaveChanges => 'Salvar alterações';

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
