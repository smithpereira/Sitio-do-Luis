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
    rbFMMD: TRadioButton;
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
    Button3: TButton;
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
    procedure Button3Click(Sender: TObject);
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
  uRelConsEstoqye, uRelFiadoAberto,
  uRelTransfRecurso, urelGeral5, uRelGeral3;

{$R *.dfm}

procedure TpreRel.Fechar1Click(Sender: TObject);
begin
close;
end;

procedure TpreRel.Button2Click(Sender: TObject);
var marg:string;
begin
  
 if rbTransfRecurso.Checked=true then
  begin
    if(cbCaixa.Text<>'')and (cbTipo.Text<>'')then
    begin
      if cbTipo.Text='C' then
        begin
         msql(relTransfRecurso.qrRelGeral,'select  dataCadastro,hora,descricao,id_usuario as usuario,sum(credito)as valor from mov where dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and caixa='''+cbCaixa.Text+'''  and cd=''C'' and ativo=1 and categoria=''TRANSF.RECURSOS'' group by  dataCadastro,hora,descricao,usuario order by datacadastro,hora asc',0,1);
         relTransfRecurso.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
         relTransfRecurso.QRLabel7.Caption:='Relatório de Transferência de Recursos - Receitas';
         relTransfRecurso.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
         relTransfRecurso.Preview;
      end
      else
      begin
         msql(relTransfRecurso.qrRelGeral,'select  dataCadastro,hora,descricao,id_usuario as usuario,sum(debito)as valor from mov where dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and caixa='''+cbCaixa.Text+''' and cd=''D'' and ativo=1 and categoria=''TRANSF.RECURSOS'' group by  dataCadastro,hora,descricao,usuario order by datacadastro,hora asc',0,1);
         relTransfRecurso.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
         relTransfRecurso.QRLabel7.Caption:='Relatório de Transferência de Recursos - Despesas';
         relTransfRecurso.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
         relTransfRecurso.Preview;
      end;
    end
    else
    if(cbCaixa.Text='')and (cbTipo.Text<>'')then
    begin
      if cbTipo.Text='C' then
        begin
         msql(relTransfRecurso.qrRelGeral,'select  dataCadastro,hora,descricao,id_usuario as usuario,sum(credito)as valor from mov where dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''  and cd=''C'' and ativo=1 and categoria=''TRANSF.RECURSOS'' group by  dataCadastro,hora,descricao,usuario order by datacadastro,hora asc',0,1);
         relTransfRecurso.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
         relTransfRecurso.QRLabel7.Caption:='Relatório de Transferência de Recursos - Receitas';
         relTransfRecurso.qrCaixa.Caption:='Caixa: TODOS';
         relTransfRecurso.Preview;
      end
      else
      begin
         msql(relTransfRecurso.qrRelGeral,'select  dataCadastro,hora,descricao,id_usuario as usuario,sum(debito)as valor from mov where dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''  and cd=''D'' and ativo=1 and categoria=''TRANSF.RECURSOS'' group by  dataCadastro,hora,descricao,usuario order by datacadastro,hora asc',0,1);
         relTransfRecurso.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
         relTransfRecurso.QRLabel7.Caption:='Relatório de Transferência de Recursos - Despesas';
         relTransfRecurso.qrCaixa.Caption:='Caixa: TODOS';
         relTransfRecurso.Preview;
      end;
    end;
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
        Sql.Add('select c.nome,sum(f.valor) from vendas v on v.id=f.id_vendas)as total,sum(p.valor)as parcial,sum(f.valor)-sum(p.valor)as devedor from formapgto f') ;
        Sql.add('inner join cliente c on v.id_cliente=c.id');
        Sql.add('inner join pagamentos p on p.id_cliente=c.id');
        Sql.add('where f.forma=''FIADO'' AND v.ativo=1 group by c.nome order by c.nome');
        Open;
       end;
       relFiadoAberto.qrCaixa.Caption:='Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
       relFiadoAberto.Preview;
    end
    else
    begin
      with relPagamentosCliente.qrRelGeral do
      begin
        close;
        Sql.Clear;
        Sql.Add('select sum(f.valor)as fiado from formapgto f') ;
        Sql.add('inner join vendas v on v.id=f.id_vendas');
        Sql.add('inner join cliente c on v.id_cliente=c.id');
        Sql.add('where f.forma=''FIADO'' and c.nome='''+cbCliente.Text+'''');
        Open;
       end;
       relPagamentosCliente.qrCaixa.Caption:='Cliente: '+cbCliente.Text+'       Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
       relPagamentosCliente.Preview;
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
          SQL.Add('group by r.produto ');
          Open;
        msql(qrM,'select sum(((r.precoVenda - r.precoCompra)/r.precoCompra)*100) / count(r.id) as marg from itens_vendas r inner join vendas v on r.id_vendas=v.id where r.desconto>0 and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''',0,1);
                marg:=qrM.fieldbyname('marg').asstring;
        if marg='' then begin marg:='0'; end;
        relLucro.media.caption:='Média Margem '+FormatFloat('0.00',StrToFloat(marg))+'%';relLucro.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
          relLucro.qrCaixa.Caption:='Caixa: TODOS';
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
          SQL.Add('group by r.produto');
          Open;
        msql(qrM,'select sum(((r.precoVenda - r.precoCompra)/r.precoCompra)*100) / count(r.id) as marg from itens_vendas r,vendas v,produto p,categoria c where r.desconto>0 and v.caixa='''+cbCaixa.Text+''' and c.descricao='''+cbCateg.Text+''' and p.id_categoria=c.id and r.produto=p.descricao and r.id_vendas=v.id and  v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''',0,1);
               marg:=qrM.fieldbyname('marg').asstring;
        if marg='' then begin marg:='0'; end;
        relLucro.media.caption:='Média Margem '+FormatFloat('0.00',StrToFloat(marg))+'%';
          relLucro.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
        //  TNumericField(relLucro.qrRelLucro.FieldByName('quantidade')).DisplayFormat := '0.00';
          relLucro.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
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
          SQL.Add('group by r.produto');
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
          SQL.Add('group by r.produto');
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
  if (cbCaixa.Text='')and(cbProdutos.Text='') then
  begin
    with relConsestoque2.qrRelGeral do
    begin
      close;
      Sql.Clear;
      Sql.add('SELECT produto,SUM(creditoQtd)-sum(debitoQtd) AS qtd,SUM(creditoPeso)-sum(debitoPeso) AS peso  from controleEstoque group by produto order by produto asc');
      Open;
    end;
    relConsestoque2.qrCaixa.Caption:='TODOS';
  end
  else
  if (cbCaixa.Text<>'')and(cbProdutos.Text='') then
  begin
    with relConsestoque2.qrRelGeral do
    begin
      close;
      Sql.Clear;
      Sql.add('SELECT produto,SUM(creditoQtd)-sum(debitoQtd) AS qtd,SUM(creditoPeso)-sum(debitoPeso) AS peso from controleEstoque where caixa='''+cbCaixa.Text+''' group by produto order by produto asc');
      Open;
    end;
    relConsestoque2.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
  end
  else
  if (cbCaixa.Text<>'')and(cbProdutos.Text<>'') then
  begin
    with relConsestoque2.qrRelGeral do
    begin
      close;
      Sql.Clear;
      Sql.add('SELECT produto,SUM(creditoQtd)-sum(debitoQtd) AS qtd,SUM(creditoPeso)-sum(debitoPeso) AS peso from controleEstoque where produto='''+cbProdutos.Text+''' group by produto order by produto asc');
      Open;
    end;
    relConsestoque2.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
  end;
 relConsestoque2.Preview;
  end
  else
  if rbEstoque.Checked=true then
  begin
    if (cbCaixa.Text<>'')and(cbCateg.Text<>'') then
      begin
        with relConsestoque.qrRelGeral do
        begin
          close;
          Sql.Clear;
          sql.add('SELECT dataCadastro,caixa,descricao, produto, creditoQtd as credito, debitoQtd as debito,  saldo');
          sql.add('FROM (SELECT dataCadastro,caixa,descricao,produto,creditoQtd,debitoQtd,@debito_credito := cd AS tipo,');
          sql.add('@saldo := IF(@debito_credito = 1, @saldo + creditoQtd, @saldo - debitoQtd) AS saldo');
          sql.add('FROM controleEstoque , (SELECT @debito_credito := 0, @saldo := 0) as vars where caixa='''+cbCaixa.Text+''' and descricao='''+cbCateg.Text+''' and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''     ORDER BY caixa,produto,descricao) AS extrato');
          sql.add('union all');
          sql.Add('SELECT null,null, null, null, null,null, @saldo');
          Open;
        end;
        relConsestoque.qrCaixa.Caption:='Caixa: '+cbCaixa.Text+'      Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
        relConsestoque.Preview;
      end
      else
     if (cbCaixa.Text<>'')and(cbProdutos.Text<>'') then
      begin
        with relConsestoque.qrRelGeral do
        begin
          close;
          Sql.Clear;
          sql.add('SELECT dataCadastro,caixa,descricao, produto, creditoQtd as credito, debitoQtd as debito,  saldo');
          sql.add('FROM (SELECT dataCadastro,caixa,descricao,produto,creditoQtd,debitoQtd,@debito_credito := cd AS tipo,');
          sql.add('@saldo := IF(@debito_credito = 1, @saldo + creditoQtd, @saldo - debitoQtd) AS saldo');
          sql.add('FROM controleEstoque , (SELECT @debito_credito := 0, @saldo := 0) as vars where caixa='''+cbCaixa.Text+''' and produto='''+cbProdutos.text+'''  and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''     ORDER BY caixa,produto,descricao) AS extrato');
          sql.add('union all');
          sql.Add('SELECT null,null, null, null, null,null, @saldo');

          Open;
        end;
        relConsestoque.qrCaixa.Caption:='Caixa: '+cbCaixa.Text+'      Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
        relConsestoque.Preview;
      end
      else
     if (cbCaixa.Text<>'')and(cbProdutos.Text<>'')and(cbCateg.Text<>'') then
      begin
        with relConsestoque.qrRelGeral do
        begin
          close;
          Sql.Clear;
          sql.add('SELECT dataCadastro,caixa,descricao, produto, creditoQtd as credito, debitoQtd as debito,  saldo');
          sql.add('FROM (SELECT dataCadastro,caixa,descricao,produto,creditoQtd,debitoQtd,@debito_credito := cd AS tipo,');
          sql.add('@saldo := IF(@debito_credito = 1, @saldo + creditoQtd, @saldo - debitoQtd) AS saldo');
          sql.add('FROM controleEstoque , (SELECT @debito_credito := 0, @saldo := 0) as vars where  dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''    ORDER BY caixa,produto,descricao) AS extrato');
          sql.add('union all');
          sql.Add('SELECT null,null, null, null, null,null, @saldo');

          Open;
        end;
        relConsestoque.qrCaixa.Caption:='Caixa: '+cbCaixa.Text+'      Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
        relConsestoque.Preview;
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
        SQL.Add(',sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda))as ttvd,');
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
        SQL.Add('from itens_vendas r,vendas v,produto p,categoria c where v.ativo=1 and v.caixa='''+cbCaixa.Text+''' and c.descricao='''+cbCateg.Text+''' and p.id_categoria=c.id and r.produto=p.descricao and r.id_vendas=v.id and  v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
        SQL.Add('group by r.produto');
        Open;
        relLucro.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
        msql(qrM,'select sum(((r.precoVenda - r.precoCompra)/r.precoCompra)*100) / count(r.id) as marg from itens_vendas r,vendas v,produto p,categoria c where v.ativo=1 and v.caixa='''+cbCaixa.Text+''' and c.descricao='''+cbCateg.Text+''' and p.id_categoria=c.id and r.produto=p.descricao and r.id_vendas=v.id and  v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''',0,1);
        marg:=qrM.fieldbyname('marg').asstring;
        if marg='' then begin marg:='0'; end;
        relLucro.media.caption:='Média Margem '+FormatFloat('0.00',StrToFloat(marg))+'%';
        relLucro.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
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
        SQL.Add('from itens_vendas r,vendas v,produto p,categoria c where v.ativo=1 and v.caixa='''+cbCaixa.Text+'''  and p.id_categoria=c.id and r.produto=p.descricao and r.id_vendas=v.id and  v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
        SQL.Add('group by r.produto');
        Open;
        relLucro.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
        msql(qrM,'select sum(((r.precoVenda - r.precoCompra)/r.precoCompra)*100) / count(r.id) as marg from itens_vendas r,vendas v,produto p,categoria c where v.ativo=1 and v.caixa='''+cbCaixa.Text+'''  and p.id_categoria=c.id and r.produto=p.descricao and r.id_vendas=v.id and  v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''',0,1);
        marg:=qrM.fieldbyname('marg').asstring;
        if marg='' then begin marg:='0'; end;
        relLucro.media.caption:='Média Margem '+FormatFloat('0.00',StrToFloat(marg))+'%';// TNumericField(relLucro.qrRelLucro.FieldByName('quantidade')).DisplayFormat := '0.00';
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
        SQL.Add('from itens_vendas r,vendas v,produto p,categoria c where v.ativo=1 and c.descricao='''+cbCateg.Text+''' and p.id_categoria=c.id and r.produto=p.descricao and r.id_vendas=v.id and  v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
        SQL.Add('group by r.produto');
        Open;
        msql(qrM,'select sum(((r.precoVenda - r.precoCompra)/r.precoCompra)*100) / count(r.id) as marg from itens_vendas r,vendas v,produto p,categoria c where v.ativo=1 and c.descricao='''+cbCateg.Text+''' and p.id_categoria=c.id and r.produto=p.descricao and r.id_vendas=v.id and  v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''',0,1);
        marg:=qrM.fieldbyname('marg').asstring;
        if marg='' then begin marg:='0'; end;
        relLucro.media.caption:='Média Margem '+FormatFloat('0.00',StrToFloat(marg))+'%';relLucro.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
       // TNumericField(relLucro.qrRelLucro.FieldByName('quantidade')).DisplayFormat := '0.00';
        relLucro.qrCaixa.Caption:='Caixa: TODOS';
        relLucro.Preview;
      end;
    end
    else
    if(cbProdutos.Text<>'')and (cbCaixa.Text='')and(cbCateg.Text='')then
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
        SQL.Add('from itens_vendas r,vendas v where v.ativo=1 and v.id=r.id_vendas and r.produto='''+cbProdutos.Text+''' and  r.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and r.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
        SQL.Add('group by r.produto');
        Open;
        msql(qrM,'select sum(((r.precoVenda - r.precoCompra)/r.precoCompra)*100) / count(r.id) as marg from itens_vendas r,vendas v where v.ativo=1 and v.id=r.id_vendas and r.produto='''+cbProdutos.Text+''' and  r.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and r.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''',0,1);
        marg:=qrM.fieldbyname('marg').asstring;
        if marg='' then begin marg:='0'; end;
        relLucro.media.caption:='Média Margem '+FormatFloat('0.00',StrToFloat(marg))+'%';relLucro.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
      //  TNumericField(relLucro.qrRelLucro.FieldByName('quantidade')).DisplayFormat := '0.00';
        relLucro.qrCaixa.Caption:='Caixa: TODOS';
        relLucro.Preview;
      end;
    end
    else
    if(cbProdutos.Text<>'')and (cbCaixa.Text<>'')and(cbCateg.Text='')then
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
        SQL.Add('from itens_vendas r ,vendas v where v.ativo=1 and v.id=r.id_vendas and r.caixa='''+cbCaixa.Text+''' and r.produto='''+cbProdutos.Text+''' and  r.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and r.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
        SQL.Add('group by r.produto');
        Open;
        msql(qrM,'select sum(((r.precoVenda - r.precoCompra)/r.precoCompra)*100) / count(r.id) as marg from itens_vendas r ,vendas v where v.ativo=1 and v.id=r.id_vendas and r.caixa='''+cbCaixa.Text+''' and r.produto='''+cbProdutos.Text+''' and  r.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and r.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''',0,1);
        marg:=qrM.fieldbyname('marg').asstring;
        if marg='' then begin marg:='0'; end;
        relLucro.media.caption:='Média Margem '+FormatFloat('0.00',StrToFloat(marg))+'%';relLucro.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
       // TNumericField(relLucro.qrRelLucro.FieldByName('quantidade')).DisplayFormat := '0.00';
        relLucro.qrCaixa.Caption:='Caixa: '+cbCaixa.Text;
        relLucro.Preview;
      end;
    end;

  end;
  if rbGeral.Checked=true then
  begin
    with relGeral.qrGeral do
    begin
      close;
      sql.Clear;
      Sql.add('SELECT caixa,origem,SUM(credito) AS Entradas,SUM(debito) AS Saidas');
	    Sql.add(',((SELECT  COALESCE(SUM(credito) - SUM(debito),0)');
	    Sql.add('FROM mov m1');
		  Sql.add('where m1.ativo=1 and m1.dataCadastro < m.dataCadastro and m1.categoria<>''TRANSF.RECURSOS'')+ COALESCE(SUM(credito) - SUM(debito),0)) AS Saldo,');
      Sql.add('(SELECT  COALESCE(SUM(credito) - SUM(debito),0)');
	    Sql.add('FROM mov m1 where m1.ativo=1 and m1.dataCadastro < '''+convdt(DateToStr(txtDt1.Date))+''' and m.categoria<>''TRANSF.RECURSOS'') Saldo_Anterior');
      Sql.add('FROM mov m');
      Sql.add('WHERE ativo=1 and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''  and categoria<>''TRANSF.RECURSOS''');
      Sql.add('GROUP BY caixa,origem');
      Sql.add('union all');
      Sql.add('SELECT caixa,''VENDAS'',SUM(total) AS Entradas');
      Sql.add(',0 AS Saidas,((SELECT  COALESCE(SUM(total),0)');
      Sql.add('FROM vendas v1 where v1.ativo=1 and v1.dataCadastro < '''+convdt(DateToStr(txtDt1.Date))+''')+SUM(total)) AS Saldo,');
      Sql.add('(SELECT  COALESCE(SUM(total),0)FROM vendas v1 where v1.dataCadastro < v.dataCadastro) Saldo_Anterior');
      Sql.add('FROM vendas v WHERE ativo=1 and dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' GROUP BY caixa');
      Open;
    end;
     relGeral3.qrPeriodo.Caption:='Período: '+DateToStr(txtDt1.Date)+' Á '+DateToStr(txtDt2.Date);
     relGeral3.Preview;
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
end;

procedure TpreRel.FormShow(Sender: TObject);
begin
  txtDt1.Date:=StartOfTheMonth(Date);
  txtdt2.Date:=UltimoDiaMes(now);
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
  cbProdutos.Enabled:=false;
  cbTipo.Enabled:=false;
  cbCliente.Enabled:=false;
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

procedure TpreRel.Button3Click(Sender: TObject);
begin
  form2.showModal;
end;

end.
