unit UPreRel;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, StdCtrls,DateUtils, ComCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset;

type
  TpreRel = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    GroupBox2: TGroupBox;                                                 
    rbEstoque: TRadioButton;
    rbPgFiado: TRadioButton;
    rbMD: TRadioButton;
    rbFM: TRadioButton;
    rbLucro: TRadioButton;
    rbGeral: TRadioButton;
    rbFiadoAberto: TRadioButton;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    txtDt1: TDateTimePicker;
    txtdt2: TDateTimePicker;
    cbCaixa: TComboBox;
    cbOrig: TComboBox;
    Button1: TButton;
    cbCateg: TComboBox;
    cbProdutos: TComboBox;
    Button2: TButton;
    cbTipo: TComboBox;
    cbCliente: TComboBox;
    qrCombo2: TZQuery;
    qrCombo: TZQuery;
    rbProdutos: TRadioButton;
    rbVDesc: TRadioButton;
    qrM: TZQuery;
    rbVendasDesconto: TRadioButton;
    rbTransfRecurso: TRadioButton;
    qr: TZQuery;
    rbFMMD: TRadioButton;
    qrCaix: TZQuery;
    procedure Fechar1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure rbLucroClick(Sender: TObject);
    procedure rbMDClick(Sender: TObject);
    procedure rbFMClick(Sender: TObject);
    procedure rbEstoqueClick(Sender: TObject);
    procedure rbProdutosClick(Sender: TObject);
    procedure rbPgFiadoClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure rbFiadoAbertoClick(Sender: TObject);
    procedure rbTransfRecursoClick(Sender: TObject);
    procedure rbGeralClick(Sender: TObject);
    procedure rbFMMDClick(Sender: TObject);
    procedure rbVDescClick(Sender: TObject);
    procedure rbVendasDescontoClick(Sender: TObject);
  private
    procedure carregarCategoria(tipo: string);
    procedure carregarParametros(tipo: string);
  public
    { Public declarations }
  end;

var
  preRel: TpreRel;

implementation

uses uRelGeral, Biblioteca, Udm, uRelLucro, uRelMovimentoDiversos,
  uRelMovimentoDiversos2, uRelConsEstoqye2, uRelPagamentosCliente,
  uRelConsEstoqye,
  uRelTransfRecurso, urelGeral5, uRelGeral6, uRelGeral7, uRelFiadoAberto,
  uRelVendasDesconto;

{$R *.dfm}

procedure TpreRel.Fechar1Click(Sender: TObject);
begin
close;
end;

