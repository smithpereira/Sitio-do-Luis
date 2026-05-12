program SSSistemas;

uses
  Forms,
  UControleCliente in 'forms\UControleCliente.pas' {controleCliente},
  UControleEstoque in 'forms\UControleEstoque.pas' {controleEstoque},
  UControleFuncionario in 'forms\UControleFuncionario.pas' {controleFuncionario},
  UControleUsuario in 'forms\UControleUsuario.pas' {controleUsuario},
  UControleVendas in 'forms\UControleVendas.pas' {controleVendas},
  UEstoque in 'forms\UEstoque.pas' {estoque},
  UFechamentoMensal in 'forms\UFechamentoMensal.pas' {fechamentoMensal},
  uFuncionario in 'forms\uFuncionario.pas' {funcionario},
  UItensVenda in 'forms\UItensVenda.pas' {itensVenda},
  uManterCliente in 'forms\uManterCliente.pas' {manterCliente},
  UPagamentos in 'forms\UPagamentos.pas' {pagamentos},
  Biblioteca in 'config\Biblioteca.pas',
  Udm in 'config\Udm.pas' {dm: TDataModule},
  UPDV in 'forms\UPDV.pas' {pdv},
  uRelConsEstoqye5 in 'relatorios\uRelConsEstoqye5.pas' {relConsEstoque5: TQuickRep},
  uRelConsEstoque3 in 'relatorios\uRelConsEstoque3.pas' {relConsEstoque3: TQuickRep},
  uRelConsFuncionario2 in 'relatorios\uRelConsFuncionario2.pas' {RelConsFuncionario2: TQuickRep},
  uRelControle4 in 'relatorios\uRelControle4.pas' {relControle4: TQuickRep},
  uRelEncerraCaixa in 'relatorios\uRelEncerraCaixa.pas' {relEncerraCaixa: TQuickRep},
  UrelEstoque in 'relatorios\UrelEstoque.pas' {relEstoque: TQuickRep},
  uRelEstoqueTodos in 'relatorios\uRelEstoqueTodos.pas' {relControle5: TQuickRep},
  uRelFechamentoMensal in 'relatorios\uRelFechamentoMensal.pas' {relFechamentoMensal: TQuickRep},
  uRelFiado2 in 'relatorios\uRelFiado2.pas' {relFiado2: TQuickRep},
  uRelVendasDesconto in 'uRelVendasDesconto.pas' {relVendasDesconto: TQuickRep},
  uRelFiadoEmAberto in 'relatorios\uRelFiadoEmAberto.pas' {relFiadoEmAberto: TQuickRep},
  uRelGeral in 'relatorios\uRelGeral.pas' {relGeral: TQuickRep},
  uRelGeral3 in 'relatorios\uRelGeral3.pas' {relGeral3: TQuickRep},
  urelGeral5 in 'relatorios\urelGeral5.pas' {Form2},
  uRelTransfProdutos in 'relatorios\uRelTransfProdutos.pas' {relTProdutos: TQuickRep},
  uRelGeral7 in 'relatorios\uRelGeral7.pas' {relGeral7: TQuickRep},
  uRelFiado5 in 'relatorios\uRelFiado5.pas' {relFiado5: TQuickRep},
  URelOS in 'relatorios\URelOS.pas' {relOS: TQuickRep},
  uRelPagamentosCliente in 'relatorios\uRelPagamentosCliente.pas' {relPagamentosCliente: TQuickRep},
  uRelTransfRecurso in 'relatorios\uRelTransfRecurso.pas' {relTransfRecurso: TQuickRep},
  UParametros in 'forms\UParametros.pas' {parametros},
  uCadastroUsuario in 'forms\uCadastroUsuario.pas' {manterUsuario},
  UPreRel in 'forms\UPreRel.pas' {preRel},
  ULogin in 'forms\ULogin.pas' {login},
  uRelGeral6 in 'relatorios\uRelGeral6.pas' {relGeral6: TQuickRep},
  uRelFiado6 in 'relatorios\uRelFiado6.pas' {relFiado6: TQuickRep},
  uRelFiadoAberto in 'relatorios\uRelFiadoAberto.pas' {relFiadoAberto: TQuickRep},
  UTransferencia in 'forms\UTransferencia.pas' {transferencia},
  UBackup in 'config\UBackup.pas' {backup},
  UPorcoes in 'forms\UPorcoes.pas' {porcoes},
  UMesa in 'formsSitio\UMesa.pas' {mesa},
  uRelatorioMesa in 'relatorios\uRelatorioMesa.pas' {relatorioMesa: TQuickRep},
  UFormaPgto in 'formsSitio\UFormaPgto.pas' {formaPgto},
  UFormaPgtoMesa in 'formMesa\UFormaPgtoMesa.pas' {formaPgtoMesa},
  UTransmissao in 'forms\UTransmissao.pas' {transmissao},
  uRelConsFuncionario in 'relatorios\uRelConsFuncionario.pas' {RelConsFuncionario: TQuickRep},
  uCliente in 'formsSitio\uCliente.pas' {cliente},
  UCkVendas in 'forms\UCkVendas.pas' {ckVendas},
  UConsultaEstoque in 'forms\UConsultaEstoque.pas' {consultaEstoque},
  uRelConsEstoqye2 in 'relatorios\uRelConsEstoqye2.pas' {relConsEstoque2: TQuickRep},
  UEstornoItens in 'forms\UEstornoItens.pas' {estornoItens},
  URelConsultaVendas in 'relatorios\URelConsultaVendas.pas' {relConsultaVendas: TQuickRep},
  UGeradorRelatorioItensVendas in 'forms\UGeradorRelatorioItensVendas.pas' {GeradorRelatorioItensVendas},
  UPrerel2 in 'forms\UPrerel2.pas' {prerel2},
  UGeradorRelatorio in 'forms\UGeradorRelatorio.pas' {GeradorRelatorio},
  uRelLucro in 'relatorios\uRelLucro.pas' {relLucro: TQuickRep},
  uRelPorcoes in 'relatorios\uRelPorcoes.pas' {relPorcoes: TQuickRep},
  UContrFuncionario in 'forms\UContrFuncionario.pas' {contracheque},
  UExtrato2 in 'forms\UExtrato2.pas' {extrato2},
  UExtrato in 'forms\UExtrato.pas' {extrato},
  UCkConsultaProdutos in 'forms\UCkConsultaProdutos.pas' {CKConsProd},
  UConfig in 'UConfig.pas' {baixa},
  uRelFiado in 'relatorios\uRelFiado.pas' {relFiado: TQuickRep},
  UItens in 'forms\UItens.pas' {Itens},
  uControleMesa in 'forms\uControleMesa.pas' {controleMesa},
  uRelatorioControle in '..\SSSistemasTV\relatorios\uRelatorioControle.pas' {relatorioControle: TQuickRep},
  uRelMesa1 in 'relatorios\uRelMesa1.pas' {relMesa1: TQuickRep},
  UPagVendas in 'forms\UPagVendas.pas' {pagVendas},
  uRelFiado3 in 'relatorios\uRelFiado3.pas' {relFiado3: TQuickRep},
  uRelFiado4 in 'relatorios\uRelFiado4.pas' {relFiado4},
  uRelMovimentoDiversos2 in 'relatorios\uRelMovimentoDiversos2.pas' {relMD2: TQuickRep},
  uRelMesa in 'relatorios\uRelMesa.pas' {relMesa: TQuickRep},
  uRelEstorno in 'relatorios\uRelEstorno.pas' {relConsEstoqueEst: TQuickRep},
  UAtivarDesativarClientes in 'forms\UAtivarDesativarClientes.pas' {ativarDesativarClientes},
  UAtivarDesativarProdutos in 'forms\UAtivarDesativarProdutos.pas' {ativarDesativarProduto},
  uRelConsEstoqye4 in 'relatorios\uRelConsEstoqye4.pas' {relConsEstoque4: TQuickRep},
  uRelConsEstoqye in 'relatorios\uRelConsEstoqye.pas' {relConsEstoque: TQuickRep},
  uRelBaixaV in 'relatorios\uRelBaixaV.pas' {relBaixaV: TQuickRep},
  uRelCartao in 'relatorios\uRelCartao.pas' {relCartao: TQuickRep},
  UImportaTxtExtrato in 'config\UImportaTxtExtrato.pas' {importaTxtExtrato},
  UCkContraCheque in 'UCkContraCheque.pas' {ckContraCheque},
  UConfigTicket in 'config\UConfigTicket.pas' {configTick},
  UconfigF11 in 'formsSitio\UconfigF11.pas' {configF11},
  UConfigCombo in 'formsSitio\UConfigCombo.pas' {configCombo},
  UProdutosCombo in 'formsSitio\UProdutosCombo.pas' {produtoCombo},
  UrelEstornos in 'relatorios\UrelEstornos.pas' {relEstornos: TQuickRep},
  UEventos in 'formsSitio\UEventos.pas' {eventos},
  URelEventos in 'relatorios\URelEventos.pas' {relEventos: TQuickRep},
  uRelParceria in 'relatorios\uRelParceria.pas' {relParceria: TQuickRep},
  UEstorno in 'forms\UEstorno.pas' {estorno},
  UValidaCombo in 'formsSitio\UValidaCombo.pas' {validaCombo},
  URelBaixa in 'relatorios\URelBaixa.pas' {QuickReport1: TQuickRep},
  uRelControleEstoque2 in 'uRelControleEstoque2.pas' {relControleEstoque2: TQuickRep},
  UHugo in 'forms\UHugo.pas' {hugo},
  UExibirZeDelivery in 'forms\UExibirZeDelivery.pas' {zeDelivery},
  Unit1 in 'Unit1.pas' {Form1},
  UMovZe in 'config\UMovZe.pas' {movze},
  UPlanilhasImportadas in 'forms\UPlanilhasImportadas.pas' {planilhas},
  Teste in 'config\Teste.pas' {Form3},
  uRelMovimentoDiversos in 'relatorios\uRelMovimentoDiversos.pas' {relMD: TQuickRep},
  uRelControleEstoque in 'relatorios\uRelControleEstoque.pas' {relControleEstoque: TQuickRep},
  URelEstornosMovDiversos in 'relatorios\URelEstornosMovDiversos.pas' {relEstMovDiversos: TQuickRep},
  UConfigPack in 'forms\UConfigPack.pas' {configPack},
  UEncerrar in 'config\UEncerrar.pas' {abrirCaixa},
  URelEstornoMD in 'relatorios\URelEstornoMD.pas' {relEstMD: TQuickRep},
  UAtualizarResgatarServidor in 'forms\UAtualizarResgatarServidor.pas' {atualizaServ},
  UAlterarFormaPgto in 'forms\UAlterarFormaPgto.pas' {alterarFP},
  UCadMotivo in 'forms\UCadMotivo.pas' {cadMotivo},
  USelecionarMotivo in 'forms\USelecionarMotivo.pas' {selecionarMotivo},
  USelecionarTipoEstorno in 'forms\USelecionarTipoEstorno.pas' {selecionarTipoEstorno},
  UListaSubs in 'forms\UListaSubs.pas' {subsProduto},
  UExcluirTodasVendas in 'forms\UExcluirTodasVendas.pas' {excluirVendas},
  UCaixas in 'forms\UCaixas.pas' {caixas},
  UConexao in 'forms\UConexao.pas' {conexao};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(Tlogin, login);
  Application.CreateForm(Tconexao, conexao);
  Application.CreateForm(TexcluirVendas, excluirVendas);
  Application.CreateForm(TsubsProduto, subsProduto);
  Application.CreateForm(TfechamentoMensal, fechamentoMensal);
  Application.CreateForm(TmanterUsuario, manterUsuario);
  Application.CreateForm(Testoque, estoque);
  Application.CreateForm(TconfigPack, configPack);
  Application.CreateForm(TForm3, Form3);
  Application.CreateForm(Thugo, hugo);
  Application.CreateForm(Tmovze, movze);
  Application.CreateForm(Tpdv, pdv);
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(Tdm, dm);
  Application.CreateForm(TzeDelivery, zeDelivery);
  Application.CreateForm(TCKConsProd, CKConsProd);
  Application.CreateForm(Testorno, estorno);
  Application.CreateForm(Teventos, eventos);
  Application.CreateForm(TconfigCombo, configCombo);
  Application.CreateForm(TconfigF11, configF11);
  Application.CreateForm(Textrato2, extrato2);
  Application.CreateForm(TconfigTick, configTick);
  Application.CreateForm(Textrato, extrato);
  Application.CreateForm(TimportaTxtExtrato, importaTxtExtrato);
  Application.CreateForm(TcontroleCliente, controleCliente);
  Application.CreateForm(TForm2, Form2);
  Application.CreateForm(Tbaixa, baixa);
  Application.CreateForm(TativarDesativarClientes, ativarDesativarClientes);
  Application.CreateForm(TcontroleMesa, controleMesa);
  Application.CreateForm(Ttransferencia, transferencia);
  Application.CreateForm(TckVendas, ckVendas);
  Application.CreateForm(Tcontracheque, contracheque);
  Application.CreateForm(TGeradorRelatorioItensVendas, GeradorRelatorioItensVendas);
  Application.CreateForm(Tpagamentos, pagamentos);
  Application.CreateForm(TpreRel, preRel);
  Application.CreateForm(TestornoItens, estornoItens);
  Application.CreateForm(TconsultaEstoque, consultaEstoque);
  Application.CreateForm(Tporcoes, porcoes);
  Application.CreateForm(TcontroleFuncionario, controleFuncionario);
  Application.CreateForm(TcontroleUsuario, controleUsuario);
  Application.CreateForm(TcontroleEstoque, controleEstoque);
  Application.CreateForm(TcontroleVendas, controleVendas);
  Application.CreateForm(Tfuncionario, funcionario);
  Application.CreateForm(TitensVenda, itensVenda);
  Application.CreateForm(TmanterCliente, manterCliente);
  Application.CreateForm(TrelConsEstoque5, relConsEstoque5);
  Application.CreateForm(TrelConsEstoque3, relConsEstoque3);
  Application.CreateForm(TRelConsFuncionario2, RelConsFuncionario2);
  Application.CreateForm(TrelControle4, relControle4);
  Application.CreateForm(TrelEncerraCaixa, relEncerraCaixa);
  Application.CreateForm(TrelEstoque, relEstoque);
  Application.CreateForm(TrelControle5, relControle5);
  Application.CreateForm(TrelFechamentoMensal, relFechamentoMensal);
  Application.CreateForm(TrelFiado2, relFiado2);
  Application.CreateForm(TrelVendasDesconto, relVendasDesconto);
  Application.CreateForm(TrelFiadoEmAberto, relFiadoEmAberto);
  Application.CreateForm(TrelGeral, relGeral);
  Application.CreateForm(TrelGeral3, relGeral3);
  Application.CreateForm(TrelTProdutos, relTProdutos);
  Application.CreateForm(TrelGeral7, relGeral7);
  Application.CreateForm(TrelFiado5, relFiado5);
  Application.CreateForm(TrelOS, relOS);
  Application.CreateForm(TrelPagamentosCliente, relPagamentosCliente);
  Application.CreateForm(TrelTransfRecurso, relTransfRecurso);
  Application.CreateForm(Tparametros, parametros);
  Application.CreateForm(TrelGeral6, relGeral6);
  Application.CreateForm(TrelFiado6, relFiado6);
  Application.CreateForm(TrelFiadoAberto, relFiadoAberto);
  Application.CreateForm(Tbackup, backup);
  Application.CreateForm(Tmesa, mesa);
  Application.CreateForm(TrelatorioMesa, relatorioMesa);
  Application.CreateForm(TrelLucro, relLucro);
  Application.CreateForm(TformaPgto, formaPgto);
  Application.CreateForm(TformaPgtoMesa, formaPgtoMesa);
  Application.CreateForm(Ttransmissao, transmissao);
  Application.CreateForm(TRelConsFuncionario, RelConsFuncionario);
  Application.CreateForm(Tcliente, cliente);
  Application.CreateForm(TrelConsEstoque2, relConsEstoque2);
  Application.CreateForm(TrelConsultaVendas, relConsultaVendas);
  Application.CreateForm(TGeradorRelatorio, GeradorRelatorio);
  Application.CreateForm(TrelPorcoes, relPorcoes);
  Application.CreateForm(TrelFiado, relFiado);
  Application.CreateForm(TItens, Itens);
  Application.CreateForm(TrelatorioControle, relatorioControle);
  Application.CreateForm(TrelMesa1, relMesa1);
  Application.CreateForm(TpagVendas, pagVendas);
  Application.CreateForm(TrelFiado3, relFiado3);
  Application.CreateForm(TrelFiado4, relFiado4);
  Application.CreateForm(TrelMD2, relMD2);
  Application.CreateForm(TrelMesa, relMesa);
  Application.CreateForm(TrelConsEstoqueEst, relConsEstoqueEst);
  Application.CreateForm(TativarDesativarProduto, ativarDesativarProduto);
  Application.CreateForm(TrelConsEstoque4, relConsEstoque4);
  Application.CreateForm(TrelConsEstoque, relConsEstoque);
  Application.CreateForm(TrelBaixaV, relBaixaV);
  Application.CreateForm(TrelCartao, relCartao);
  Application.CreateForm(TckContraCheque, ckContraCheque);
  Application.CreateForm(TprodutoCombo, produtoCombo);
  Application.CreateForm(TrelEstornos, relEstornos);
  Application.CreateForm(TrelEventos, relEventos);
  Application.CreateForm(TrelParceria, relParceria);
  Application.CreateForm(TvalidaCombo, validaCombo);
  Application.CreateForm(TQuickReport1, QuickReport1);
  Application.CreateForm(TrelControleEstoque2, relControleEstoque2);
  Application.CreateForm(Tplanilhas, planilhas);
  Application.CreateForm(TrelMD, relMD);
  Application.CreateForm(TrelControleEstoque, relControleEstoque);
  Application.CreateForm(Tprerel2, prerel2);
  Application.CreateForm(TrelEstMovDiversos, relEstMovDiversos);
  Application.CreateForm(TabrirCaixa, abrirCaixa);
  Application.CreateForm(TrelEstMD, relEstMD);
  Application.CreateForm(TatualizaServ, atualizaServ);
  Application.CreateForm(TalterarFP, alterarFP);
  Application.CreateForm(TcadMotivo, cadMotivo);
  Application.CreateForm(TselecionarMotivo, selecionarMotivo);
  Application.CreateForm(TselecionarTipoEstorno, selecionarTipoEstorno);
  Application.CreateForm(Tcaixas, caixas);
  Application.Run;
end.
