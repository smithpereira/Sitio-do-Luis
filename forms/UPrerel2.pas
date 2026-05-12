unit UPrerel2;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, StdCtrls,DateUtils, ComCtrls, Buttons, DB,
  ZAbstractRODataset, ZAbstractDataset, ZDataset;

type
  Tprerel2 = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    GroupBox1: TGroupBox;
    rbMD: TRadioButton;
    txtDt1: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    txtdt2: TDateTimePicker;
    cbCaixa: TComboBox;
    Label3: TLabel;
    Label4: TLabel;
    cbCateg: TComboBox;
    Label5: TLabel;
    cbOrig: TComboBox;
    Label6: TLabel;
    cbProdutos: TComboBox;
    Label7: TLabel;
    cbTipo: TComboBox;
    Label8: TLabel;
    cbCliente: TComboBox;
    btnLimpar: TBitBtn;
    BitBtn2: TBitBtn;
    rbFM: TRadioButton;
    qrCombo: TZQuery;
    rbLucro: TRadioButton;
    rbBaixa: TRadioButton;
    qrM: TZQuery;
    rbVendasDesconto: TRadioButton;
    qr: TZQuery;
    rbTransfRecurso: TRadioButton;
    rbMovEst: TRadioButton;
    rbInc: TRadioButton;
    rbGP: TRadioButton;
    rbPgFiado: TRadioButton;
    rbFiadoAberto: TRadioButton;
    rbPorcoes: TRadioButton;
    rbTransfProdutos: TRadioButton;
    rbGeral: TRadioButton;
    rbVDesc: TRadioButton;
    Button1: TButton;
    rbVendasFiado: TRadioButton;
    rbVC: TRadioButton;
    rbMDFM: TRadioButton;
    rbEvento: TRadioButton;
    h1: TDateTimePicker;
    Label9: TLabel;
    h2: TDateTimePicker;
    Label10: TLabel;
    rbLucroHora: TRadioButton;
    Button2: TButton;
    qrBaixa: TZQuery;
    rbControleEstoque: TRadioButton;
    rbEMD: TRadioButton;
    Button3: TButton;
    qrCaix: TZQuery;
    procedure Fechar1Click(Sender: TObject);
    procedure rbMDClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure rbEMDClick(Sender: TObject);
    procedure rbFMClick(Sender: TObject);
    procedure carregarParametros(tipo: string);
    procedure rbLucroClick(Sender: TObject);
    procedure rbVendasDescontoClick(Sender: TObject);
    procedure rbBaixaClick(Sender: TObject);
    procedure rbTransfRecursoClick(Sender: TObject);
    procedure rbMovEstClick(Sender: TObject);
    procedure rbIncClick(Sender: TObject);
    procedure rbGPClick(Sender: TObject);
    procedure rbPgFiadoClick(Sender: TObject);
    procedure rbFiadoAbertoClick(Sender: TObject);
    procedure rbPorcoesClick(Sender: TObject);
    procedure rbTransfProdutosClick(Sender: TObject);
    procedure rbGeralClick(Sender: TObject);
    procedure enabled;
    procedure rbVDescClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure rbVCClick(Sender: TObject);
    procedure rbVendasFiadoClick(Sender: TObject);
    procedure rbMDFMClick(Sender: TObject);
    procedure rbEstornoClick(Sender: TObject);
    procedure rbLucroHoraClick(Sender: TObject);
    procedure rbEventoClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure validacaoUsuario();
    procedure rbControleEstoqueClick(Sender: TObject);
    procedure Button3Click(Sender: TObject);
  private
    { Private declarations }
  public
    idUsuario,login,data2:string;
  end;

var
  prerel2: Tprerel2;

implementation

uses StdConvs, uRelMovimentoDiversos, Biblioteca, Udm, uRelLucro,
  uRelVendasDesconto, uRelConsEstoqye, uRelTransfRecurso, uRelConsEstoqye2,
  uRelPagamentosCliente, uRelFiadoAberto, uRelPorcoes, uRelTransfProdutos,
  uRelGeral7, UPDV, UCkConsultaProdutos, uControleMesa, uRelConsEstoqye4,
  uRelConsEstoqye5, uRelEstorno, uRelFiado6, uRelCartao, UrelEstornos,
  URelEventos, uRelParceria, UEstorno, uRelBaixaV, uRelControleEstoque, uRelControleEstoque2,
  URelEstornosMovDiversos, URelEstornoMD, UListaSubs;

{$R *.dfm}

procedure Tprerel2.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure Tprerel2.rbMDClick(Sender: TObject);
begin
  h1.Enabled:=false;
  h2.Enabled:=false;
  btnLimpar.Click;
  cbCaixa.Enabled:=true;
  cbCateg.Enabled:=true;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=false;
  cbTipo.Enabled:=true;
  cbCliente.Enabled:=false;
  cbCateg.Items.Add('PGTO FUNCIONARIOS');
  carregarParametros('CMD');
  validacaoUsuario;
end;

procedure Tprerel2.btnLimparClick(Sender: TObject);
begin
  cbCaixa.ItemIndex:=-1;
  cbCateg.ItemIndex:=-1;
  cbProdutos.ItemIndex:=-1;
  cbOrig.ItemIndex:=-1;
  cbTipo.ItemIndex:=-1;
  cbCliente.ItemIndex:=-1;
end;