procedure TpreRel.Button2Click(Sender: TObject);
label x;
var where,categoria,caixa,origem,produtos,tipo,cliente,marg,saldAntMov,saldAntV,saldoAntRF,ttAnt,ttC,ttd,ttVDesc,ttItens:string;
begin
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
      SQL.Add('select sum(i.desconto) as desco from itens_vendas i inner join vendas v on i.id_vendas=v.id');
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
      SQL.Add('and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and v.tevedesconto=1 ');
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
        SQL.Add('select dataCadastro,hora,descricao,id_usuario as usuario,sum(credito)as valor from mov');
      end;
      if cbTipo.Text='D' then
      begin
        SQL.Add('select dataCadastro,hora,descricao,id_usuario as usuario,sum(debito)as valor from mov');
      end;
      if(cbCaixa.Text<>'')then
      begin
        sql.Add('where ativo=1 and caixa='''+cbCaixa.Text+'''');
        relTransfRecurso.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
      end
      else
      begin
        sql.Add('where ativo=1');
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
  if rbFiadoAberto.Checked = true then
  begin
    if cbCliente.Text='' then
    begin
      with relFiadoAberto.qrRelGeral do
      begin
        close;
        Sql.Clear;
        Sql.Add('select nome,(case when sum(total)> 0 then sum(total) else 0 end)as total,(case when sum(parcial)> 0 then sum(parcial) else 0 end)as parcial,(case when sum(devedor)> 0 then sum(devedor) else 0 end)as debito from vw_fiadoAberto');
        sql.add('where devedor>0 ');
        Sql.Add('group by nome order by nome asc');
        Open;
       end;
       relFiadoAberto.qrCaixa.Caption:='Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
       relFiadoAberto.Preview;
    end
    else
    begin
    if cbCliente.Text<>'' then
    begin
      with relFiadoAberto.qrRelGeral do
      begin
        close;
        Sql.Clear;
        Sql.Add('select nome,(case when sum(total)> 0 then sum(total) else 0 end)as total,(case when sum(parcial)> 0 then sum(parcial) else 0 end)as parcial,(case when sum(devedor)> 0 then sum(devedor) else 0 end)as debito from vw_fiadoAberto where devedor>0 and nome='''+cbCliente.Text+'''group by nome order by nome asc') ;
        Open;
       end;
       relFiadoAberto.qrCaixa.Caption:='Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
       relFiadoAberto.Preview;
      end;
    end;
  end
  else
  if rbVDesc.Checked=true then
  begin
      if(cbCaixa.Text='')and (cbCateg.Text='')and(cbProdutos.Text='')then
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
          SQL.Add('from itens_vendas r inner join vendas v on r.id_vendas=v.id where r.desconto>0 and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
          SQL.Add('group by r.produto order by v.dataCadastro desc ');
          Open;
        msql(qrM,'select sum(((r.precoVenda - r.precoCompra)/r.precoCompra)*100) / count(r.id) as marg from itens_vendas r inner join vendas v on r.id_vendas=v.id where r.desconto>0 and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''',0,1);
                marg:=qrM.fieldbyname('marg').asstring;
        if marg='' then begin marg:='0'; end;
        relLucro.media.caption:='Média Margem '+FormatFloat('0.00',StrToFloat(marg))+'%';relLucro.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
          relLucro.qrCaixa.Caption:='Caixa: TODOS';
          relLucro.QRLabel7.Caption:='Relatório de Itens das Vendas com Desconto/ Lucro Diário';
          relLucro.Preview;
        end;
      end
      else
      if(cbCaixa.Text<>'')and (cbCateg.Text<>'')and(cbProdutos.Text='')then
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
          SQL.Add('from itens_vendas r,vendas v,produto p,categoria c where r.desconto>0 and v.caixa='''+cbCaixa.Text+''' and c.descricao='''+cbCateg.Text+''' and p.id_categoria=c.id and r.produto=p.descricao and r.id_vendas=v.id and  v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
          SQL.Add('group by r.produto order by v.dataCadastro desc');
          Open;
        msql(qrM,'select sum(((r.precoVenda - r.precoCompra)/r.precoCompra)*100) / count(r.id) as marg from itens_vendas r,vendas v,produto p,categoria c where r.desconto>0 and v.caixa='''+cbCaixa.Text+''' and c.descricao='''+cbCateg.Text+''' and p.id_categoria=c.id and r.produto=p.descricao and r.id_vendas=v.id and  v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''',0,1);
               marg:=qrM.fieldbyname('marg').asstring;
        if marg='' then begin marg:='0'; end;
        relLucro.media.caption:='Média Margem '+FormatFloat('0.00',StrToFloat(marg))+'%';
          relLucro.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
        //  TNumericField(relLucro.qrRelLucro.FieldByName('quantidade')).DisplayFormat := '0.00';
          relLucro.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
          relLucro.QRLabel7.Caption:='Relatório de Itens das Vendas com Desconto/ Lucro Diário';
          relLucro.Preview;
        end;
      end
      else
      if(cbCaixa.Text<>'')and (cbCateg.Text='')and(cbProdutos.Text='')then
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
          SQL.Add('from itens_vendas r,vendas v,produto p,categoria c where r.desconto>0 and v.caixa='''+cbCaixa.Text+'''  and p.id_categoria=c.id and r.produto=p.descricao and r.id_vendas=v.id and  v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
          SQL.Add('group by r.produto order by v.dataCadastro desc');
          Open;
        msql(qrM,'select sum(((r.precoVenda - r.precoCompra)/r.precoCompra)*100) / count(r.id) as marg from itens_vendas r,vendas v,produto p,categoria c where r.desconto>0 and v.caixa='''+cbCaixa.Text+'''  and p.id_categoria=c.id and r.produto=p.descricao and r.id_vendas=v.id and  v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''',0,1);
                marg:=qrM.fieldbyname('marg').asstring;
        if marg='' then begin marg:='0'; end;
        relLucro.media.caption:='Média Margem '+FormatFloat('0.00',StrToFloat(marg))+'%';
          relLucro.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
         // TNumericField(relLucro.qrRelLucro.FieldByName('quantidade')).DisplayFormat := '0.00';
          relLucro.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
          relLucro.Preview;
        end;
      end
      else
      if(cbCaixa.Text='')and (cbCateg.Text<>'')and(cbProdutos.Text='')then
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
          SQL.Add('from itens_vendas r,vendas v,produto p,categoria c where r.desconto>0 and  c.descricao='''+cbCateg.Text+''' and p.id_categoria=c.id and r.produto=p.descricao and r.id_vendas=v.id and  v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
          SQL.Add('group by r.produto order by v.dataCadastro desc');
          Open;
        msql(qrM,'select sum(((r.precoVenda - r.precoCompra)/r.precoCompra)*100) / count(r.id) as marg from itens_vendas r,vendas v,produto p,categoria c where r.desconto>0 and  c.descricao='''+cbCateg.Text+''' and p.id_categoria=c.id and r.produto=p.descricao and r.id_vendas=v.id and  v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''',0,1);
                marg:=qrM.fieldbyname('marg').asstring;
        if marg='' then begin marg:='0'; end;
        relLucro.media.caption:='Média Margem '+FormatFloat('0.00',StrToFloat(marg))+'%';relLucro.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
         // TNumericField(relLucro.qrRelLucro.FieldByName('quantidade')).DisplayFormat := '0.00';
          relLucro.qrCaixa.Caption:='Caixa: TODOS';
          relLucro.Preview;
        end;
      end;
  end
  else
  if rbPgFiado.Checked = true then
  begin
    if cbCliente.Text='' then
    begin
      with relPagamentosCliente.qrRelGeral do
      begin
        close;
        Sql.Clear;
        Sql.add('SELECT p.dataCadastro,c.nome,p.hora,p.caixa,p.id_usuario,(case when p.forma=''DINHEIRO''then p.valor else 0 end) as dinheiro,(case when p.forma=''CCREDITO''then p.valor else 0 end) as ccredito,');
        Sql.Add('(case when p.forma=''CDEBITO''then p.valor else 0 end) as cdebito,(case when p.forma=''DESCONTO''then p.valor else 0 end) as desconto');
        Sql.Add('from pagamentos p inner join cliente c on p.id_cliente=c.id');
        Sql.add('WHERE  p.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and p.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and p.ativo=1');
        Sql.add('group by p.dataCadastro,c.nome,p.hora,p.caixa,p.id_usuario order by p.dataCadastro desc');
        Open;
       end;
       relPagamentosCliente.qrCaixa.Caption:='Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
       relPagamentosCliente.Preview;
    end
    else
    begin
      with relPagamentosCliente.qrRelGeral do
      begin
        close;
        Sql.Clear;
        Sql.add('SELECT p.dataCadastro,c.nome,p.hora,p.caixa,p.id_usuario,(case when p.forma=''DINHEIRO''then p.valor else 0 end) as dinheiro,(case when p.forma=''CCREDITO''then p.valor else 0 end) as ccredito,');
        Sql.Add('(case when p.forma=''CDEBITO''then p.valor else 0 end) as cdebito,(case when p.forma=''DESCONTO''then p.valor else 0 end) as desconto');
        Sql.Add('from pagamentos p inner join cliente c on p.id_cliente=c.id');
        Sql.add('WHERE c.nome='''+cbCliente.Text+''' and  p.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and p.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and p.ativo=1');
        Sql.add('group by p.dataCadastro,c.nome,p.hora,p.caixa,p.id_usuario order by p.dataCadastro desc');
        Open;
       end;
       relPagamentosCliente.qrCaixa.Caption:='Cliente: '+cbCliente.Text+'       Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
       relPagamentosCliente.Preview;
    end;
  end
  else
  if rbProdutos.Checked=true then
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
        sql.Add('where e.ativo=1 and e.caixa='''+cbCaixa.Text+'''');
        relConsestoque2.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
      end
      else
      begin
        sql.Add('where e.ativo=1');
        relConsestoque2.qrCaixa.Caption:='TODOS';
      end;
      if(cbProdutos.Text<>'')then
      begin
        sql.Add('and e.produto='''+cbProdutos.Text+'''');
      end;
      Sql.add('group by e.produto,p.precoCompra,p.precoVenda order by e.produto asc');
      Open;
    end;
    relConsestoque2.Preview;
  end
  else
  if rbEstoque.Checked=true then
  begin
  if (cbCaixa.Text='')and(cbProdutos.Text='')and(cbCateg.Text<>'') then
  begin
    with relConsestoque.qrRelGeral do
    begin
      close;
      Sql.Clear;
      sql.add('SELECT obs,dataCadastro,caixa,descricao, produto, creditoQtd as credito, debitoQtd as debito,  saldo');
      sql.add('FROM (SELECT obs,dataCadastro,caixa,descricao,produto,creditoQtd,debitoQtd,@debito_credito := cd AS tipo,');
      sql.add('@saldo := IF(@debito_credito = 1, @saldo + creditoQtd, @saldo - debitoQtd) AS saldo');
      sql.add('FROM controleEstoque , (SELECT @debito_credito := 0, @saldo := 0) as vars where descricao='''+cbCateg.Text+''' and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and ativo=1     ORDER BY dataCadastro desc,produto asc) AS extrato');
      sql.add('union all');
      sql.Add('SELECT null,null,null, null, null, null,null, @saldo');
      Open;
    end;
    relConsestoque.qrCaixa.Caption:='    Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
  end
  else
     if (cbCaixa.Text='')and(cbProdutos.Text<>'')and(cbCateg.Text='') then
      begin
        with relConsestoque.qrRelGeral do
        begin
          close;
          Sql.Clear;
          sql.add('SELECT obs,dataCadastro,caixa,descricao, produto, creditoQtd as credito, debitoQtd as debito,  saldo');
          sql.add('FROM (SELECT obs,dataCadastro,caixa,descricao,produto,creditoQtd,debitoQtd,@debito_credito := cd AS tipo,');
          sql.add('@saldo := IF(@debito_credito = 1, @saldo + creditoQtd, @saldo - debitoQtd) AS saldo');
          sql.add('FROM controleEstoque , (SELECT @debito_credito := 0, @saldo := 0) as vars where produto='''+cbProdutos.Text+''' and dataCadastro>='''+convdt(DateToStr(txtdt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtdt2.Date))+''' and ativo=1     ORDER BY dataCadastro desc,produto asc) AS extrato');
          sql.add('union all');
          sql.Add('SELECT null,null,null, null, null, null,null, @saldo');
          Open;
        end;

        relConsestoque.qrCaixa.Caption:='    Período: '+DateToStr(txtdt1.Date)+' Á '+DateToStr(txtdt2.Date);
      end
      else
 if (cbCaixa.Text<>'')and(cbProdutos.Text='')and(cbCateg.Text='') then
      begin
        with relConsestoque.qrRelGeral do
        begin
          close;
          Sql.Clear;
          sql.add('SELECT obs,dataCadastro,caixa,descricao, produto, creditoQtd as credito, debitoQtd as debito,  saldo');
          sql.add('FROM (SELECT obs,dataCadastro,caixa,descricao,produto,creditoQtd,debitoQtd,@debito_credito := cd AS tipo,');
          sql.add('@saldo := IF(@debito_credito = 1, @saldo + creditoQtd, @saldo - debitoQtd) AS saldo');
          sql.add('FROM controleEstoque , (SELECT @debito_credito := 0, @saldo := 0) as vars where caixa='''+cbCaixa.Text+''' and dataCadastro>='''+convdt(DateToStr(txtdt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtdt2.Date))+''' and ativo=1     ORDER BY dataCadastro desc,produto asc) AS extrato');
          sql.add('union all');
          sql.Add('SELECT null,null,null, null, null, null,null, @saldo');
          Open;
        end;

        relConsestoque.qrCaixa.Caption:='Caixa: '+cbCaixa.Text+'     Período: '+DateToStr(txtdt1.Date)+' Á '+DateToStr(txtdt2.Date);
      end
      else
  if (cbCaixa.Text='')and(cbProdutos.Text='')and(cbCateg.Text='') then
      begin
        with relConsestoque.qrRelGeral do
        begin
          close;
          Sql.Clear;
          sql.add('SELECT obs,dataCadastro,caixa,descricao, produto, creditoQtd as credito, debitoQtd as debito,  saldo');
          sql.add('FROM (SELECT obs,dataCadastro,caixa,descricao,produto,creditoQtd,debitoQtd,@debito_credito := cd AS tipo,');
          sql.add('@saldo := IF(@debito_credito = 1, @saldo + creditoQtd, @saldo - debitoQtd) AS saldo');
          sql.add('FROM controleEstoque , (SELECT @debito_credito := 0, @saldo := 0) as vars where dataCadastro>='''+convdt(DateToStr(txtdt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtdt2.Date))+''' and ativo=1     ORDER BY dataCadastro desc,produto asc) AS extrato');
          sql.add('union all');
          sql.Add('SELECT null,null,null, null, null, null,null, @saldo');
          Open;
        end;

        relConsestoque.qrCaixa.Caption:='     Período: '+DateToStr(txtdt1.Date)+' Á '+DateToStr(txtdt2.Date);
      end
      else
    if (cbCaixa.Text='')and(cbProdutos.Text<>'')and(cbCateg.Text<>'') then
      begin
        with relConsestoque.qrRelGeral do
        begin
          close;
          Sql.Clear;
          sql.add('SELECT obs,dataCadastro,caixa,descricao, produto, creditoQtd as credito, debitoQtd as debito,  saldo');
          sql.add('FROM (SELECT obs,dataCadastro,caixa,descricao,produto,creditoQtd,debitoQtd,@debito_credito := cd AS tipo,');
          sql.add('@saldo := IF(@debito_credito = 1, @saldo + creditoQtd, @saldo - debitoQtd) AS saldo');
          sql.add('FROM controleEstoque , (SELECT @debito_credito := 0, @saldo := 0) as vars where produto='''+cbProdutos.Text+''' and descricao='''+cbCateg.Text+''' and dataCadastro>='''+convdt(DateToStr(txtdt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtdt2.Date))+''' and ativo=1     ORDER BY dataCadastro desc,produto asc) AS extrato');
          sql.add('union all');
          sql.Add('SELECT null,null,null, null, null, null,null, @saldo');
          Open;
        end;

        relConsestoque.qrCaixa.Caption:='     Período: '+DateToStr(txtdt1.Date)+' Á '+DateToStr(txtdt2.Date);
      end
      else
     if (cbCaixa.Text<>'')and(cbProdutos.Text='')and(cbCateg.Text<>'') then
      begin
        with relConsestoque.qrRelGeral do
        begin
          close;
          Sql.Clear;
          sql.add('SELECT obs,dataCadastro,caixa,descricao, produto, creditoQtd as credito, debitoQtd as debito,  saldo');
          sql.add('FROM (SELECT obs,dataCadastro,caixa,descricao,produto,creditoQtd,debitoQtd,@debito_credito := cd AS tipo,');
          sql.add('@saldo := IF(@debito_credito = 1, @saldo + creditoQtd, @saldo - debitoQtd) AS saldo');
          sql.add('FROM controleEstoque , (SELECT @debito_credito := 0, @saldo := 0) as vars where caixa='''+cbCaixa.Text+''' and descricao='''+cbCateg.Text+''' and dataCadastro>='''+convdt(DateToStr(txtdt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtdt2.Date))+''' and ativo=1     ORDER BY dataCadastro desc,produto asc) AS extrato');
          sql.add('union all');
          sql.Add('SELECT null,null,null, null, null, null,null, @saldo');
          Open;
        end;

        relConsestoque.qrCaixa.Caption:='Caixa: '+cbCaixa.Text+'      Período: '+DateToStr(txtdt1.Date)+' Á '+DateToStr(txtdt2.Date);
      end
      else
     if (cbCaixa.Text<>'')and(cbProdutos.Text<>'')and(cbCateg.Text='') then
      begin
        with relConsestoque.qrRelGeral do
        begin
          close;
          Sql.Clear;
          sql.add('SELECT obs,dataCadastro,caixa,descricao, produto, creditoQtd as credito, debitoQtd as debito,  saldo');
          sql.add('FROM (SELECT obs,dataCadastro,caixa,descricao,produto,creditoQtd,debitoQtd,@debito_credito := cd AS tipo,');
          sql.add('@saldo := IF(@debito_credito = 1, @saldo + creditoQtd, @saldo - debitoQtd) AS saldo');
          sql.add('FROM controleEstoque , (SELECT @debito_credito := 0, @saldo := 0) as vars where caixa='''+cbCaixa.Text+''' and produto='''+cbProdutos.text+'''  and dataCadastro>='''+convdt(DateToStr(txtdt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtdt2.Date))+'''and ativo=1     ORDER BY dataCadastro,produto asc desc) AS extrato');
          sql.add('union all');
          sql.Add('SELECT null,null,null, null, null, null,null, @saldo');

          Open;
        end;
        
        relConsestoque.qrCaixa.Caption:='Caixa: '+cbCaixa.Text+'      Período: '+DateToStr(txtdt1.Date)+' Á '+DateToStr(txtdt2.Date);
      end
      else
     if (cbCaixa.Text<>'')and(cbProdutos.Text<>'')and(cbCateg.Text<>'') then
      begin
        with relConsestoque.qrRelGeral do
        begin
          close;
          Sql.Clear;
          sql.add('SELECT obs,dataCadastro,caixa,descricao, produto, creditoQtd as credito, debitoQtd as debito,  saldo');
          sql.add('FROM (SELECT obs,dataCadastro,caixa,descricao,produto,creditoQtd,debitoQtd,@debito_credito := cd AS tipo,');
          sql.add('@saldo := IF(@debito_credito = 1, @saldo + creditoQtd, @saldo - debitoQtd) AS saldo');
          sql.add('FROM controleEstoque , (SELECT @debito_credito := 0, @saldo := 0) as vars where  dataCadastro>='''+convdt(DateToStr(txtdt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtdt2.Date))+'''and ativo=1    ORDER BY dataCadastro desc,produto asc) AS extrato');
          sql.add('union all');
          sql.Add('SELECT null,null,null, null, null, null,null, @saldo');

          Open;
        end;
        
        relConsestoque.qrCaixa.Caption:='Caixa: '+cbCaixa.Text+'      Período: '+DateToStr(txtdt1.Date)+' Á '+DateToStr(txtdt2.Date);

      end;
      if relConsEstoque.qrRelGeral.fieldbyname('dataCadastro').AsString <> '' then
      begin
        relConsestoque.Preview;
      end
      else
      begin
        ShowMessage('Não existe registro desta consulta');
      end;
  end
  else
  if (rbFMMD.Checked=true)and (cbTipo.Text<>'') then
  begin
    if cbTipo.Text='C' then
      begin
       relmd.QRGroup1.enabled := true;
       msql(relmd.qrRelGeral,'select  dataCadastro,descricao,origem,categoria,sum(credito)as credito from mov where dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''  and cd=''C'' group by categoria,origem,datacadastro,descricao order by categoria, datacadastro,credito asc',0,1);
       relmd.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
       relmd.QRLabel7.Caption:='Relatório FM / MD - Receitas';
       relMD.qrCaixa.Caption:='';
       relmd.Preview;
    end
    else
    begin
       relmd2.QRGroup1.enabled := true;
       msql(relmd2.qrRelGeral,'select  dataCadastro,descricao,origem,categoria,sum(debito)as debito from mov where dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''  and cd=''D'' group by categoria,origem,datacadastro,descricao order by categoria, datacadastro,debito asc',0,1);
       relmd2.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
       relmd2.QRLabel7.Caption:='Relatório FM / MD - Despesas';
       relmd2.Preview;
    end;
  end
  else

   if (rbFM.Checked=true)and (cbTipo.Text<>'') then
   begin
     if(cbCateg.Text<>'')and (cbOrig.Text<>'')then
     begin
       if cbTipo.Text='C' then
       begin
         relmd.QRGroup1.enabled := true;
         msql(relmd.qrRelGeral,'select  dataCadastro,descricao,origem,categoria,sum(credito)as credito from mov where dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and mov=''FM'' and categoria='''+cbCateg.Text+''' and origem='''+cbOrig.Text+''' and cd=''C'' group by categoria,origem,datacadastro,descricao order by categoria, datacadastro,credito asc',0,1);
         relmd.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
         relmd.QRLabel7.Caption:='Relatório Fechamento Mensal - Receitas';
         relMD.qrCaixa.Caption:='';
         relmd.Preview;
       end
       else
       begin
         relmd.QRGroup1.enabled := true;
         msql(relmd.qrRelGeral,'select  dataCadastro,descricao,origem,categoria,sum(debito)as credito from mov where dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and mov=''FM'' and categoria='''+cbCateg.Text+''' and origem='''+cbOrig.Text+'''   and cd=''D'' group by categoria,origem,datacadastro,descricao order by categoria, datacadastro,credito asc',0,1);
         relmd.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
         relmd.QRLabel7.Caption:='Relatório Fechamento Mensal - Despesas';
         relMD.qrCaixa.Caption:='';
         relmd.Preview;
       end;
     end
     else
     if(cbCateg.Text='')and (cbOrig.Text='')then
     begin
       if cbTipo.Text='C' then
       begin
         relmd.QRGroup1.enabled := true;
         msql(relmd.qrRelGeral,'select  dataCadastro,descricao,origem,categoria,sum(credito)as credito from mov where dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and mov=''FM''  and cd=''C'' group by categoria,origem,datacadastro,descricao order by categoria, datacadastro,credito asc',0,1);
         relmd.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
         relmd.QRLabel7.Caption:='Relatório Fechamento Mensal - Receitas';
         relMD.qrCaixa.Caption:='';
         relmd.Preview;
       end
       else
       begin
         relmd.QRGroup1.enabled := true;
         msql(relmd.qrRelGeral,'select  dataCadastro,descricao,origem,categoria,sum(debito)as credito from mov where dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and mov=''FM''   and cd=''D'' group by categoria,origem,datacadastro,descricao order by categoria, datacadastro,credito asc',0,1);
         relmd.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
         relmd.QRLabel7.Caption:='Relatório Fechamento Mensal - Despesas';
         relMD.qrCaixa.Caption:='';
         relmd.Preview;
       end;
     end
     else
     if(cbCateg.Text<>'')and (cbOrig.Text='')then
     begin
       if cbTipo.Text='C' then
       begin
         relmd.QRGroup1.enabled := true;
         msql(relmd.qrRelGeral,'select  dataCadastro,descricao,origem,categoria,sum(credito)as credito from mov where categoria='''+cbCateg.Text+'''and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and mov=''FM''  and cd=''C'' group by categoria,origem,datacadastro,descricao order by categoria, datacadastro,credito asc',0,1);
         relmd.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
         relmd.QRLabel7.Caption:='Relatório Fechamento Mensal - Receitas';
         relMD.qrCaixa.Caption:='';
       end
       else
       begin
         relmd.QRGroup1.enabled := true;
         msql(relmd.qrRelGeral,'select  dataCadastro,descricao,origem,categoria,sum(debito)as credito from mov where categoria='''+cbCateg.Text+'''and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and mov=''FM''   and cd=''D'' group by categoria,origem,datacadastro,descricao order by categoria, datacadastro,credito asc',0,1);
         relmd.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
         relmd.QRLabel7.Caption:='Relatório Fechamento Mensal - Despesas';
         relMD.qrCaixa.Caption:='';
       end;
       relmd.Preview;
     end
     else
     if(cbCateg.Text='')and (cbOrig.Text<>'')then
     begin
       if cbTipo.Text='C' then
       begin
         relmd.QRGroup1.enabled := true;
         msql(relmd.qrRelGeral,'select  dataCadastro,descricao,origem,categoria,sum(credito)as credito from mov where origem='''+cbOrig.Text+'''and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and mov=''FM''  and cd=''C'' group by categoria,origem,datacadastro,descricao order by categoria, datacadastro,credito asc',0,1);
         relmd.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
         relmd.QRLabel7.Caption:='Relatório Fechamento Mensal - Receitas';
         relMD.qrCaixa.Caption:='';
       end
       else
       begin
         relmd.QRGroup1.enabled := true;
         msql(relmd.qrRelGeral,'select  dataCadastro,descricao,origem,categoria,sum(debito)as credito from mov where origem='''+cbOrig.Text+'''and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and mov=''FM''   and cd=''D'' group by categoria,origem,datacadastro,descricao order by categoria, datacadastro,credito asc',0,1);
         relmd.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
         relmd.QRLabel7.Caption:='Relatório Fechamento Mensal - Despesas';
         relMD.qrCaixa.Caption:='';
       end;
       relmd.Preview;
     end
   end;
  if rbLucro.Checked=true then
  begin
    if(cbCaixa.Text='')and (cbCateg.Text='')and(cbProdutos.Text='')then
    begin
      with relLucro.qrRelLucro do
      begin
        Close;
        SQL.Clear;
        SQL.Add('select sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto)) AS desconto,');
        SQL.Add('r.produto,r.precoCompra as precoCompra,r.precoVenda as precoVenda,');
        SQL.Add('SUM(r.peso) as peso,SUM(r.quantidade) as quantidade,');
        SQL.Add('sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra))as ttcp');
        SQL.Add(',sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda))-sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto)) as ttvd,');
        SQL.Add('sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda))');
        SQL.Add('- sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto))');
        SQL.Add('- sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra))as lucro,');
        SQL.Add('((r.precoVenda - r.precoCompra)/r.precoCompra)*100 as marg');
        SQL.Add('from itens_vendas r inner join vendas v on r.id_vendas=v.id where v.ativo=1 and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
        SQL.Add('group by r.produto');
        Open;
        msql(qrM,'select sum(((r.precoVenda - r.precoCompra)/r.precoCompra)*100) / count(r.id) as marg from itens_vendas r inner join vendas v on r.id_vendas=v.id where v.ativo=1 and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''',0,1);
        marg:=qrM.fieldbyname('marg').asstring;
        if marg='' then begin marg:='0'; end;
        relLucro.media.caption:='Média Margem '+FormatFloat('0.00',StrToFloat(marg))+'%';
        relLucro.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
        relLucro.qrCaixa.Caption:='Caixa: TODOS';
           relLucro.QRLabel7.Caption:='Relatório de Vendas / Lucro Diário';
        relLucro.Preview;
          end;
      end
      else
    if(cbCaixa.Text<>'')and (cbCateg.Text='')and(cbProdutos.Text='')then
    begin
      with relLucro.qrRelLucro do
      begin
        Close;
        SQL.Clear;
        SQL.Add('select sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto)) AS desconto,');
        SQL.Add('r.produto,r.precoCompra as precoCompra,r.precoVenda as precoVenda,');
        SQL.Add('SUM(r.peso) as peso,SUM(r.quantidade) as quantidade,');
        SQL.Add('sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra))as ttcp');
        SQL.Add(',sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda))-sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto)) as ttvd,');
        SQL.Add('sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda))');
        SQL.Add('- sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto))');
        SQL.Add('- sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra))as lucro,');
        SQL.Add('((r.precoVenda - r.precoCompra)/r.precoCompra)*100 as marg');
        SQL.Add('from itens_vendas r inner join vendas v on r.id_vendas=v.id where v.ativo=1 and v.caixa='''+cbCaixa.Text+''' and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
        SQL.Add('group by r.produto');
        Open;
        msql(qrM,'select sum(((r.precoVenda - r.precoCompra)/r.precoCompra)*100) / count(r.id) as marg from itens_vendas r inner join vendas v on r.id_vendas=v.id where v.ativo=1 and v.caixa='''+cbCaixa.Text+''' and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''',0,1);
        marg:=qrM.fieldbyname('marg').asstring;
        if marg='' then begin marg:='0'; end;
        relLucro.media.caption:='Média Margem '+FormatFloat('0.00',StrToFloat(marg))+'%';
        relLucro.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
        relLucro.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
           relLucro.QRLabel7.Caption:='Relatório de Vendas / Lucro Diário';
        relLucro.Preview;
          end;
      end
      else
    if(cbCaixa.Text<>'')and (cbCateg.Text<>'')and(cbProdutos.Text<>'')then
    begin
      with relLucro.qrRelLucro do
      begin
        Close;
        SQL.Clear;
        SQL.Add('select sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto)) AS desconto,');
        SQL.Add('r.produto,r.precoCompra as precoCompra,r.precoVenda as precoVenda,');
        SQL.Add('SUM(r.peso) as peso,SUM(r.quantidade) as quantidade,');
        SQL.Add('sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra))as ttcp');
        SQL.Add(',sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda))-sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto)) as ttvd,');
        SQL.Add('sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda))');
        SQL.Add('- sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto))');
        SQL.Add('- sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra))as lucro,');
        SQL.Add('((r.precoVenda - r.precoCompra)/r.precoCompra)*100 as marg');
        SQL.Add('from itens_vendas r inner join vendas v on r.id_vendas=v.id inner join produto p on p.descricao=r.produto inner join categoria c on p.id_categoria = c.id  where v.ativo=1 and v.caixa='''+cbCaixa.Text+''' and p.descricao='''+cbProdutos.Text+''' and c.descricao='''+cbCateg.Text+''' and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
        SQL.Add('group by r.produto');
        Open;

      end;
    with qrM do
      begin
        Close;
        SQL.Clear;
        SQL.Add('select sum(((r.precoVenda - r.precoCompra)/r.precoCompra)*100) / count(r.id) as marg from itens_vendas r inner join vendas v on r.id_vendas=v.id inner join produto p on p.descricao=r.produto');
        SQL.Add('inner join categoria c on p.id_categoria = c.id  where v.ativo=1 and v.caixa='''+cbCaixa.Text+''' and p.descricao='''+cbProdutos.Text+''' and c.descricao='''+cbCateg.Text+''' and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
       Open;

      end;

        marg:=qrM.fieldbyname('marg').asstring;
        if marg='' then begin marg:='0'; end;
        relLucro.media.caption:='Média Margem '+FormatFloat('0.00',StrToFloat(marg))+'%';
        relLucro.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
        relLucro.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
           relLucro.QRLabel7.Caption:='Relatório de Vendas / Lucro Diário';
        relLucro.Preview;

    end
  else
    if(cbCaixa.Text='')and (cbCateg.Text<>'')and(cbProdutos.Text='')then
    begin
      with relLucro.qrRelLucro do
      begin
        Close;
        SQL.Clear;
        SQL.Add('select sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto)) AS desconto,');
        SQL.Add('r.produto,r.precoCompra as precoCompra,r.precoVenda as precoVenda,');
        SQL.Add('SUM(r.peso) as peso,SUM(r.quantidade) as quantidade,');
        SQL.Add('sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra))as ttcp');
        SQL.Add(',sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda))-sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto)) as ttvd,');
        SQL.Add('sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda))');
        SQL.Add('- sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto))');
        SQL.Add('- sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra))as lucro,');
        SQL.Add('((r.precoVenda - r.precoCompra)/r.precoCompra)*100 as marg');
        SQL.Add('from itens_vendas r inner join vendas v on r.id_vendas=v.id inner join produto p on p.descricao=r.produto inner join categoria c on p.id_categoria = c.id  where v.ativo=1 and  c.descricao='''+cbCateg.Text+''' and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
        SQL.Add('group by r.produto');
        Open;

      end;
    with qrM do
      begin
        Close;
        SQL.Clear;
        SQL.Add('select sum(((r.precoVenda - r.precoCompra)/r.precoCompra)*100) / count(r.id) as marg from itens_vendas r inner join vendas v on r.id_vendas=v.id inner join produto p on p.descricao=r.produto');
        SQL.Add('inner join categoria c on p.id_categoria = c.id  where v.ativo=1 and  c.descricao='''+cbCateg.Text+''' and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
       Open;

      end;

        marg:=qrM.fieldbyname('marg').asstring;
        if marg='' then begin marg:='0'; end;
        relLucro.media.caption:='Média Margem '+FormatFloat('0.00',StrToFloat(marg))+'%';
        relLucro.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
        relLucro.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
           relLucro.QRLabel7.Caption:='Relatório de Vendas / Lucro Diário';
        relLucro.Preview;
  end
  else
    if(cbCaixa.Text<>'')and (cbCateg.Text<>'')and(cbProdutos.Text='')then
    begin
      with relLucro.qrRelLucro do
      begin
        Close;
        SQL.Clear;
        SQL.Add('select sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto)) AS desconto,');
        SQL.Add('r.produto,r.precoCompra as precoCompra,r.precoVenda as precoVenda,');
        SQL.Add('SUM(r.peso) as peso,SUM(r.quantidade) as quantidade,');
        SQL.Add('sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra))as ttcp');
        SQL.Add(',sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda))-sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto)) as ttvd,');
        SQL.Add('sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda))');
        SQL.Add('- sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto))');
        SQL.Add('- sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra))as lucro,');
        SQL.Add('((r.precoVenda - r.precoCompra)/r.precoCompra)*100 as marg');
        SQL.Add('from itens_vendas r inner join vendas v on r.id_vendas=v.id inner join produto p on p.descricao=r.produto inner join categoria c on p.id_categoria = c.id  where v.ativo=1 and v.caixa='''+cbCaixa.Text+''' and  c.descricao='''+cbCateg.Text+''' and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
        SQL.Add('group by r.produto');
        Open;

      end;
    with qrM do
      begin
        Close;
        SQL.Clear;
        SQL.Add('select sum(((r.precoVenda - r.precoCompra)/r.precoCompra)*100) / count(r.id) as marg from itens_vendas r inner join vendas v on r.id_vendas=v.id inner join produto p on p.descricao=r.produto');
        SQL.Add('inner join categoria c on p.id_categoria = c.id  where v.ativo=1 and v.caixa='''+cbCaixa.Text+''' and c.descricao='''+cbCateg.Text+''' and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
       Open;

      end;

        marg:=qrM.fieldbyname('marg').asstring;
        if marg='' then begin marg:='0'; end;
        relLucro.media.caption:='Média Margem '+FormatFloat('0.00',StrToFloat(marg))+'%';
        relLucro.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
        relLucro.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
           relLucro.QRLabel7.Caption:='Relatório de Vendas / Lucro Diário';
        relLucro.Preview;

    end
  else
    if(cbCaixa.Text='')and (cbCateg.Text='')and(cbProdutos.Text<>'')then
    begin
      with relLucro.qrRelLucro do
      begin
        Close;
        SQL.Clear;
        SQL.Add('select sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto)) AS desconto,');
        SQL.Add('r.produto,r.precoCompra as precoCompra,r.precoVenda as precoVenda,');
        SQL.Add('SUM(r.peso) as peso,SUM(r.quantidade) as quantidade,');
        SQL.Add('sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra))as ttcp');
        SQL.Add(',sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda))-sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto)) as ttvd,');
        SQL.Add('sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda))');
        SQL.Add('- sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto))');
        SQL.Add('- sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra))as lucro,');
        SQL.Add('((r.precoVenda - r.precoCompra)/r.precoCompra)*100 as marg');
        SQL.Add('from itens_vendas r inner join vendas v on r.id_vendas=v.id inner join produto p on p.descricao=r.produto inner join categoria c on p.id_categoria = c.id  where v.ativo=1 and  r.produto='''+cbProdutos.Text+''' and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
        SQL.Add('group by r.produto');
        Open;

      end;
    with qrM do
      begin
        Close;
        SQL.Clear;
        SQL.Add('select sum(((r.precoVenda - r.precoCompra)/r.precoCompra)*100) / count(r.id) as marg from itens_vendas r inner join vendas v on r.id_vendas=v.id inner join produto p on p.descricao=r.produto');
        SQL.Add('inner join categoria c on p.id_categoria = c.id  where v.ativo=1 and p.descricao='''+cbProdutos.Text+''' and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
       Open;

      end;

        marg:=qrM.fieldbyname('marg').asstring;
        if marg='' then begin marg:='0'; end;
        relLucro.media.caption:='Média Margem '+FormatFloat('0.00',StrToFloat(marg))+'%';
        relLucro.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
        relLucro.qrCaixa.Caption:='Caixa: Todos';
           relLucro.QRLabel7.Caption:='Relatório de Vendas / Lucro Diário';
        relLucro.Preview;

    end;
  end;
  if rbGeral.Checked=true then
  begin
    if (cbCaixa.Text='')and(cbOrig.Text='')then
    begin
      with  relGeral7.qrRelGeral do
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
      end;
      //SALDO anterior
      msql(qr,'select sum(credito)-sum(debito) as saldAntmov from mov where ativo=1 and dataCadastro<'''+convdt(DateToStr(txtDt1.Date))+'''  and categoria<>''TRANSF.RECURSOS''',0,1);
      saldAntMov:=qr.fieldbyname('saldAntmov').AsString;
      if saldAntMov='' then saldAntMov:='0';

      msql(qr,'select sum(v.total) as saldAntV from vendas v inner join formapgto f on v.id=f.id_vendas where f.forma=''DINHEIRO'' and v.ativo=1 and v.dataCadastro<'''+convdt(DateToStr(txtDt1.Date))+''' ',0,1);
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
        Sql.add('FROM pagamentos v WHERE v.caixa='''+cbCaixa.Text+''' and forma=''DINHEIRO'' AND ativo=1 and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' GROUP BY caixa');
        Open;
      end;
      //SALDO anterior
      msql(qr,'select sum(credito)-sum(debito) as saldAntmov from mov where caixa='''+cbCaixa.Text+''' and ativo=1 and dataCadastro<'''+convdt(DateToStr(txtDt1.Date))+'''  and categoria<>''TRANSF.RECURSOS''',0,1);
      saldAntMov:=qr.fieldbyname('saldAntmov').AsString;
      if saldAntMov='' then saldAntMov:='0';

      msql(qr,'select sum(v.total) as saldAntV from vendas v inner join formapgto f on v.id=f.id_vendas where v.caixa='''+cbCaixa.Text+''' and v.ativo=1 and v.dataCadastro<'''+convdt(DateToStr(txtDt1.Date))+''' ',0,1);
      saldAntV:=qr.fieldbyname('saldAntV').AsString;
      if saldAntV='' then saldAntV:='0';

      msql(qr,'select sum(v.valor) as saldAntRF from pagamentos v where v.caixa='''+cbCaixa.Text+''' and v.ativo=1 and v.forma=''DINHEIRO'' and v.dataCadastro<'''+convdt(DateToStr(txtDt1.Date))+''' ',0,1);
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
  end;
  if (rbMD.Checked=true)and (cbTipo.Text<>'') then
   begin
     if(cbCaixa.Text<>'')and (cbCateg.Text<>'')then
     begin
       if cbTipo.Text='C' then
       begin
         relmd.QRGroup1.enabled := true;
         msql(relmd.qrRelGeral,'select  dataCadastro,descricao,origem,categoria,sum(credito)as credito from mov where caixa='''+cbCaixa.Text+''' and categoria='''+cbCateg.Text+''' and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and categoria<>''TRANSF.RECURSOS'' and mov=''MD''  and cd=''C'' group by categoria,origem,datacadastro,descricao order by categoria, datacadastro,credito asc',0,1);
         relmd.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
         relmd.QRLabel7.Caption:='Relatório Movimento Diversos - Receitas';
         relMD.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
         relmd.Preview;
       end
       else
       begin
         relmd.QRGroup1.enabled := true;
         msql(relmd.qrRelGeral,'select  dataCadastro,descricao,origem,categoria,sum(debito)as credito from mov where caixa='''+cbCaixa.Text+''' and categoria='''+cbCateg.Text+''' and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and mov=''MD'' and categoria<>''TRANSF.RECURSOS''  and cd=''D'' group by categoria,origem,datacadastro,descricao order by categoria, datacadastro,credito asc',0,1);
         relmd.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
         relmd.QRLabel7.Caption:='Relatório Movimento Diversos - Despesas';
         relMD.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
         relmd.Preview;
       end;

     end
     else
     if(cbCaixa.Text='')and (cbCateg.Text='')then
     begin
       if cbTipo.Text='C' then
       begin
         relmd.QRGroup1.enabled := true;
         msql(relmd.qrRelGeral,'select  dataCadastro,descricao,origem,categoria,sum(credito)as credito from mov where dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and mov=''MD'' and categoria<>''TRANSF.RECURSOS''  and cd=''C'' group by categoria,origem,datacadastro,descricao order by categoria, datacadastro,credito asc',0,1);
         relmd.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
         relmd.QRLabel7.Caption:='Relatório Movimento Diversos - Receitas';
         relMD.qrCaixa.Caption:='';
         relmd.Preview;
       end
       else
       begin
         relmd.QRGroup1.enabled := true;
         msql(relmd.qrRelGeral,'select  dataCadastro,descricao,origem,categoria,sum(debito)as credito from mov where dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and mov=''MD'' and categoria<>''TRANSF.RECURSOS''  and cd=''D'' group by categoria,origem,datacadastro,descricao order by categoria, datacadastro,credito asc',0,1);
         relmd.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
         relmd.QRLabel7.Caption:='Relatório Movimento Diversos - Despesas';
         relMD.qrCaixa.Caption:='';
         relmd.Preview;
       end;

     end
     else
     if(cbCaixa.Text<>'')and (cbCateg.Text='')then
     begin
       if cbTipo.Text='C' then
       begin
         relmd.QRGroup1.enabled := true;
         msql(relmd.qrRelGeral,'select  dataCadastro,descricao,origem,categoria,sum(credito)as credito from mov where caixa='''+cbCaixa.Text+'''and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and mov=''MD'' and categoria<>''TRANSF.RECURSOS''  and cd=''C'' group by categoria,origem,datacadastro,descricao order by categoria, datacadastro,credito asc',0,1);
         relmd.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
         relmd.QRLabel7.Caption:='Relatório Movimento Diversos - Receitas';
         relMD.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
       end
       else
       begin
         relmd.QRGroup1.enabled := true;
         msql(relmd.qrRelGeral,'select  dataCadastro,descricao,origem,categoria,sum(debito)as credito from mov where caixa='''+cbCaixa.Text+'''and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and mov=''MD'' and categoria<>''TRANSF.RECURSOS''  and cd=''D'' group by categoria,origem,datacadastro,descricao order by categoria, datacadastro,credito asc',0,1);
         relmd.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
         relmd.QRLabel7.Caption:='Relatório Movimento Diversos - Despesas';
         relMD.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
       end;
       relmd.Preview;
     end
     else
     if(cbCateg.Text<>'')and (cbCaixa.Text='')then
     begin
       if cbTipo.Text='C' then
       begin
         relmd.QRGroup1.enabled := true;
         msql(relmd.qrRelGeral,'select  dataCadastro,descricao,origem,categoria,sum(credito)as credito from mov where dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and mov=''MD'' and categoria='''+cbCateg.Text+''' and categoria<>''TRANSF.RECURSOS''  and cd=''C'' group by categoria,origem,datacadastro,descricao order by categoria, datacadastro,credito asc',0,1);
         relmd.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
         relmd.QRLabel7.Caption:='Relatório Movimento Diversos - Receitas';
         relMD.qrCaixa.Caption:='';
       end
       else
       begin
         relmd.QRGroup1.enabled := true;
         msql(relmd.qrRelGeral,'select  dataCadastro,descricao,origem,categoria,sum(debito)as credito from mov where  dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and mov=''MD'' and categoria='''+cbCateg.Text+''' and categoria<>''TRANSF.RECURSOS''  and cd=''D'' group by categoria,origem,datacadastro,descricao order by categoria, datacadastro,credito asc',0,1);
         relmd.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
         relmd.QRLabel7.Caption:='Relatório Movimento Diversos - Despesas';
         relMD.qrCaixa.Caption:='';
       end;
       relmd.Preview;
     end;
   end;
   x:
end;

procedure TpreRel.FormShow(Sender: TObject);
begin
  txtDt1.Date:=StartOfTheMonth(Date);
  txtdt2.Date:=UltimoDiaMes(now);
  CarregarCaixasCombo(cbCaixa,qrCaix);
end;

procedure TpreRel.rbLucroClick(Sender: TObject);
begin
  Button1.Click;
  cbCaixa.Enabled:=true;
  cbCateg.Enabled:=true;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=true;
  cbTipo.Enabled:=false;
  carregarCategoria('PR');
  msql(qrCombo2,'select descricao from produto  order by descricao asc',0,1);
  cbProdutos.Items.Clear;
  cbProdutos.Items.Add('');
  with qrCombo2 do
    begin
      while not qrCombo2.Eof do
        begin
          cbProdutos.Items.Add(qrCombo2.fieldbyname('descricao').AsString);
          qrCombo2.Next;
        end;
    end;
    cbCliente.Enabled:=false;
end;

procedure TpreRel.carregarCategoria(tipo: string);
begin
  msql(qrCombo,'select descricao from categoria where tipo='''+tipo+''' order by descricao asc',0,1);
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

procedure TpreRel.rbMDClick(Sender: TObject);
begin
  Button1.Click;
  cbCaixa.Enabled:=true;
  cbCateg.Enabled:=true;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=false;
  cbTipo.Enabled:=true;
  carregarParametros('CMD');
  cbCliente.Enabled:=false;
  cbTipo.ItemIndex:=1;
end;

procedure TpreRel.rbFMClick(Sender: TObject);
begin
  Button1.Click;
  cbCaixa.Enabled:=false;
  cbCateg.Enabled:=true;
  cbOrig.Enabled:=true;
  cbProdutos.Enabled:=false;
  cbTipo.Enabled:=true;
  carregarParametros('OFM');
  carregarParametros('CFM');
  cbCliente.Enabled:=false;
  cbTipo.ItemIndex:=1;
end;

procedure TpreRel.carregarParametros(tipo: string);
begin
  if tipo='CMD' then
  begin
    msql(qrCombo,'select descricao from parametros where tipo='''+tipo+''' order by descricao asc',0,1);
    cbCateg.Items.Clear;
    cbCateg.Items.Add('');
    cbCateg.Items.Add('TRANSF.RECURSOS');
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
    msql(qrCombo,'select descricao from parametros where tipo='''+tipo+''' order by descricao asc',0,1);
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
    msql(qrCombo,'select descricao from parametros where tipo='''+tipo+''' order by descricao asc',0,1);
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
  end
end;

procedure TpreRel.rbEstoqueClick(Sender: TObject);
begin
  Button1.Click;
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
    msql(qrCombo,'select descricao from produto order by descricao asc',0,1);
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

procedure TpreRel.rbProdutosClick(Sender: TObject);
begin
  Button1.Click;
  cbCaixa.Enabled:=true;
  cbCateg.Enabled:=false;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=true;
  cbTipo.Enabled:=false;
  cbCliente.Enabled:=false;
  msql(qrCombo2,'select descricao from produto  order by descricao asc',0,1);
  cbProdutos.Items.Clear;
  cbProdutos.Items.Add('');
  with qrCombo2 do
    begin
      while not qrCombo2.Eof do
        begin
          cbProdutos.Items.Add(qrCombo2.fieldbyname('descricao').AsString);
          qrCombo2.Next;
        end;
    end;
end;

procedure TpreRel.rbPgFiadoClick(Sender: TObject);
begin
  Button1.Click;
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

procedure TpreRel.Button1Click(Sender: TObject);
begin
  cbCaixa.ItemIndex:=-1;
  cbCateg.ItemIndex:=-1;
  cbProdutos.ItemIndex:=-1;
  cbOrig.ItemIndex:=-1;
  cbTipo.ItemIndex:=-1;
end;

procedure TpreRel.rbFiadoAbertoClick(Sender: TObject);
begin
  Button1.Click;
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

procedure TpreRel.rbTransfRecursoClick(Sender: TObject);
begin
  cbCaixa.Enabled:=true;
  cbCateg.Enabled:=false;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=false;
  cbTipo.Enabled:=true;
  cbCliente.Enabled:=false;
end;

procedure TpreRel.rbGeralClick(Sender: TObject);
begin
  Button1.Click;
  cbCaixa.Enabled:=true;
  cbCateg.Enabled:=false;
  cbOrig.Enabled:=true;
  cbProdutos.Enabled:=false;
  cbTipo.Enabled:=false;
  carregarParametros('OFM');
  cbCliente.Enabled:=false;
end;

procedure TpreRel.rbFMMDClick(Sender: TObject);
begin
  Button1.Click;
  cbCaixa.Enabled:=false;
  cbCateg.Enabled:=true;
  cbOrig.Enabled:=true;
  cbProdutos.Enabled:=false;
  cbTipo.Enabled:=true;
  carregarParametros('CMD');
  carregarParametros('CFM');
  cbCliente.Enabled:=false;
  cbTipo.ItemIndex:=1;
end;

procedure TpreRel.rbVDescClick(Sender: TObject);
begin
  Button1.Click;
  cbCaixa.Enabled:=true;
  cbCateg.Enabled:=true;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=true;
  cbTipo.Enabled:=false;
  carregarCategoria('PR');
  msql(qrCombo2,'select descricao from produto  order by descricao asc',0,1);
  cbProdutos.Items.Clear;
  cbProdutos.Items.Add('');
  with qrCombo2 do
    begin
      while not qrCombo2.Eof do
        begin
          cbProdutos.Items.Add(qrCombo2.fieldbyname('descricao').AsString);
          qrCombo2.Next;
        end;
    end;
    cbCliente.Enabled:=false;
end;

procedure TpreRel.rbVendasDescontoClick(Sender: TObject);
begin
  Button1.Click;
  cbCaixa.Enabled:=true;
  cbCateg.Enabled:=false;
  cbOrig.Enabled:=false;
  cbProdutos.Enabled:=false;
  cbTipo.Enabled:=false;
  carregarCategoria('PR');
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
    cbCliente.Enabled:=true;
end;

end.