procedure Tprerel2.BitBtn2Click(Sender: TObject);
var t,marg,ttItens,ttVDesc,saldAntMov,saldAntV,saldoAntRF,ttAnt,ttGeralVP,ttGeralVPul,ttGeralCompraP,ttGeralCompraPul,ttDespesasEvento,liquido:string;      Hora: TTime;
label x;
begin
 if (rbControleEstoque.Checked=true) then
   begin
     relControleEstoque.QRGroup1.enabled := true;
     with relControleEstoque.qrRelGeral do
     begin
       Close;
       SQL.Clear;
       sql.add('set @saldo=null');
       ExecSQL;
     end;
     with relControleEstoque.qrRelGeral do
     begin
       Close;
       SQL.Clear;
       sql.add('set @saldo=0;');
       ExecSQL;
     end;
     with relControleEstoque.qrRelGeral do
     begin
       Close;
       SQL.Clear;
       sql.add('select caixa,produto,sum(creditoQtd-debitoQtd) as saldo');
      sql.add('from controleestoque ');
        sql.add('where ativo=1');
        if(cbCaixa.Text<>'')then
         begin
           SQL.Add(' and caixa='''+cbCaixa.Text+'''');
         end;
         if(cbProdutos.Text<>'')then
         begin
           SQL.Add(' and produto='''+cbProdutos.Text+'''');
         end;
         sql.add(' group by produto,caixa order by produto asc');
     { sql.add('SELECT caixa,produto,creditoQtd,debitoQtd,');
        sql.add('saldo');
        sql.add('FROM (SELECT caixa,produto,creditoQtd,debitoQtd,');
        sql.add('@debito_credito := cd AS tipo,');
        sql.add('@saldo := IF(@debito_credito = 1,@saldo + creditoQtd, @saldo - debitoQtd) AS saldo');
        sql.add('FROM controleestoque');
        sql.add('where ativo=1');

        if(cbCaixa.Text<>'')then
         begin
           SQL.Add(' and caixa='''+cbCaixa.Text+'''');
         end;
         sql.add(') as extrato group by produto,caixa,creditoQtd,debitoQtd');      }
       Open;
     end;
     if cbCaixa.Text <> '' then
     begin
       with relControleEstoque2.qrRelGeral do
       begin
         Close;
         SQL.Clear;
         sql.add('select produto,sum(creditoQtd-debitoQtd) as quantidade ');
         sql.add('from controleestoque ');
         sql.add('where ativo=1 and caixa='''+cbCaixa.Text+''' group by produto order by produto asc');
         Open;
       end;
       relControleEstoque2.qrlabel7.caption:='Relatório Controle de Estoque - '+cbCaixa.Text;
       relControleEstoque2.Preview;
     end
     else
     begin
       relControleEstoque.Preview;
     end;
     end
     else

   {if(rbEstorno.Checked = true)then
   begin
     with relEstornos.qr do
     begin
       Close;
       SQL.Clear;
       SQL.add('select e.dtCad,e.hora,e.produto,e.motivo,e.qtd,e.tipo,(case when e.tipo=''TRANSFERENCIA'' then concat(e.caixaDe," - ",e.caixaPara) else e.caixaDe end)as caixa,u.login from estorno e inner join usuario u on u.id=e.id_usuario');
       SQL.add('where 1=1');
       Open;
     end;
     relEstornos.Preview;
   end
   else}
   if (rbVC.Checked=true) then
   begin
     with relCartao.qrRelGeral do
     begin
       Close;
       SQL.Clear;
      SQL.add('select dataCadastro,hora,v.id as cv,v.caixa,v.total as totalvd,');
      SQL.add('sum(case when forma=''CCREDITO'' then valor else 0 end)+sum(case when forma=''CDEBITO'' then valor else 0 end)as total,');
      SQL.add('sum(case when forma=''CCREDITO'' then valor else 0 end)as credito,');
      SQL.add('sum(case when forma=''CDEBITO'' then valor else 0 end)as debito from vendas v');
      SQL.add('inner join formapgto f on v.id=f.id_vendas');
      SQL.add('where v.evento=0 and v.ativo=1 and f.forma in(''CCREDITO'',''CDEBITO'')');
       if(cbCaixa.Text<>'')then
       begin
         SQL.Add('and v.caixa='''+cbCaixa.Text+'''');
         relCartao.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
       end
       else
       begin
         relCartao.qrCaixa.Caption:='Caixa: Todos';
       end;
       SQL.Add('and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
       SQL.Add('group by dataCadastro,hora,v.id,v.caixa');
       SQL.Add('order by  datacadastro,hora desc');
       Open;
     end;
     relCartao.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
     relCartao.Preview;
     end
   else


  if (rbVendasFiado.Checked=true) then
   begin
     relfiado6.QRGroup1.enabled := true;
     with relfiado6.qrRelGeral do
     begin
       Close;
       SQL.Clear;
       sql.add('SELECT v.caixa,v.dataCadastro,v.id,c.nome,v.id_cliente,f.valor as fiado');
       sql.add('FROM vendas v inner join cliente c on v.id_cliente=c.id');
       sql.add('inner join formapgto f  on v.id=f.id_vendas');
       SQL.Add('where v.evento=0 and v.ativo=1 and f.forma=''FIADO''');

       if(cbCaixa.Text<>'')then
       begin
         SQL.Add('and v.caixa='''+cbCaixa.Text+'''');
       end;
       if(cbCliente.Text<>'')then
       begin
         SQL.Add('and c.nome='''+cbCliente.Text+'''');
       end;
       SQL.Add('and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
       SQL.Add('order by  c.nome asc,datacadastro desc');
       Open;
     end;
     relfiado6.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
     relfiado6.Preview;
     end
   else
  if rbGeral.Checked=true then
  begin
    if (cbCaixa.Text='')and(cbOrig.Text='')then
    begin
      with  relGeral7.qrRelGeral do
      begin
        close;
        sql.Clear;
        SQL.add('select caixa_origem,sum(SaldoAnt)as SaldoAnt,');
        SQL.add('sum(Entradas)as Entradas,sum(Saidas)as Saidas,sum(saldo) as saldo');
	      SQL.add('from((SELECT m.caixa as caixa_origem,');
        SQL.add('(select IF(SUM(credito) - SUM(debito) IS NULL,0,SUM(credito) - SUM(debito))  FROM mov m WHERE mov=''MD'' and ativo=1');
        SQL.Add('and dataCadastro<'''+convdt(DateToStr(txtDt1.Date))+''' and categoria<>''TRANSF.RECURSOS'')as SaldoAnt');
        SQL.add(',SUM(credito) AS Entradas,SUM(debito) AS Saidas');
        SQL.add(',SUM(credito) - SUM(debito) AS Saldo FROM mov m WHERE mov=''MD'' and ativo=1 and');
	      SQL.add('dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
	      SQL.add('and categoria<>''TRANSF.RECURSOS'' GROUP BY m.caixa)');

	      SQL.add('union all');

	    	SQL.add('(SELECT v.caixa as caixa_origem,');

        SQL.add('(select IF(SUM(total) IS NULL,0,SUM(total)) FROM vendas v inner join formapgto f on f.id_vendas=v.id WHERE f.forma=''DINHEIRO'' AND ');
        SQL.Add('v.ativo=1 	and dataCadastro<'''+convdt(DateToStr(txtDt1.Date))+''')as SaldoAnt');


        SQL.Add(',SUM(total) AS Entradas,0 AS Saidas,SUM(total) AS Saldo');
        SQL.add('FROM vendas v inner join formapgto f on f.id_vendas=v.id WHERE f.forma=''DINHEIRO'' AND  ');
	    	SQL.add('v.ativo=1 and v.evento=0	and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
	      SQL.add('GROUP BY v.caixa)');

	      SQL.add('union all');

	    	SQL.add('(SELECT origem as caixa_origem,');

        SQL.add('(select IF(SUM(credito) - SUM(debito) IS NULL,0,SUM(credito) - SUM(debito)) FROM mov m WHERE mov=''FM'' and ativo=1 and categoria<>''TRANSF.RECURSOS''');
        SQL.Add('and dataCadastro<'''+convdt(DateToStr(txtDt1.Date))+''')as SaldoAnt');

        SQl.Add(',SUM(credito) AS Entradas,SUM(debito) AS Saidas');
        SQL.add(',SUM(credito) - SUM(debito) AS Saldo FROM mov m');
        SQL.add('WHERE mov=''FM'' and ativo=1 and categoria<>''TRANSF.RECURSOS''');
		    SQL.add('and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
        SQL.add('GROUP BY origem)');

	      SQL.add('union all');

		    SQL.add('(SELECT caixa,');
        SQL.add('(select IF(SUM(valor) IS NULL,0,SUM(valor))   FROM pagamentos v WHERE forma=''DINHEIRO'' AND ativo=1');
        SQL.Add('and dataCadastro<'''+convdt(DateToStr(txtDt1.Date))+''')as SaldoAnt');

        SQL.add(',SUM(valor) AS Entradas,0 AS Saidas,SUM(valor) AS Saldo');
        SQL.add('FROM pagamentos v WHERE forma=''DINHEIRO'' AND ativo=1');
        SQL.add('and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
		    SQL.add('GROUP BY caixa)');
		    SQL.add(')as c group by caixa_origem');

        Open;
      end;

     {  with  relGeral7.qrRelGeral do
      begin
        close;
        sql.Clear;
        Sql.add('SELECT caixa,origem,SUM(credito) AS Entradas,SUM(debito) AS Saidas');
        Sql.add(',SUM(credito) - SUM(debito) AS Saldo');
        Sql.add('FROM mov m');
        Sql.add('WHERE ativo=1 and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''  and categoria<>''TRANSF.RECURSOS''');
        Sql.add('GROUP BY caixa,origem');
        Sql.add('union all');
        Sql.add('SELECT v.caixa,''VENDAS'',SUM(total) AS Entradas');
        Sql.add(',0 AS Saidas,');
        Sql.add('SUM(total) AS Saldo');
        Sql.add('FROM vendas v inner join formapgto f on f.id_vendas=v.id WHERE f.forma=''DINHEIRO'' AND  v.ativo=1 and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' GROUP BY caixa');
        Sql.add('union all');
        Sql.add('SELECT caixa,''RECEBIMENTO FIADO'',SUM(valor) AS Entradas');
        Sql.add(',0 AS Saidas,');
        Sql.add('SUM(valor) AS Saldo');
        Sql.add('FROM pagamentos v WHERE forma=''DINHEIRO'' AND ativo=1 and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' GROUP BY caixa');
        Open;
      end; }


      //SALDO anterior
      msql(qr,'select sum(credito)-sum(debito) as saldAntmov from mov where ativo=1 and dataCadastro<'''+convdt(DateToStr(txtDt1.Date))+'''  and categoria<>''TRANSF.RECURSOS''',0,1);
      saldAntMov:=qr.fieldbyname('saldAntmov').AsString;
      if saldAntMov='' then saldAntMov:='0';

      msql(qr,'select sum(v.total) as saldAntV from vendas v inner join formapgto f on v.id=f.id_vendas where f.forma=''DINHEIRO'' and v.evento=0 and v.ativo=1  and v.dataCadastro<'''+convdt(DateToStr(txtDt1.Date))+''' ',0,1);
      saldAntV:=qr.fieldbyname('saldAntV').AsString;
      if saldAntV='' then saldAntV:='0';

      msql(qr,'select sum(v.valor) as saldAntRF from pagamentos v where v.ativo=1 and v.forma=''DINHEIRO'' and v.dataCadastro<'''+convdt(DateToStr(txtDt1.Date))+''' ',0,1);
      saldoAntRF:=qr.fieldbyname('saldAntRF').AsString;
      if saldoAntRF='' then saldoAntRF:='0';

      ttAnt:=FormatFloat('0.00',StrToFloat(saldAntMov)+StrToFloat(saldAntV)+StrToFloat(saldoAntRF));

      relGeral7.qrSald.Caption:=ttAnt;

      //total
    //  relGeral7.lbsaldo.Caption:='Saldo Atual: '+FormatFloat('0.00',StrToFloat(ttAnt)+StrToFloat(ttC)-StrToFloat(ttD));


      relGeral7.qrData.Caption:=DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
      relGeral7.Preview;

    end
    else
    if(cbCaixa.Text<>'')and(cbOrig.Text='')then
    begin
      with   relGeral7.qrRelGeral do
      begin
        close;
        sql.Clear;
        Sql.add('SELECT caixa,origem,SUM(credito) AS Entradas,SUM(debito) AS Saidas');
        Sql.add(',SUM(credito) - SUM(debito) AS Saldo');
        Sql.add('FROM mov m');
        Sql.add('WHERE caixa='''+cbCaixa.Text+''' and ativo=1 and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''  and categoria<>''TRANSF.RECURSOS''');
        Sql.add('GROUP BY caixa,origem');
        Sql.add('union all');
        Sql.add('SELECT v.caixa,''VENDAS'',SUM(total) AS Entradas');
        Sql.add(',0 AS Saidas,');
        Sql.add('SUM(total) AS Saldo');
        Sql.add('FROM vendas v inner join formapgto f on f.id_vendas=v.id WHERE  v.caixa='''+cbCaixa.Text+''' and f.forma=''DINHEIRO'' AND  v.ativo=1 and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' GROUP BY caixa');
        Sql.add('union all');
        Sql.add('SELECT caixa,''RECEBIMENTO FIADO'',SUM(valor) AS Entradas');
        Sql.add(',0 AS Saidas,');
        Sql.add('SUM(valor) AS Saldo');
        Sql.add('FROM pagamentos v WHERE v.evento=0 and v.caixa='''+cbCaixa.Text+'''  and forma=''DINHEIRO'' AND ativo=1 and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' GROUP BY caixa');
        Open;
      end;
      //SALDO anterior
      msql(qr,'select sum(credito)-sum(debito) as saldAntmov from mov where caixa='''+cbCaixa.Text+''' and ativo=1 and dataCadastro<'''+convdt(DateToStr(txtDt1.Date))+'''  and categoria<>''TRANSF.RECURSOS''',0,1);
      saldAntMov:=qr.fieldbyname('saldAntmov').AsString;
      if saldAntMov='' then saldAntMov:='0';

      msql(qr,'select sum(v.total) as saldAntV from vendas v inner join formapgto f on v.id=f.id_vendas where v.evento=0 and v.caixa='''+cbCaixa.Text+''' and v.ativo=1 and v.dataCadastro<'''+convdt(DateToStr(txtDt1.Date))+''' ',0,1);
      saldAntV:=qr.fieldbyname('saldAntV').AsString;
      if saldAntV='' then saldAntV:='0';

      msql(qr,'select sum(v.valor) as saldAntRF from pagamentos v where v.caixa='''+cbCaixa.Text+''' and  v.ativo=1 and v.forma=''DINHEIRO'' and v.dataCadastro<'''+convdt(DateToStr(txtDt1.Date))+''' ',0,1);
      saldoAntRF:=qr.fieldbyname('saldAntRF').AsString;
      if saldoAntRF='' then saldoAntRF:='0';

      ttAnt:=FormatFloat('0.00',StrToFloat(saldAntMov)+StrToFloat(saldAntV)+StrToFloat(saldoAntRF));

      relGeral7.lbSaldoAnt.Caption:='Saldo Anterior: '+ttAnt;





      relGeral7.qrData.Caption:=DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
      relGeral7.Preview;

    end
    else
    if(cbCaixa.Text='')and(cbOrig.Text<>'')then
    begin
      with  relGeral7.qrRelGeral do
      begin
        close;
        sql.Clear;
        Sql.add('SELECT caixa,origem,SUM(credito) AS Entradas,SUM(debito) AS Saidas');
        Sql.add(',SUM(credito) - SUM(debito) AS Saldo');
        Sql.add('FROM mov m');
        Sql.add('WHERE origem='''+cbOrig.Text+''' and ativo=1 and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''  and categoria<>''TRANSF.RECURSOS''');
        Sql.add('GROUP BY caixa,origem');
        Open;
      end;
      //SALDO anterior
      msql(qr,'select sum(credito)-sum(debito) as saldAntmov from mov where origem='''+cbOrig.Text+''' and ativo=1 and dataCadastro<'''+convdt(DateToStr(txtDt1.Date))+'''  and categoria<>''TRANSF.RECURSOS''',0,1);
      saldAntMov:=qr.fieldbyname('saldAntmov').AsString;
      if saldAntMov='' then saldAntMov:='0';

      ttAnt:=FormatFloat('0.00',StrToFloat(saldAntMov));

      relGeral7.lbSaldoAnt.Caption:='Saldo Anterior: '+ttAnt;



      relGeral7.qrData.Caption:=DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
      relGeral7.Preview;

    end;
  end
  else


  if rbTransfProdutos.Checked then
  begin
    with relTProdutos.qrRelLucro do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select dataCadastro,hora,produto,login,CONCAT(e.caixaDe,'' PARA '', e.caixaPara) as caixa ');
      SQL.Add(',sum(quantidade) as valor from transfProduto e inner join usuario u on u.id=e.id_usuario where dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
      if(cbProdutos.Text<>'')then
      begin
        SQL.Add('and produto='''+cbProdutos.Text+'''' );
      end;
      sql.Add('group by dataCadastro,hora,produto');
      Open;
    end;
     relTProdutos.qrData.Caption:='Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
     relTProdutos.Preview;
  end
  else
  if rbPorcoes.Checked=true then
  begin
    with relporcoes.qrRelLucro do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select hora,dataCadastro,cv,numero,produto,situacao,horaBaixa,TIMEDIFF(horaBaixa,hora) as tempo from porcoes');
      if cbCaixa.Text<>'' then
      begin
        sql.Add('where caixa='''+cbCaixa.Text+''' and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
        relPorcoes.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
      end
      else
      begin
        sql.Add('where dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
        relPorcoes.qrCaixa.Caption:='Caixa: Todos';
      end;
      if cbProdutos.Text<>'' then
      begin
        sql.Add('and produto='''+cbProdutos.Text+'''');
      end;
      sql.Add(' order by numero desc');
      Open;
    end;
 // msql(qrCount,'select count(id)as id from porcoes where dataCadastro='''+data+''' and situacao=''PENDENTE''',0,1);
 // txtQtd.Text:=FormatFloat('00',StrToFloat(qrCount.fieldbyname('id').AsString));
    msql(qr,'select time_format( SEC_TO_TIME( avg( TIME_TO_SEC( TIMEDIFF(horaBaixa,hora) ) ) ),''%H:%i:%s'')  as id2 from porcoes where dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''',0,1);
    if qr.RecordCount > 0 then
    t:= qr.fieldbyname('id2').AsString;
    if t='' then t:='0';
 // Hora:=StrToTime(t);
     relPorcoes.qrData.Caption:='Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
     relPorcoes.qrMedia.Caption:=t;
     relPorcoes.Preview;
  end
  else
  if rbFiadoAberto.Checked = true then
  begin
    with relFiadoAberto.qrRelGeral do
    begin
      close;
      Sql.Clear;
      Sql.Add('select nome,(case when sum(total)> 0 then sum(total) else 0 end)as total,(case when sum(parcial)> 0 then sum(parcial) else 0 end)as parcial,(case when sum(devedor)> 0 then sum(devedor) else 0 end)as debito from vw_fiadoAberto');
      sql.add('where devedor>0 ');
      if cbCliente.Text<>'' then
      begin
        sql.add('and nome='''+cbCliente.Text+'''');
      end;
      Sql.Add('group by nome order by nome asc');
      Open;
     end;
     relFiadoAberto.qrCaixa.Caption:='';
     relFiadoAberto.Preview;
  end
  else


  if rbPgFiado.Checked = true then
  begin
    with relPagamentosCliente.qrRelGeral do
    begin
      close;
      Sql.Clear;
      SQL.Add('select v.idpg,v.id,v.dataCadastro,v.hora,v.caixa, u.login,c.nome,');
      SQL.Add('sum((case when v.forma=''DINHEIRO'' then v.valor else 0 end))as dinheiro,');
      SQL.Add('sum((case when v.forma=''CCREDITO'' then v.valor else 0 end))as ccredito,');
      SQL.Add('sum((case when v.forma=''CDEBITO'' then v.valor else 0 end))as cdebito,');
      SQL.Add('sum((case when v.forma=''DESCONTO'' then v.valor else 0 end))as desconto');
      SQL.Add('from pagamentos v ');
      sql.Add('left join cliente c on c.id=v.id_cliente ');
      SQL.Add('left join usuario u on u.id=v.id_usuario ');
      SQL.Add('where v.ativo=1  ');
      if cbCaixa.Text<>'' then
      begin
        Sql.add('and v.caixa='''+cbCaixa.Text+'''');
      end ;
      if cbCliente.Text<>'' then
      begin
        Sql.add('and  c.nome='''+cbCliente.Text+'''');
      end;
      sql.add('and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
      Sql.add('group by v.dataCadastro,v.hora,v.caixa, u.login,c.nome order by v.dataCadastro desc');
      Open;
     end;
     relPagamentosCliente.qrCaixa.Caption:='Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
     relPagamentosCliente.Preview;
  end
  else
  if rbGP.Checked= true then
  begin
    with relConsestoque2.qrRelGeral do
    begin
      close;
      Sql.Clear;
      Sql.add('SELECT e.produto,p.precoCompra,p.precoVenda,SUM(e.creditoQtd)-sum(e.debitoQtd) AS qtd,SUM(e.creditoPeso)-sum(e.debitoPeso) AS peso,');
      Sql.Add('IF((SUM(e.creditoPeso)-sum(e.debitoPeso)) > 0 ,p.precoCompra * (SUM(e.creditoPeso)-sum(e.debitoPeso)),p.precoCompra * (SUM(e.creditoQtd)-sum(e.debitoQtd)))as ttCompra,');
      Sql.Add('IF((SUM(e.creditoPeso)-sum(e.debitoPeso)) > 0 ,p.precoVenda * (SUM(e.creditoPeso)-sum(e.debitoPeso)),p.precoVenda * (SUM(e.creditoQtd)-sum(e.debitoQtd)))as ttVenda,');
      Sql.Add('IF((SUM(e.creditoPeso)-sum(e.debitoPeso)) > 0 ,p.precoVenda * (SUM(e.creditoPeso)-sum(e.debitoPeso)),p.precoVenda * (SUM(e.creditoQtd)-sum(e.debitoQtd)))-');
      Sql.Add('IF((SUM(e.creditoPeso)-sum(e.debitoPeso)) > 0 ,p.precoCompra * (SUM(e.creditoPeso)-sum(e.debitoPeso)),p.precoCompra * (SUM(e.creditoQtd)-sum(e.debitoQtd)))as total');
      Sql.add('from produto_caixa pc inner join produto p on p.id=pc.id_produto RIGHT join controleEstoque e on p.descricao=e.produto ');
      if(cbCaixa.Text<>'')then
      begin
        sql.Add('where pc.caixa='''+cbCaixa.Text+''' and pc.caixa is not null and e.caixa = pc.caixa');
        relConsestoque2.qrCaixa.Caption:='Caixa: '+cbcaixa.Text;
      end
      else
      begin
        relConsestoque2.qrCaixa.Caption:='Caixa: TODOS';
        sql.Add('where pc.caixa in (select nome from caixas where ativo = 1) and e.caixa = pc.caixa ');
        //sql.Add('where pc.caixa in (''MATRIZ'',''FILIAL'',''FILIAL 2'',''MATRIZ 2'',''ZE DELIVERY'') and e.caixa = pc.caixa ');
      end;
      sql.Add('group by e.produto,p.precoCompra,p.precoVenda order by e.produto asc');
      Open;
    end;

    relConsEstoque2.QRLabel20.Caption:='Relatório de Geral de Produtos';
    relConsestoque2.Preview;
  end
  else
  if rbInc.Checked=true then
  begin
    with relConsestoque2.qrRelGeral do
    begin
      close;
      Sql.Clear;
      Sql.add('SELECT e.produto,p.precoCompra,p.precoVenda,SUM(e.creditoQtd)-sum(e.debitoQtd) AS qtd,SUM(e.creditoPeso)-sum(e.debitoPeso) AS peso,');
      Sql.Add('IF((SUM(e.creditoPeso)-sum(e.debitoPeso)) > 0 ,p.precoCompra * (SUM(e.creditoPeso)-sum(e.debitoPeso)),p.precoCompra * (SUM(e.creditoQtd)-sum(e.debitoQtd)))as ttCompra,');
      Sql.Add('IF((SUM(e.creditoPeso)-sum(e.debitoPeso)) > 0 ,p.precoVenda * (SUM(e.creditoPeso)-sum(e.debitoPeso)),p.precoVenda * (SUM(e.creditoQtd)-sum(e.debitoQtd)))as ttVenda,');
      Sql.Add('IF((SUM(e.creditoPeso)-sum(e.debitoPeso)) > 0 ,p.precoVenda * (SUM(e.creditoPeso)-sum(e.debitoPeso)),p.precoVenda * (SUM(e.creditoQtd)-sum(e.debitoQtd)))-');
      Sql.Add('IF((SUM(e.creditoPeso)-sum(e.debitoPeso)) > 0 ,p.precoCompra * (SUM(e.creditoPeso)-sum(e.debitoPeso)),p.precoCompra * (SUM(e.creditoQtd)-sum(e.debitoQtd)))as total');
      Sql.add('from controleEstoque e left join produto p on p.descricao=e.produto');
     if(cbCaixa.Text<>'')then
      begin
        sql.Add('where e.ativo=1 and caixa='''+cbCaixa.Text+''' and e.descricao=''INCLUIR PRODUTO''');
        relConsestoque2.qrCaixa.Caption:='Caixa: '+cbCaixa.Text+'      Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
      end
      else
      begin
        sql.Add('where e.ativo=1 and e.descricao=''INCLUIR PRODUTO''');
        relConsestoque2.qrCaixa.Caption:='Caixa: TODOS      Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
      end;
      if(cbProdutos.Text<>'')then
      begin
        sql.Add('and produto='''+cbProdutos.Text+'''');
      end;
      sql.Add(' and e.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and e.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''  group by e.produto,p.precoCompra,p.precoVenda order by e.dataCadastro desc,e.produto asc');

      Open;
        end;
  relConsEstoque2.QRLabel20.Caption:='Relatório de Geral de Produtos Incluídos';
  relConsestoque2.Preview;
  end
  else
  if rbBaixa.Checked=true then
  begin
       with relConsEstoque5.qrRelGeral do
      begin
        close;
        Sql.Clear;
        sql.add('SELECT e.hora,e.obs,e.dataCadastro,e.caixa,e.descricao,');
        sql.add('e.produto,SUM(e.creditoQtd - e.debitoQtd)as qtd');
        sql.add(',p.precoVenda,sum((e.creditoQtd - e.debitoQtd)  * p.precoVenda)  as total,u.login');
        sql.add('FROM controleEstoque e left join produto p on p.descricao=e.produto left join usuario u on u.id=e.id_usuario left join parametros pa on e.descricao=pa.descricao');
        if(cbCaixa.Text<>'')then
        begin
          sql.Add('where e.ativo=1 and pa.cd=''D'' and e.caixa='''+cbCaixa.Text+''' and pa.tipo=''CBE''');
          relConsEstoque5.qrCaixa.Caption:='Caixa: '+cbCaixa.Text+'     Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
        end
        else
        begin
          sql.Add('where e.ativo=1 and pa.cd=''D'' and pa.tipo=''CBE''');
           relConsEstoque5.qrCaixa.Caption:='    Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
        end;
        if cbTipo.Text<>'' then
        begin
          sql.Add('and  pa.cd='''+cbTipo.Text+'''');
        end;
        if(cbProdutos.Text<>'')then
        begin
          sql.Add('and e.produto='''+cbProdutos.Text+'''');
        end;

        if(cbCateg.Text<>'')then
        begin
          sql.Add('and e.descricao='''+cbCateg.Text+'''');
        end;
        sql.Add(' and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
        sql.Add('group by e.hora,e.obs,e.dataCadastro,e.caixa,e.descricao,e.produto,p.precoVenda,u.login');
        sql.Add(' order by e.dataCadastro desc');
        Open;
      end;

      //somar qtd, total Baixa credito
      { with qrBaixa do
      begin
        close;
        Sql.Clear;
        sql.add('SELECT count(e.creditoQtd) as qtd');
        sql.add(',sum(e.creditoQtd  * p.precoVenda) as total');
        sql.add('FROM controleEstoque e left join produto p on p.descricao=e.produto left join usuario u on u.id=e.id_usuario left join parametros pa on e.descricao=pa.descricao');
        if(cbCaixa.Text<>'')then
        begin
          sql.Add('where e.ativo=1 and pa.cd=''D''  and e.caixa='''+cbCaixa.Text+''' and pa.tipo=''CBE''');
        end
        else
        begin
          sql.Add('where e.ativo=1 and pa.cd=''D'' and pa.tipo=''CBE''');
        end;
        sql.Add('and  pa.cd=''C''');
        if(cbProdutos.Text<>'')then
        begin
          sql.Add('and e.produto='''+cbProdutos.Text+'''');
        end;
        if(cbCateg.Text<>'')then
        begin
          sql.Add('and e.descricao='''+cbCateg.Text+'''');
        end;
        sql.Add(' and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
        Open;
      end; }
     // relBaixaV.qtdC.Caption:='Quantidade total de crédito :'+qrBaixa.fieldbyname('qtd').AsString;
     // relBaixaV.qtdC.Caption:='Valor total de crédito :'+qrBaixa.fieldbyname('total').AsString;
      relConsEstoque5.Preview;

  end
  else
  if rbMovEst.Checked=true then
  begin
    if cbCateg.Text='ESTORNO DE VENDAS' then
    begin
      with relConsestoqueEst.qrRelGeral do
      begin
        close;
        Sql.Clear;
        sql.add('SELECT e.obs,e.hora,e.dataCadastro,e.caixa,e.descricao,e.produto, e.creditoQtd - e.debitoQtd as qtd,u.login');
        sql.add('FROM controleEstoque e inner join usuario u on u.id=e.id_usuario');
        if(cbCaixa.Text<>'')then
        begin
          sql.Add('where e.ativo=1 and e.caixa='''+cbCaixa.Text+'''');
          relConsestoqueEst.qrCaixa.Caption:='Caixa: '+cbCaixa.Text+'     Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
        end
        else
        begin
          sql.Add('where e.ativo=1');
           relConsestoqueEst.qrCaixa.Caption:='    Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
        end;
        if(cbCateg.Text<>'')then
        begin
          sql.Add('and e.descricao='''+cbCateg.Text+'''');
        end;
        if(cbProdutos.Text<>'')then
        begin
          sql.Add('and e.produto='''+cbProdutos.Text+'''');
          msql(qr,'select sum(creditoqtd)-sum(debitoqtd)as t from controleestoque where produto='''+cbProdutos.Text+''' and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''',0,1);
          relConsestoqueEst.qtd.Enabled:=true;
          relConsestoqueEst.qtd.Caption:='Quantidade total de produto: '+qr.fieldbyname('t').AsString;
        end
        else
        begin
          relConsestoqueEst.qtd.Enabled:=false;
        end;
        sql.Add(' and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
        Open;
      end;
      relConsestoqueEst.Preview;



    end
    else
    begin


    with relConsestoque.qrRelGeral do
    begin
      close;
      Sql.Clear;
      sql.add('SELECT e.hora,e.dataCadastro,e.caixa,e.descricao,e.produto, e.creditoQtd - e.debitoQtd as qtd,u.login');
      sql.add('FROM controleEstoque e inner join usuario u on u.id=e.id_usuario');
      if(cbCaixa.Text<>'')then
      begin
        sql.Add('where e.ativo=1 and e.caixa='''+cbCaixa.Text+'''');
        relConsestoque.qrCaixa.Caption:='Caixa: '+cbCaixa.Text+'     Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
      end
      else
      begin
        sql.Add('where e.ativo=1');
         relConsestoque.qrCaixa.Caption:='    Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
      end;
      if(cbCateg.Text<>'')then
      begin
        sql.Add('and e.descricao='''+cbCateg.Text+'''');
      end;
      if(cbProdutos.Text<>'')then
      begin
        sql.Add('and e.produto='''+cbProdutos.Text+'''');
        msql(qr,'select sum(creditoqtd)-sum(debitoqtd)as t from controleestoque where produto='''+cbProdutos.Text+''' and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''',0,1);
        relConsestoque.qtd.Enabled:=true;
        relConsestoque.qtd.Caption:='Quantidade total de produto: '+qr.fieldbyname('t').AsString;
      end
      else
      begin
        relConsestoque.qtd.Enabled:=false;
      end;
      sql.Add(' and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
      Open;
    end;
    relConsestoque.Preview;
    end;
  end
  else
  if rbTransfRecurso.Checked=true then
  begin
    if cbTipo.Text='' then
    begin
      ShowMessage('Tipo é Obrigatório');
      goto x;
    end;
    with  relTransfRecurso.qrRelGeral do
    begin
      Close;
      SQL.Clear;
      if cbTipo.Text='C' then
      begin
        SQL.Add('select m.dataCadastro,m.hora,m.descricao,u.login as usuario,sum(m.credito)as valor from mov m inner join usuario u on m.id_usuario=u.id');
      end;
      if cbTipo.Text='D' then
      begin
        SQL.Add('select m.dataCadastro,m.hora,m.descricao,u.login as usuario,sum(m.debito)as valor from mov m inner join usuario u on m.id_usuario=u.id');
      end;
      if(cbCaixa.Text<>'')then
      begin
        sql.Add('where m.ativo=1 and m.caixa='''+cbCaixa.Text+'''');
        relTransfRecurso.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
      end
      else
      begin
        sql.Add('where m.ativo=1');
        relTransfRecurso.qrCaixa.Caption:='Caixa: Todos';
      end;
      if(cbTipo.Text='C')then
      begin
        sql.Add('and cd=''C''');
        relTransfRecurso.QRLabel7.Caption:='Relatório de Transferência de Recursos - Receitas';
      end;
      if(cbTipo.Text='D')then
      begin
        sql.Add('and cd=''D''');
        relTransfRecurso.QRLabel7.Caption:='Relatório de Transferência de Recursos - Despesas';
      end;
      SQL.Add('and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and categoria=''TRANSF.RECURSOS'' group by  dataCadastro,hora,descricao,usuario order by datacadastro,hora asc');
      Open;
    end;
     relTransfRecurso.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
     relTransfRecurso.Preview;
  end
  else
  if rbBaixa.Checked=true  then
  begin
   with relConsestoque.qrRelGeral do
    begin
      close;
      Sql.Clear;
      sql.add('SELECT obs,hora,dataCadastro,caixa,descricao, produto, creditoQtd as credito, debitoQtd as debito,  saldo');
      sql.add('FROM (SELECT obs,hora,dataCadastro,caixa,descricao,produto,creditoQtd,debitoQtd,@debito_credito := cd AS tipo,');
      sql.add('@saldo := IF(@debito_credito = 1, @saldo + creditoQtd, @saldo - debitoQtd) AS saldo');
      sql.add('FROM controleEstoque , (SELECT @debito_credito := 0, @saldo := 0) as vars');
      if(cbCaixa.Text<>'')then
      begin
        sql.Add('where ativo=1 and caixa='''+cbCaixa.Text+''' and descricao in(''FALTA DE ESTOQUE'',''AVARIA'',''SOBRA DE ESTOQUE'',''CONS. PROPRIO'')');
      end
      else
      begin
        sql.Add('where ativo=1 and  descricao in(''FALTA DE ESTOQUE'',''AVARIA'',''SOBRA DE ESTOQUE'',''CONS. PROPRIO'')');
      end;
      if(cbCateg.Text<>'')then
      begin
        sql.Add('and descricao='''+cbCateg.Text+'''');
      end;
      if(cbProdutos.Text<>'')then
      begin
        sql.Add('and produto='''+cbProdutos.Text+'''');
      end;
      sql.Add(' and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''     ORDER BY dataCadastro,descricao,produto) AS extrato');

      sql.add('union all');
      sql.Add('SELECT null,null,null,null, null, null, null,null, @saldo');
      Open;
    end;
    if(cbCaixa.Text<>'')then
    begin
        relConsestoque.qrCaixa.Caption:='Caixa: '+cbCaixa.Text+'     Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
    end
    else
    begin
      relConsestoque.qrCaixa.Caption:='    Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
    end;
    relConsestoque.Preview;
  end
  else
  if rbVDesc.Checked=true then
  begin
    with relLucro.qrRelLucro do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto)) AS desconto,');
      SQL.Add('r.produto,r.precoCompra as precoCompra,r.precoVenda as precoVenda,');
      SQL.Add('SUM(r.peso) as peso,SUM(r.quantidade) as quantidade,');
      SQL.Add('sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra))as ttcp');
      SQL.Add(',sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda))as ttvd,');
      SQL.Add('sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda))');
      SQL.Add('- sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto))');
      SQL.Add('- sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra))as lucro,');
      SQL.Add('((r.precoVenda - r.precoCompra)/r.precoCompra)*100 as marg');
      SQL.Add('from itens_vendas r inner join vendas v on r.id_vendas=v.id');
      Sql.add('inner join produto p on r.produto=p.descricao inner join categoria c on c.id=p.id_categoria');
      if(cbCaixa.Text<>'')then
      begin
        sql.Add('where v.caixa='''+cbCaixa.Text+''' and v.ativo=1 and r.desconto>0');
        relLucro.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
      end
      else
      begin
        sql.Add('where  v.ativo=1 and r.desconto>0');
        relLucro.qrCaixa.Caption:='Caixa: TODOS';
      end;
      if(cbProdutos.Text<>'')then
      begin
        sql.Add('and r.produto='''+cbProdutos.Text+'''');
      end;
      if(cbCateg.Text<>'')then
      begin
        sql.Add('and c.descricao='''+cbCateg.Text+'''');
      end;
      sql.add('and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
      SQL.Add('group by r.produto order by v.dataCadastro desc ');
      Open;
      with qrM do
      begin
        Close;
        SQL.Clear;
        SQL.Add('select sum(((r.precoVenda - r.precoCompra)/r.precoCompra)*100) / count(r.id) as marg from itens_vendas r inner join vendas v on r.id_vendas=v.id');
      if(cbCaixa.Text<>'')then
      begin
        sql.Add('where v.caixa='''+cbCaixa.Text+''' and v.ativo=1 and r.desconto>0');
      end
      else
      begin
        sql.Add('where  v.ativo=1 and r.desconto>0');
      end;
      if(cbProdutos.Text<>'')then
      begin
        sql.Add('and r.produto='''+cbProdutos.Text+'''');
      end;
      if(cbCateg.Text<>'')then
      begin
        sql.Add('and c.descricao='''+cbCateg.Text+'''');
      end;
      sql.add('and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
      Open;
    end;
    marg:=qrM.fieldbyname('marg').asstring;
    if marg='' then begin marg:='0'; end;
    relLucro.media.caption:='Média Margem '+FormatFloat('0.00',StrToFloat(marg))+'%';relLucro.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
    relLucro.QRLabel7.Caption:='Relatório de Itens das Vendas com Desconto/ Lucro Diário';
    relLucro.Preview;
    end;
  end
  else
  if rbVendasDesconto.Checked=true then
  begin
    with relVendasDesconto.qrRelGeral do
    begin
      close;
      Sql.Clear;
      SQL.Add('select v.dataCadastro,v.total,c.nome,');
      SQL.Add('sum((case when f.forma=''DINHEIRO'' then f.valor else 0 end))as dinheiro,');
      SQL.Add('sum((case when f.forma=''CCREDITO'' then f.valor else 0 end))as ccredito,');
      SQL.Add('sum((case when f.forma=''CDEBITO'' then f.valor else 0 end))as cdebito,');
      SQL.Add('sum((case when f.forma=''DESCONTO'' then f.valor else 0 end))as desconto,');
      SQL.Add('sum((case when f.forma=''FIADO'' then f.valor else 0 end))as fiado');
      SQL.Add('from vendas v left join cliente c on c.id=v.id_cliente inner join formapgto f on f.id_vendas=v.id ');
      if(cbCaixa.Text<>'')then
      begin
        sql.Add('where v.ativo=1 and v.caixa='''+cbCaixa.Text+'''');
      end
      else
      begin
        sql.Add('where v.ativo=1');
      end;
      if(cbCliente.Text<>'')then
      begin
        sql.Add('and c.nome='''+cbCliente.Text+'''');
      end;
      sql.Add('and v.tevedesconto>0  AND v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' group by v.dataCadastro,v.total,c.nome order by v.dataCadastro desc');
      Open;
    end;
    with qrM do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select sum(i.desconto * i.quantidade) as desco from itens_vendas i inner join vendas v on i.id_vendas=v.id');
      if(cbCaixa.Text<>'')then
      begin
        sql.Add('where v.ativo=1 and v.caixa='''+cbCaixa.Text+'''');
        relVendasDesconto.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
      end
      else
      begin
        sql.Add('where v.ativo=1');
        relVendasDesconto.qrCaixa.Caption:='Caixa: Todos';
      end;
      SQL.Add('and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''  ');
      Open;
    end;
    ttItens:=qrM.fieldbyname('desco').AsString;
    if ttItens='' then ttItens:='0';
    relVendasDesconto.QRLabel14.Caption:=FormatFloat('0.00',StrToFloat(ttItens));
    with qr do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select sum(f.valor) as itens from formapgto f inner join vendas v on f.id_vendas=v.id ');
      if(cbCaixa.Text<>'')then
      begin
        sql.Add('where v.ativo=1 and v.caixa='''+cbCaixa.Text+'''');
      end
      else
      begin
        sql.Add('where v.ativo=1');
      end;
      SQL.Add('and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and f.forma=''DESCONTO''  ');
      Open;
    end;
    ttVDesc:=qr.fieldbyname('itens').AsString;
    if ttVDesc='' then ttVDesc:='0';
    relVendasDesconto.QRLabel15.Caption:=FormatFloat('0.00',StrToFloat(ttVDesc));
    relVendasDesconto.lbTotal.Caption:=FormatFloat('0.00',StrToFloat(ttVDesc)+StrToFloat(ttItens));
    relVendasDesconto.Preview;
  end
  else
   if rbEvento.Checked=true then
   begin
     with relParceria.qrRelGeral do
     begin
       Close;
       SQL.Clear;
       SQL.Add('(select dataCadastro,categoria,descricao,debito from mov where evento=1 and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''')');
       SQL.Add('union');
       SQL.Add('(select v.dataCadastro,''CONSUMO EVENTO'',i.produto');
       SQL.Add(',IF(i.peso > 0 ,i.peso * i.precoVenda,i.quantidade * i.precoVenda)');
       Sql.Add('-IF(i.peso > 0 ,i.peso * i.desconto,i.quantidade * i.desconto)');
       Sql.Add('from itens_vendas i inner join vendas v on i.id_vendas=v.id where v.evento=''1'' and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''') order by dataCadastro asc');
       Open;
     end;
     //total Geral Vendas Produtos
     with qr do
     begin
       Close;
       SQL.Clear;
       SQL.Add('select sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda))as t from itens_vendas r inner join vendas v on r.id_vendas=v.id');
       SQL.Add('inner join produto p on r.produto=p.descricao inner join categoria c on c.descricao<>''PULSEIRAS''');
       SQL.Add('where v.ativo=1 and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
       Open;
     end;

     ttGeralVP:=qr.fieldbyname('t').AsString;
     if ttGeralVP='' then ttGeralVP:='0';
     relParceria.ttGeralVendasProdutos.Caption:='Total Geral de Vendas - Produtos: R$ '+FormatFloat('0.00',StrToFloat(ttGeralVP));

     //Total Geral Vendas Pulseiras
     with qr do
     begin
       Close;
       SQL.Clear;
       SQL.Add('select sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda))as t from itens_vendas r inner join vendas v on r.id_vendas=v.id');
       SQL.Add('inner join produto p on r.produto=p.descricao inner join categoria c on c.descricao=''PULSEIRAS''');
       SQL.Add('where v.ativo=1 and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
       Open;
     end;

     ttGeralVPul:=qr.fieldbyname('t').AsString;
     if ttGeralVPul='' then ttGeralVPul:='0';
     relParceria.ttGeralVendasPulseiras.Caption:='Total Geral de Vendas - Pulseiras: R$ '+FormatFloat('0.00',StrToFloat(ttGeralVPul));

     //Total Geral Compras Produtos
     with qr do
     begin
       Close;
       SQL.Clear;
       SQL.Add('select sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra))as t from itens_vendas r inner join vendas v on r.id_vendas=v.id');
       SQL.Add('inner join produto p on r.produto=p.descricao inner join categoria c on c.descricao<>''PULSEIRAS''');
       SQL.Add('where v.ativo=1 and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
       Open;
     end;

     ttGeralCompraP:=qr.fieldbyname('t').AsString;
     if ttGeralCompraP='' then ttGeralCompraP:='0';
     relParceria.ttGeralComprasProdutos.Caption:='Total Geral de Compras - Produtos: R$ '+FormatFloat('0.00',StrToFloat(ttGeralCompraP));

     //Total Geral Compras Pulseiras
     with qr do
     begin
       Close;
       SQL.Clear;
       SQL.Add('select sum(r.quantidade * 1)as t from itens_vendas r inner join vendas v on r.id_vendas=v.id');
       SQL.Add('inner join produto p on r.produto=p.descricao inner join categoria c on c.descricao=''PULSEIRAS''');
       SQL.Add('where v.ativo=1 and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
       Open;
     end;

     ttGeralCompraPul:=qr.fieldbyname('t').AsString;
     if ttGeralCompraPul='' then ttGeralCompraPul:='0';
     relParceria.ttGeralComprasPulseiras.Caption:='Total Geral de Compras - Pulseiras: R$ '+FormatFloat('0.00',StrToFloat(ttGeralCompraPul));

     with qr do
     begin
       Close;
       SQL.Clear;
       SQL.Add('(select debito as t from mov where evento=1 and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''')');
       SQL.Add('union');
       SQL.Add('(select ');
       SQL.Add('IF(i.peso > 0 ,i.peso * i.precoVenda,i.quantidade * i.precoVenda)');
       Sql.Add('-IF(i.peso > 0 ,i.peso * i.desconto,i.quantidade * i.desconto)as t');
       Sql.Add('from itens_vendas i inner join vendas v on i.id_vendas=v.id where v.evento=''1'' and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''')');
       Open;
     end;
     ttDespesasEvento:=qr.fieldbyname('t').AsString;
     if ttDespesasEvento='' then ttDespesasEvento:='0';
     relParceria.ttGeralDespesasEvento.Caption:='Total Geral de Despesas do Evento: R$ '+FormatFloat('0.00',StrToFloat(ttDespesasEvento));

     liquido:=FormatFloat('0.00',(StrToFloat(ttGeralVP)+StrToFloat(ttGeralVPul))-(StrToFloat(ttGeralCompraP)+StrToFloat(ttGeralCompraPul)+StrToFloat(ttDespesasEvento)));
     relParceria.liquido.Caption:='Total Líquido: R$ '+liquido;
     relParceria.periodo.Caption:='Período: '+DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
     relParceria.preview;
   end
    else
   if rbLucro.Checked=true then
   begin
      with relLucro.qrRelLucro do
      begin
        Close;
        SQL.Clear;
        SQL.Add('SELECT produto,precoCompra,precoVenda,SUM(desconto) AS desconto,SUM(peso) AS peso,sum(quantidade)AS quantidade,');
        SQL.Add('SUM(ttcp)AS ttcp,SUM(ttvd)AS ttvd,SUM(lucro)AS lucro,SUM(marg)AS marg  FROM(');
        SQL.Add('select sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto)) AS desconto,');
        SQL.Add('LEFT(r.produto,30)as produto,r.precoCompra as precoCompra,r.precoVenda as precoVenda,');
        SQL.Add('SUM(r.peso) as peso,SUM(r.quantidade) as quantidade,');
        SQL.Add('sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra))as ttcp');
        SQL.Add(',sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda))');
        Sql.Add('-sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto)) as ttvd,');
        SQL.Add('sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda))');
        SQL.Add('- sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto))');
        SQL.Add('- sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra))as lucro,');

        SQL.Add(' (sum(IF(r.peso > 0 ,r.peso * r.precoVenda - r.desconto,r.quantidade * r.precoVenda -r.desconto)) ');
        Sql.Add('- sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra))) /');
        SQL.Add(' (sum(IF(r.peso > 0 ,r.peso * r.precoVenda - r.desconto,r.quantidade * r.precoVenda -r.desconto))) *100 as marg ');


        SQL.Add('from itens_vendas r left join vendas v on v.id= r.id_vendas');
        Sql.add('left join produto p on r.produto=p.descricao left join categoria c on c.id=p.id_categoria');
        if(cbCaixa.Text<>'')then
        begin
          sql.add('where v.caixa='''+cbCaixa.Text+''' and  v.ativo=1');
           relLucro.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
        end
        else
        begin
           sql.add('where r.ativo=1');
           relLucro.qrCaixa.Caption:='Caixa: TODOS';
        end;
        if(cbProdutos.Text<>'')then
        begin
          sql.add('and r.produto='''+cbProdutos.Text+'''');
        end;
       if(cbCateg.Text<>'')then
        begin
          sql.add('and c.descricao='''+cbCateg.Text+'''');
        end;

        sql.add('and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
        SQL.Add('group by r.produto,r.precoVenda,r.precoCompra)	AS a GROUP BY a.produto');
        Open;
      end;
        with qrM do
        begin
          Close;
          SQL.Clear;
          SQL.Add('select ((sum( (r.precoVenda - r.desconto) - r.precoCompra))/r.precoVenda *100) / count(r.id) as marg from itens_vendas');
          SQL.Add('r inner join vendas v on r.id_vendas=v.id');
          Sql.Add('inner join produto p on r.produto=p.descricao inner join categoria c on c.id=p.id_categoria');
          if(cbCaixa.Text<>'')then
          begin
            sql.add('where v.caixa='''+cbCaixa.Text+''' and v.ativo=1');
          end
          else
          begin
             sql.add('where v.ativo=1');
          end;
          if(cbProdutos.Text<>'')then
          begin
            sql.add('and r.produto='''+cbProdutos.Text+'''');
          end;
          if(cbCateg.Text<>'')then
          begin
            sql.add('and c.descricao='''+cbCateg.Text+'''');
          end;
          Open;
        end;


        relLucro.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);

        relLucro.QRLabel7.Caption:='Relatório de Vendas / Margem Diário';
        msql(qr,'select login from usuario where id='''+idUsuario+'''',0,1);
        login:= qr.FieldByName('login').AsString;
        if login <> 'LUIS' then
        begin
          relLucro.luc.Caption:='';
          relLucro.luc1.Expression:='';
          relLucro.tc.Caption:='';
          relLucro.tc1.Expression:='';
          relLucro.tv.Caption:='';
          relLucro.tv1.Expression:='';
          relLucro.td.Caption:='';
          relLucro.td1.Expression:='';
          relLucro.media.caption:='';
        end
        else
        begin
          relLucro.luc.Caption:='Lucro';
          relLucro.luc1.Expression:='sum(qrRelLucro.lucro)';
          relLucro.tc.Caption:='Total da Compra';
          relLucro.tc1.Expression:='sum(qrRelLucro.ttcp)';
          relLucro.tv.Caption:='Total da Venda';
          relLucro.tv1.Expression:='sum(qrRelLucro.ttvd)';
          relLucro.td.Caption:='Total do Desconto';
          relLucro.td1.Expression:='sum(qrRelLucro.desconto)';
          marg:=qrM.fieldbyname('marg').asstring;
          if marg='' then begin marg:='0'; end;
          relLucro.media.caption:='Média Margem '+FormatFloat('0.00',StrToFloat(marg))+'%';
        end;

        relLucro.Preview;

   end
   else
   if rbLucroHora.Checked=true then
   begin
      with relLucro.qrRelLucro do
      begin
        Close;
        SQL.Clear;
        SQL.Add('SELECT produto,precoCompra,precoVenda,SUM(peso) AS peso,sum(desconto)AS desconto,sum(quantidade)AS quantidade,');
        SQL.Add('SUM(ttcp)AS ttcp,SUM(ttvd)AS ttvd,SUM(lucro)AS lucro,SUM(marg)AS marg  FROM(');
        SQL.Add('select sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto)) AS desconto,');
        SQL.Add('r.produto,r.precoCompra as precoCompra,r.precoVenda as precoVenda,');
        SQL.Add('SUM(r.peso) as peso,SUM(r.quantidade) as quantidade,');
        SQL.Add('sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra))as ttcp');
        SQL.Add(',sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda))');
        Sql.Add('-sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto)) as ttvd,');
        SQL.Add('sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda))');
        SQL.Add('- sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto))');
        SQL.Add('- sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra))as lucro,');

        SQL.Add(' (sum(IF(r.peso > 0 ,r.peso * r.precoVenda - r.desconto,r.quantidade * r.precoVenda -r.desconto)) ');
        Sql.Add('- sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra))) /');
        SQL.Add(' (sum(IF(r.peso > 0 ,r.peso * r.precoVenda - r.desconto,r.quantidade * r.precoVenda -r.desconto))) *100 as marg ');


        SQL.Add('from itens_vendas r inner join vendas v on r.id_vendas=v.id and v.evento=0');
        Sql.add('inner join produto p on r.produto=p.descricao inner join categoria c on c.id=p.id_categoria');
        if(cbCaixa.Text<>'')then
        begin
          sql.add('where v.caixa='''+cbCaixa.Text+''' and v.ativo=1');
           relLucro.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
        end
        else
        begin
           sql.add('where v.ativo=1');
           relLucro.qrCaixa.Caption:='Caixa: TODOS';
        end;
        if(cbProdutos.Text<>'')then
        begin
          sql.add('and r.produto='''+cbProdutos.Text+'''');
        end;
        if(cbCateg.Text<>'')then
        begin
          sql.add('and c.descricao='''+cbCateg.Text+'''');
        end;

        sql.add('and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
        sql.add('and v.hora>='''+TimeToStr(h1.Time)+''' and v.hora<='''+TimeToStr(h2.Time)+'''');
        SQL.Add('group by r.produto,r.precoVenda,r.precoCompra)	AS a GROUP BY a.produto');
        Open;
      end;
        with qrM do
        begin
          Close;
          SQL.Clear;
          SQL.Add('select ((sum( (r.precoVenda - r.desconto) - r.precoCompra))/r.precoVenda *100) / count(r.id) as marg from itens_vendas');
          SQL.Add('r inner join vendas v on r.id_vendas=v.id');
          Sql.Add('inner join produto p on r.produto=p.descricao inner join categoria c on c.id=p.id_categoria');
          if(cbCaixa.Text<>'')then
          begin
            sql.add('where v.caixa='''+cbCaixa.Text+''' and v.ativo=1');
          end
          else
          begin
             sql.add('where v.ativo=1');
          end;
          if(cbProdutos.Text<>'')then
          begin
            sql.add('and r.produto='''+cbProdutos.Text+'''');
          end;
          if(cbCateg.Text<>'')then
          begin
            sql.add('and c.descricao='''+cbCateg.Text+'''');
          end;
          Open;
        end;

        marg:=qrM.fieldbyname('marg').asstring;
        if marg='' then begin marg:='0'; end;
        relLucro.media.caption:='Média Margem '+FormatFloat('0.00',StrToFloat(marg))+'%';
        relLucro.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
        msql(qr,'select login from usuario where id='''+idUsuario+'''',0,1);
        login:= qr.FieldByName('login').AsString;
        if login <> 'LUIS' then
        begin
          relLucro.luc.Caption:='';
          relLucro.luc1.Expression:='';
          relLucro.tc.Caption:='';
          relLucro.tc1.Expression:='';
          relLucro.tv.Caption:='';
          relLucro.tv1.Expression:='';
          relLucro.td.Caption:='';
          relLucro.td1.Expression:='';
          relLucro.media.caption:='';
        end
        else
        begin
          relLucro.luc.Caption:='Lucro';
          relLucro.luc1.Expression:='sum(qrRelLucro.lucro)';
          relLucro.tc.Caption:='Total da Compra';
          relLucro.tc1.Expression:='sum(qrRelLucro.ttcp)';
          relLucro.tv.Caption:='Total da Venda';
          relLucro.tv1.Expression:='sum(qrRelLucro.ttvd)';
          relLucro.td.Caption:='Total do Desconto';
          relLucro.td1.Expression:='sum(qrRelLucro.desconto)';
          marg:=qrM.fieldbyname('marg').asstring;
          if marg='' then begin marg:='0'; end;
          relLucro.media.caption:='Média Margem '+FormatFloat('0.00',StrToFloat(marg))+'%';
        end;
        relLucro.QRLabel7.Caption:='Relatório de Vendas / Margem Diário';
        relLucro.Preview;

   end
   else
   if (rbMDFM.Checked=true) then
   begin
     relmd.QRGroup1.enabled := true;
     with relmd.qrRelGeral do
     begin
       Close;
       SQL.Clear;
       sql.add('SELECT dataCadastro,descricao,origem,categoria,credito,debito,saldo');
       sql.add('FROM (SELECT dataCadastro,descricao,origem,categoria,credito,debito, @debito_credito := cd AS tipo,');
       sql.add('@saldo := IF(@debito_credito = ''C'', @saldo + credito, @saldo - debito) AS saldo');
       sql.add('FROM mov');
       SQL.Add('where ativo=1');

        if(cbCaixa.Text<>'')then
         begin
           SQL.Add('and caixa='''+cbCaixa.Text+'''');
           relMD.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
         end
         else
         begin
           relMD.qrCaixa.Caption:='Caixa: Todos';
         end;
        // SQL.Add('and mov=''MD''');
         relmd.QRLabel7.Caption:='Relatório Movimento Diversos e Fechamento Mensal';
       if(cbOrig.Text<>'')then
       begin
         SQL.Add('and origem='''+cbOrig.Text+'''');
       end;
       if(cbCateg.Text<>'')then
       begin
         SQL.Add('and categoria='''+cbCateg.Text+'''');
       end;
       if(cbTipo.Text<>'')then
       begin
         SQL.Add('and cd='''+cbTipo.Text+'''');
         if(cbTipo.Text='C')then
         begin
           relmd.QRLabel7.Caption:='Relatório Movimento Diversos e Fechamento Mensal - Receitas';
         end
         else
         if(cbTipo.Text='D')then
         begin
           relmd.QRLabel7.Caption:='Relatório Movimento Diversos e Fechamento Mensal - Despesas';
         end;
       end;
       SQL.Add('and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
       SQL.Add('and categoria<>''TRANSF.RECURSOS''');
       SQL.Add(' order by  categoria,datacadastro asc) as extrato');
       //group by categoria,origem,datacadastro,descricao
       Open;
     end;
     relmd.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
     relmd.Preview;
     end
     else
   if (rbEMD.Checked=true) then
   begin
     with relEstMD.qr do
     begin
       Close;
       SQL.Clear;
       sql.add('SELECT (credito - debito) * -1 as valor, m.caixa,dataCadastro,hora,CONCAT(descricao,'' - '',motivo)as descricaoMotivo,login,tipo_motivo as tipo');
       sql.add('FROM mov m left join usuario u on m.id_usuario = u.id');
       SQL.Add('where tipo_motivo is not null ');

        if(cbCaixa.Text<>'')then
         begin
           SQL.Add('and m.caixa='''+cbCaixa.Text+'''');
           relEstMD.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
         end
         else
         begin
           relEstMD.qrCaixa.Caption:='Caixa: Todos';
         end;
       if(cbCateg.Text<>'')then
       begin
         SQL.Add('and m.categoria='''+cbCateg.Text+'''');
       end;
       SQL.Add('and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
       SQL.Add(' order by  m.datacadastro desc');
       Open;
     end;
     relEstMD.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
     relEstMD.Preview;
     end
     else


   if (rbMD.Checked=true) then
   begin
     relmd.QRGroup1.enabled := true;
     with relmd.qrRelGeral do
     begin
       Close;
       SQL.Clear;
       sql.add('SELECT dataCadastro,descricao,origem,categoria,credito,debito,saldo');
       sql.add('FROM (SELECT dataCadastro,descricao,origem,categoria,credito,debito, @debito_credito := cd AS tipo,');
       sql.add('@saldo := IF(@debito_credito = ''C'', @saldo + credito, @saldo - debito) AS saldo');
       sql.add('FROM mov');
       SQL.Add('where ativo=1');

        if(cbCaixa.Text<>'')then
         begin
           SQL.Add('and caixa='''+cbCaixa.Text+'''');
           relMD.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
         end
         else
         begin
           relMD.qrCaixa.Caption:='Caixa: Todos';
         end;
         SQL.Add('and mov=''MD''');
         relmd.QRLabel7.Caption:='Relatório Movimento Diversos';
       if(cbCateg.Text<>'')then
       begin
         SQL.Add('and categoria='''+cbCateg.Text+'''');
       end;
       if(cbTipo.Text<>'')then
       begin
         SQL.Add('and cd='''+cbTipo.Text+'''');
         if(cbTipo.Text='C')then
         begin
           relmd.QRLabel7.Caption:='Relatório Movimento Diversos - Receitas';
         end
         else
         if(cbTipo.Text='D')then
         begin
           relmd.QRLabel7.Caption:='Relatório Movimento Diversos - Despesas';
         end;
       end;
       SQL.Add('and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
       SQL.Add('and categoria<>''TRANSF.RECURSOS''');
       SQL.Add(' order by  categoria,datacadastro asc) as extrato');
       //group by categoria,origem,datacadastro,descricao
       Open;
     end;
     relmd.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
     relmd.Preview;
     end
   else
   if (rbFM.Checked=true) then
   begin
     relmd.QRGroup1.enabled := true;
     with relmd.qrRelGeral do
     begin
       Close;
       SQL.Clear;
       sql.add('SELECT dataCadastro,descricao,origem,categoria,credito,debito,saldo');
       sql.add('FROM (SELECT dataCadastro,descricao,origem,categoria,credito,debito, @debito_credito := cd AS tipo,');
       sql.add('@saldo := IF(@debito_credito = ''C'', @saldo + credito, @saldo - debito) AS saldo');
       sql.add('FROM mov');
       SQL.Add('where ativo=1');
       if(cbOrig.Text<>'')then
       begin
         SQL.Add('and origem='''+cbOrig.Text+'''');
       end;
                    relMD.qrCaixa.Caption:='';

         SQL.Add('and mov=''FM''');
         relmd.QRLabel7.Caption:='Relatório Fechamento Mensal';
       if(cbCateg.Text<>'')then
       begin
         SQL.Add('and categoria='''+cbCateg.Text+'''');
       end;
       if(cbTipo.Text<>'')then
       begin
         SQL.Add('and cd='''+cbTipo.Text+'''');
         if(cbTipo.Text='C')then
         begin
           relmd.QRLabel7.Caption:='Relatório Fechamento Mensal - Receitas';
         end
         else
         if(cbTipo.Text='D')then
         begin
           relmd.QRLabel7.Caption:='Relatório Fechamento Mensal - Despesas';
         end;
       end;
       SQL.Add('and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
       SQL.Add(' order by  categoria,datacadastro asc) as extrato');
       //group by categoria,origem,datacadastro,descricao
       Open;
     end;
     relmd.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
     relmd.Preview;
     end;

   x:
end;

procedure Tprerel2.FormShow(Sender: TObject);
    var dia,mes,ano:string; dat:TDate;

begin
  CarregarCaixasCombo(cbCaixa,qrCaix);
  h1.Enabled:=false;
  h2.Enabled:=false;
  h1.Time:=EncodeTime(08, 00, 00, 000);
  h2.Time:=Now;
  txtDt1.Date:=StartOfTheMonth(Date);
  txtdt2.Date:=UltimoDiaMes(now);

  msql(qr,'select rmd from usuario where id='''+idUsuario+'''',0,1);
  if qr.FieldByName('rmd').AsInteger=1 then
  begin
    rbMD.Enabled:=true;
  end
  else
  begin
    rbMD.Enabled:=false;
  end;
  msql(qr,'select rvpl from usuario where id='''+idUsuario+'''',0,1);
  if qr.FieldByName('rvpl').AsInteger=1 then
  begin
    rbLucro.Enabled:=true;
  end
  else
  begin
    rbLucro.Enabled:=false;
  end;
  msql(qr,'select rfm from usuario where id='''+idUsuario+'''',0,1);
  if qr.FieldByName('rfm').AsInteger=1 then
  begin
    rbFM.Enabled:=true;
  end
  else
  begin
    rbFM.Enabled:=false;
  end;
  msql(qr,'select rg from usuario where id='''+idUsuario+'''',0,1);
  if qr.FieldByName('rg').AsInteger=1 then
  begin
    rbGeral.Enabled:=true;
  end
  else
  begin
    rbGeral.Enabled:=false;
  end;
end;

procedure Tprerel2.rbEMDClick(Sender: TObject);
begin
  h1.Enabled:=false;
  h2.Enabled:=false;
  btnLimpar.Click;
  cbCaixa.Enabled:=true;
  cbCateg.Enabled:=false;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=false;
  cbTipo.Enabled:=true;
  cbCliente.Enabled:=false;
  // cbCateg.Items.Add('PGTO FUNCIONARIOS');
  // carregarParametros('CMD');
  // validacaoUsuario;
end;

procedure Tprerel2.rbFMClick(Sender: TObject);
begin
  h1.Enabled:=false;
  h2.Enabled:=false;
  btnLimpar.Click;
  cbCaixa.Enabled:=false;
  cbCateg.Enabled:=true;
  cbOrig.Enabled:=true;
  cbProdutos.Enabled:=false;
  cbTipo.Enabled:=true;
  cbCliente.Enabled:=false;
  carregarParametros('OFM');
  carregarParametros('CFM');
  validacaoUsuario;
end;


procedure Tprerel2.carregarParametros(tipo: string);
begin
if tipo='CMD' then
  begin
    msql(qrCombo,'select descricao from parametros where tipo='''+tipo+''' order by descricao asc',0,1);
    cbCateg.Items.Clear;
    cbCateg.Items.Add('');
    //cbCateg.Items.Add('TRANSF.RECURSOS');
    with qrCombo do
      begin
        while not qrCombo.Eof do
          begin
            cbCateg.Items.Add(qrCombo.fieldbyname('descricao').AsString);
            qrCombo.Next;
          end;
      end;
  end
  else
  if tipo='OFM' then
  begin
    msql(qrCombo,'select descricao from parametros where tipo='''+tipo+''' and ativo=1 order by descricao asc',0,1);
    cbOrig.Items.Clear;
    cbOrig.Items.Add('');
    with qrCombo do
      begin
        while not qrCombo.Eof do
          begin
            cbOrig.Items.Add(qrCombo.fieldbyname('descricao').AsString);
            qrCombo.Next;
          end;
      end;
  end
  else
  if tipo='CFM' then
  begin
    msql(qrCombo,'select descricao from parametros where tipo='''+tipo+'''and ativo=1 order by descricao asc',0,1);
    cbCateg.Items.Clear;
    cbCateg.Items.Add('');
    with qrCombo do
      begin
        while not qrCombo.Eof do
          begin
            cbCateg.Items.Add(qrCombo.fieldbyname('descricao').AsString);
            qrCombo.Next;
          end;
      end;
  end;
end;

procedure Tprerel2.rbLucroClick(Sender: TObject);
begin
  h1.Enabled:=false;
  h2.Enabled:=false;
  validacaoUsuario;
  btnLimpar.Click;
  cbCaixa.Enabled:=true;
  cbCateg.Enabled:=true;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=true;
  cbTipo.Enabled:=false;
  cbCliente.Enabled:=false;
  msql(qrCombo,'select descricao from categoria where tipo=''PR'' and ativo=1 order by descricao asc',0,1);
  cbCateg.Items.Clear;
  cbCateg.Items.Add('');
  with qrCombo do
    begin
      while not qrCombo.Eof do
        begin
          cbCateg.Items.Add(qrCombo.fieldbyname('descricao').AsString);
          qrCombo.Next;
        end;
    end;
  msql(qrCombo,'select descricao from produto where ativo=1  order by descricao asc',0,1);
  cbProdutos.Items.Clear;
  cbProdutos.Items.Add('');
  with qrCombo do
    begin
      while not qrCombo.Eof do
        begin
          cbProdutos.Items.Add(qrCombo.fieldbyname('descricao').AsString);
          qrCombo.Next;
        end;
    end;
end;

procedure Tprerel2.rbVendasDescontoClick(Sender: TObject);
begin
  validacaoUsuario;
  h1.Enabled:=false;
  h2.Enabled:=false;
  enabled;
  btnLimpar.Click;
  cbCaixa.Enabled:=true;
  cbCateg.Enabled:=true;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=true;
  cbTipo.Enabled:=false;
  cbCliente.Enabled:=false;
  msql(qrCombo,'select descricao from categoria where tipo=''PR'' and ativo=1 order by descricao asc',0,1);
  cbCateg.Items.Clear;
  cbCateg.Items.Add('');
  with qrCombo do
    begin
      while not qrCombo.Eof do
        begin
          cbCateg.Items.Add(qrCombo.fieldbyname('descricao').AsString);
          qrCombo.Next;
        end;
    end;
  msql(qrCombo,'select descricao from produto where ativo=1  order by descricao asc',0,1);
  cbProdutos.Items.Clear;
  cbProdutos.Items.Add('');
  with qrCombo do
    begin
      while not qrCombo.Eof do
        begin
          cbProdutos.Items.Add(qrCombo.fieldbyname('descricao').AsString);
          qrCombo.Next;
        end;
    end;
end;

procedure Tprerel2.rbBaixaClick(Sender: TObject);
begin
  validacaoUsuario;
  h1.Enabled:=false;
  h2.Enabled:=false;
    enabled;
  btnLimpar.Click;
  cbCaixa.Enabled:=true;
  cbCateg.Enabled:=true;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=true;
  cbTipo.Enabled:=true;
  cbCliente.Enabled:=false;
  msql(qrCombo,'select descricao from produto where ativo=1  order by descricao asc',0,1);
  cbProdutos.Items.Clear;
  cbProdutos.Items.Add('');
  with qrCombo do
    begin
      while not qrCombo.Eof do
        begin
          cbProdutos.Items.Add(qrCombo.fieldbyname('descricao').AsString);
          qrCombo.Next;
        end;
    end;
 // cbCateg.Items.Add('AVARIA');
 // cbCateg.Items.Add('CONS. PROPRIO');
 // cbCateg.Items.Add('ESTORNO DE VENDAS');
 // cbCateg.Items.Add('FALTA DE ESTOQUE');
    msql(qrCombo,'select descricao from parametros where ativo=1 and tipo=''CBE''  order by descricao asc',0,1);
  cbCateg.Items.Clear;
    cbCateg.Items.Add('');
  with qrCombo do
    begin
      while not qrCombo.Eof do
        begin
          cbCateg.Items.Add(qrCombo.fieldbyname('descricao').AsString);
          qrCombo.Next;
        end;
    end;
 // cbCateg.Items.Add('INCLUIR PRODUTO');
  //cbCateg.Items.Add('SOBRA DE ESTOQUE');
  {cbCateg.Items.Add('TRANSFERENCIA');
  cbCateg.Items.Add('VENDAS');
  cbCateg.Items.Add('ESTORNO: AVARIA');
  cbCateg.Items.Add('ESTORNO: CONS. PROPRIO');
  cbCateg.Items.Add('ESTORNO: FALTA DE ESTOQUE');
  cbCateg.Items.Add('ESTORNO: SOBRA DE ESTOQUE');
  cbCateg.Items.Add('ESTORNO: TRANSFERENCIA');
  cbCateg.Items.Add('ESTORNO: INCLUIR PRODUTO');}
end;

procedure Tprerel2.rbTransfRecursoClick(Sender: TObject);
begin
  h1.Enabled:=false;
  h2.Enabled:=false;
  validacaoUsuario;
  btnLimpar.Click;
  cbCaixa.Enabled:=true;
  cbCateg.Enabled:=false;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=false;
  cbTipo.Enabled:=true;
end;

procedure Tprerel2.rbMovEstClick(Sender: TObject);
begin
  h1.Enabled:=false;
  h2.Enabled:=false;
  validacaoUsuario;
  btnLimpar.Click;
  cbCaixa.Enabled:=true;
  cbCateg.Enabled:=true;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=true;
  cbTipo.Enabled:=false;
  cbCliente.Enabled:=false;
  cbCateg.Items.Clear;
  cbCateg.Items.Add('');
  cbCateg.Items.Add('AVARIA');
  cbCateg.Items.Add('CONS. PROPRIO');
  cbCateg.Items.Add('ESTORNO DE VENDAS');
  cbCateg.Items.Add('FALTA DE ESTOQUE');
  cbCateg.Items.Add('INCLUIR PRODUTO');
  cbCateg.Items.Add('SOBRA DE ESTOQUE');
  cbCateg.Items.Add('TRANSFERENCIA');
  cbCateg.Items.Add('VENDAS');
  cbCateg.Items.Add('ESTORNO: AVARIA');
  cbCateg.Items.Add('ESTORNO: CONS. PROPRIO');
  cbCateg.Items.Add('ESTORNO: FALTA DE ESTOQUE');
  cbCateg.Items.Add('ESTORNO: SOBRA DE ESTOQUE');
  cbCateg.Items.Add('ESTORNO: TRANSFERENCIA');
  cbCateg.Items.Add('ESTORNO: INCLUIR PRODUTO');
  msql(qrCombo,'select descricao from produto where ativo=1  order by descricao asc',0,1);
  cbProdutos.Items.Clear;
  cbProdutos.Items.Add('');
  with qrCombo do
    begin
      while not qrCombo.Eof do
        begin
          cbProdutos.Items.Add(qrCombo.fieldbyname('descricao').AsString);
          qrCombo.Next;
        end;
    end;
end;

procedure Tprerel2.rbIncClick(Sender: TObject);
begin
  h1.Enabled:=false;
  h2.Enabled:=false;
  validacaoUsuario;
  btnLimpar.Click;
  cbCaixa.Enabled:=true;
  cbCateg.Enabled:=false;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=true;
  cbTipo.Enabled:=false;
  cbCliente.Enabled:=false;
  msql(qrCombo,'select descricao from produto where ativo=1  order by descricao asc',0,1);
  cbProdutos.Items.Clear;
  cbProdutos.Items.Add('');
  with qrCombo do
    begin
      while not qrCombo.Eof do
        begin
          cbProdutos.Items.Add(qrCombo.fieldbyname('descricao').AsString);
          qrCombo.Next;
        end;
    end;
end;

procedure Tprerel2.rbGPClick(Sender: TObject);
begin
  msql(qr,'select login from usuario where id='''+idUsuario+'''',0,1);
  if qr.FieldByName('login').AsString = 'LUIS' then
  begin

  h1.Enabled:=false;
  h2.Enabled:=false;
  // validacaoUsuario;
  cbCaixa.Enabled:=true;
  cbCateg.Enabled:=false;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=false;
  cbTipo.Enabled:=false;
  cbCliente.Enabled:=false;
  ckconsprod.ShowModal;
   end
   else
   begin
     ShowMessage('Não tem permissão');
   end;
end;

procedure Tprerel2.rbPgFiadoClick(Sender: TObject);
begin
  h1.Enabled:=false;
  h2.Enabled:=false;
  validacaoUsuario;
  cbCaixa.Enabled:=true;
  cbCateg.Enabled:=false;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=false;
  cbTipo.Enabled:=false;
  cbCliente.Enabled:=true;
  msql(qrCombo,'select nome from cliente where nome <> '''' order by nome asc',0,1);
  cbCliente.Items.Clear;
  cbCliente.Items.Add('');
  with qrCombo do
    begin
      while not qrCombo.Eof do
        begin
          cbCliente.Items.Add(qrCombo.fieldbyname('nome').AsString);
          qrCombo.Next;
        end;
    end;
end;

procedure Tprerel2.rbFiadoAbertoClick(Sender: TObject);
begin
  h1.Enabled:=false;
  h2.Enabled:=false;
  validacaoUsuario;
  cbCaixa.Enabled:=false;
  cbCateg.Enabled:=false;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=false;
  cbTipo.Enabled:=false;
  cbCliente.Enabled:=true;
  msql(qrCombo,'select nome from cliente order by nome asc',0,1);
  cbCliente.Items.Clear;
  cbCliente.Items.Add('');
  with qrCombo do
    begin
      while not qrCombo.Eof do
        begin
          cbCliente.Items.Add(qrCombo.fieldbyname('nome').AsString);
          qrCombo.Next;
        end;
    end;
end;

procedure Tprerel2.rbPorcoesClick(Sender: TObject);
begin
  h1.Enabled:=false;
  h2.Enabled:=false;
  validacaoUsuario;
  btnLimpar.Click;
  cbCaixa.Enabled:=true;
  cbCateg.Enabled:=false;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=true;
  cbTipo.Enabled:=false;
  cbCliente.Enabled:=false;

  msql(qrCombo,'select descricao from produto where ativo=1  order by descricao asc',0,1);
  cbProdutos.Items.Clear;
  cbProdutos.Items.Add('');
  with qrCombo do
    begin
      while not qrCombo.Eof do
        begin
          cbProdutos.Items.Add(qrCombo.fieldbyname('descricao').AsString);
          qrCombo.Next;
        end;
    end;
end;

procedure Tprerel2.rbTransfProdutosClick(Sender: TObject);
begin
  h1.Enabled:=false;
  h2.Enabled:=false;
  validacaoUsuario;
btnLimpar.Click;
  cbCaixa.Enabled:=false;
  cbCateg.Enabled:=false;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=true;
  cbTipo.Enabled:=false;
  cbCliente.Enabled:=false;

  msql(qrCombo,'select descricao from produto where ativo=1  order by descricao asc',0,1);
  cbProdutos.Items.Clear;
  cbProdutos.Items.Add('');
  with qrCombo do
    begin
      while not qrCombo.Eof do
        begin
          cbProdutos.Items.Add(qrCombo.fieldbyname('descricao').AsString);
          qrCombo.Next;
        end;
    end;
end;

procedure Tprerel2.rbGeralClick(Sender: TObject);
begin
  h1.Enabled:=false;
  h2.Enabled:=false;
  btnLimpar.Click;
  cbCaixa.Enabled:=false;
  cbCateg.Enabled:=false;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=false;
  cbTipo.Enabled:=false;
  cbCliente.Enabled:=false;
  validacaoUsuario;
end;



procedure Tprerel2.enabled;
begin
  txtDt1.Enabled:=true;
  txtDt2.Enabled:=true;
  txtDt1.Date:=StartOfTheMonth(Date);
  txtdt2.Date:=UltimoDiaMes(now);
end;

procedure Tprerel2.rbVDescClick(Sender: TObject);
begin
  h1.Enabled:=false;
  h2.Enabled:=false;
  validacaoUsuario;
end;

procedure Tprerel2.Button1Click(Sender: TObject);
begin
  controleMesa.showModal;
end;

procedure Tprerel2.rbVCClick(Sender: TObject);
begin
  h1.Enabled:=false;
  h2.Enabled:=false;
  validacaoUsuario;
  btnLimpar.Click;
  cbCaixa.Enabled:=true;
  cbCateg.Enabled:=false;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=false;
  cbTipo.Enabled:=false;
  cbCliente.Enabled:=false;
end;

procedure Tprerel2.rbVendasFiadoClick(Sender: TObject);
begin
  h1.Enabled:=false;
  h2.Enabled:=false;
  validacaoUsuario;
  btnLimpar.Click;
  cbCaixa.Enabled:=true;
  cbCateg.Enabled:=false;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=false;
  cbTipo.Enabled:=false;
end;

procedure Tprerel2.rbMDFMClick(Sender: TObject);
begin
  h1.Enabled:=false;
  h2.Enabled:=false;
 btnLimpar.Click;
  cbCaixa.Enabled:=true;
  cbCateg.Enabled:=true;
  cbOrig.Enabled:=true;
  cbProdutos.Enabled:=false;
  cbTipo.Enabled:=true;
  cbCliente.Enabled:=false;
  carregarParametros('OFM');
  carregarParametros('CFM');
  cbOrig.Items.Add('MOV.DIVERSOS');
  cbCateg.Items.Add('PGTO FUNCIONARIOS');
  validacaoUsuario;
end;

procedure Tprerel2.rbEstornoClick(Sender: TObject);
begin

 { h1.Enabled:=false;
  h2.Enabled:=false;
  cbCateg.Items.Clear;
  cbCateg.Items.Add('');
  cbCateg.Items.Add('AVARIA');
  cbCateg.Items.Add('CONS. PROPRIO');
  cbCateg.Items.Add('FALTA DE ESTOQUE');
  cbCateg.Items.Add('SOBRA DE ESTOQUE');
  cbCateg.Items.Add('TRANSFERENCIA');
  cbCateg.Items.Add('INCLUIR PRODUTO');
  cbCateg.Items.Add('VENDAS');
    msql(qr,'select da from usuario where id='''+idUsuario+'''',0,1);
  if qr.FieldByName('da').AsInteger=1 then
  begin
    txtDt1.Enabled:=false;
    txtDt2.Enabled:=false;
    txtDt1.Date:=StrToDate(DateToStr(now));
    txtdt2.Date:=StrToDate(DateToStr(now));
  end
  else
  begin
    enabled;
  end;}
end;

procedure Tprerel2.rbLucroHoraClick(Sender: TObject);
begin
  h1.Enabled:=true;
  h2.Enabled:=true;
  validacaoUsuario;
  btnLimpar.Click;
  cbCaixa.Enabled:=true;
  cbCateg.Enabled:=true;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=true;
  cbTipo.Enabled:=false;
  cbCliente.Enabled:=false;
  msql(qrCombo,'select descricao from categoria where tipo=''PR'' and ativo=1 order by descricao asc',0,1);
  cbCateg.Items.Clear;
  cbCateg.Items.Add('');
  with qrCombo do
    begin
      while not qrCombo.Eof do
        begin
          cbCateg.Items.Add(qrCombo.fieldbyname('descricao').AsString);
          qrCombo.Next;
        end;
    end;
  msql(qrCombo,'select descricao from produto where ativo=1  order by descricao asc',0,1);
  cbProdutos.Items.Clear;
  cbProdutos.Items.Add('');
  with qrCombo do
    begin
      while not qrCombo.Eof do
        begin
          cbProdutos.Items.Add(qrCombo.fieldbyname('descricao').AsString);
          qrCombo.Next;
        end;
    end;
end;

procedure Tprerel2.rbEventoClick(Sender: TObject);
begin
  h1.Enabled:=false;
  h2.Enabled:=false;
  validacaoUsuario;
end;

procedure Tprerel2.Button2Click(Sender: TObject);
begin
  estorno.show;
end;

procedure Tprerel2.validacaoUsuario;
begin
  msql(qr,'select login from usuario where id='''+idUsuario+'''',0,1);
  if qr.FieldByName('login').AsString <> 'LUIS' then
  begin
    txtDt1.Enabled:=false;
    txtDt2.Enabled:=false;
    txtDt1.Date:=StrToDate(data2);
    txtdt2.Date:=StrToDate(data2);
  end
  else
  begin
    enabled;
  end;
end;

procedure Tprerel2.rbControleEstoqueClick(Sender: TObject);
begin
  h1.Enabled:=false;
  h2.Enabled:=false;
  txtDt1.Enabled:=false;
  txtDt2.Enabled:=false;
  btnLimpar.Click;
  cbCaixa.Enabled:=true;
  cbCateg.Enabled:=false;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=true;
  cbTipo.Enabled:=false;
  cbCliente.Enabled:=false;
  msql(qrCombo,'select descricao from produto where ativo=1  order by descricao asc',0,1);
  cbProdutos.Items.Clear;
  cbProdutos.Items.Add('');
  with qrCombo do
    begin
      while not qrCombo.Eof do
        begin
          cbProdutos.Items.Add(qrCombo.fieldbyname('descricao').AsString);
          qrCombo.Next;
        end;
    end;
end;

procedure Tprerel2.Button3Click(Sender: TObject);
begin
subsProduto.show;
end;

end.
