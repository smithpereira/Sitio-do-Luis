unit USelecionarTipoEstorno;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, StdCtrls, DB, ZAbstractRODataset, ZAbstractDataset,
  ZDataset, ExtCtrls, Grids, DBGrids;

type
  TselecionarTipoEstorno = class(TForm)
    Button1: TButton;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    Button2: TButton;
    qrCons: TZQuery;
    txtCV: TLabeledEdit;
    txtProduto: TLabeledEdit;
    txtQuantidade: TLabeledEdit;
    txtTotal: TLabeledEdit;
    txtTotalV: TLabeledEdit;
    txtPV: TLabeledEdit;
    DBGrid1: TDBGrid;
    qrF: TZQuery;
    DataSource1: TDataSource;
    qrComboProduto: TZQuery;
    txtProd: TLabeledEdit;
    DBGrid5: TDBGrid;
    txtPrecoVenda: TLabeledEdit;
    txtQtdAtual: TLabeledEdit;
    txtQtd: TLabeledEdit;
    qrProd: TZQuery;
    DataSource2: TDataSource;
    qrBalde: TZQuery;
    qrQtdAtual: TZQuery;
    qrAcao: TZQuery;
    qrEstoque: TZQuery;
    Button3: TButton;
    txtTT: TLabeledEdit;
    txtAT: TLabeledEdit;
    txtRT: TLabeledEdit;
    txtDin: TLabeledEdit;
    txtCC: TLabeledEdit;
    txtCD: TLabeledEdit;
    txtPS: TEdit;
    qrCaixa: TZQuery;
    procedure Fechar1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure txtProdChange(Sender: TObject);
    procedure txtProdKeyPress(Sender: TObject; var Key: Char);
    procedure DBGrid5KeyPress(Sender: TObject; var Key: Char);
    procedure Button3Click(Sender: TObject);
    procedure txtQtdChange(Sender: TObject);
    procedure txtCCChange(Sender: TObject);
    procedure txtCDChange(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure txtCDKeyPress(Sender: TObject; var Key: Char);
    procedure txtCCKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    idItem,idProduto:String;
  end;

var
  selecionarTipoEstorno: TselecionarTipoEstorno;

implementation

uses Biblioteca, Udm, UPDV, UEstornoItens, UValidaCombo;

{$R *.dfm}

procedure TselecionarTipoEstorno.Fechar1Click(Sender: TObject);
begin
close;
end;

procedure TselecionarTipoEstorno.Button2Click(Sender: TObject);
var precoVenda,desconto,quantidade,total:string;
begin
  with estornoItens do
  begin
    id:=pdv.qrItensVenda.fieldbyname('id').AsString;
    txtCV.Text:=pdv.qrItensVenda.fieldbyname('id_vendas').AsString;
    txtTotal.Text:=pdv.qrConsVendas.fieldbyname('total').AsString;
    txtProduto.Text:=pdv.qrItensVenda.fieldbyname('produto').AsString;
    txtQTD.Text:=pdv.qrItensVenda.fieldbyname('quantidade').AsString;
    txtVL.Text:=FormatFloat('0.00',StrToFloat(pdv.qrItensVenda.fieldbyname('precoVenda').AsString)*StrToFloat(pdv.qrItensVenda.fieldbyname('quantidade').AsString));
    txtPV.Text:=pdv.qrItensVenda.fieldbyname('precoVenda').AsString;
    caixa:=pdv.caixa;
    idUsuario:=pdv.idUsuario;
    autorizaEstorno:=pdv.autorizaEstorno;
    data:=pdv.data;
    ShowModal;
  end;
  close;
end;

procedure TselecionarTipoEstorno.FormShow(Sender: TObject);
begin
  msql(qrF,'select * from formapgto where id_vendas = '''+txtCV.Text+'''',0,1);
  TNumericField(qrF.FieldByName('valor')).DisplayFormat := '###,###.##';
end;

procedure TselecionarTipoEstorno.txtProdChange(Sender: TObject);
begin
  if txtProduto.Text<>'' then
  begin
    msql(qrProd,'select id,descricao,precoVenda,precoCompra from produto where descricao like '''+txtProd.Text+'%'' and ativo=1 order by descricao asc',0,1);
  end
  else
  begin
    qrProd.SQL.Clear;
  end;
end;

procedure TselecionarTipoEstorno.txtProdKeyPress(Sender: TObject;
  var Key: Char);
begin
  if key=#13 then
  begin
    DBGrid5.SetFocus;
  end;
end;

procedure TselecionarTipoEstorno.DBGrid5KeyPress(Sender: TObject;
  var Key: Char);
var qtd,qtdTemp,qtdEst,prod,ehcombo:string;
label x;
begin
  if key=#27 then
  begin
    txtProduto.SetFocus;
  end
  else
  if key=#13 then
  begin
    msql(qrBalde,'select produto from configBalde where descricao='''+qrProd.fieldbyname('descricao').AsString+'''',0,1);
    if qrBalde.RecordCount > 0 then
    begin
      prod:=qrBalde.fieldbyname('produto').AsString;
      produto:=qrProd.fieldbyname('descricao').AsString;
    end
    else
    begin
        prod:=qrProd.fieldbyname('descricao').AsString;
        produto:=prod;
    end;
    txtPrecoVenda.Text:=FormatFloat('0.00',StrToFloat(qrProd.fieldbyname('precoVenda').AsString));
    txtProd.Text:=qrProd.fieldbyname('descricao').AsString;
    txtPS.Text:=qrProd.fieldbyname('descricao').AsString;
    msql(qrQtdAtual,'select sum(quantidade) as qtd from itens_vendas_temp where produto='''+prod+''' and caixa='''+pdv.caixa+'''',0,1);
    qtdTemp:=qrQtdAtual.fieldbyname('qtd').AsString;
    if qtdTemp='' then qtdTemp:='0';
    msql(qrQtdAtual,'select sum(creditoQtd)-sum(debitoQtd) as qtd2 from controleEstoque where ativo=1 and produto='''+prod+''' and caixa='''+GetNomeCaixaPaiOrFilho(pdv.caixa,qrCaixa)+'''',0,1);

   { if pdv.caixa='MATRIZ 2' then
    begin
      msql(qrQtdAtual,'select sum(creditoQtd)-sum(debitoQtd) as qtd2 from controleEstoque where ativo=1 and produto='''+prod+''' and caixa=''MATRIZ''',0,1);
    end
    else
    begin
      msql(qrQtdAtual,'select sum(creditoQtd)-sum(debitoQtd) as qtd2 from controleEstoque where ativo=1 and produto='''+prod+''' and caixa='''+pdv.caixa+'''',0,1);
    end;
       }

    idProduto := qrProd.fieldbyname('id').AsString;
    qtdEst:=qrQtdAtual.fieldbyname('qtd2').AsString;
    if qtdEst='' then qtdEst:='0';
    txtQtdAtual.Text:=FormatFloat('00',StrToFloat(qtdEst)-StrToFloat(qtdTemp));
    txtQtd.SetFocus;
  end;
  x:


end;

procedure TselecionarTipoEstorno.Button3Click(Sender: TObject);
var desconto,desc,precoVenda,v,precoCompra,qtdAtual,qtd,qtdImp,cx,receber,troco:string;
label x;
begin
  if txtProd.Text = '' then begin ShowMessage('Produto é obrigatório'); goto x; end;
  if txtQtd.Text = '' then begin ShowMessage('Quantidade é obrigatória'); goto x; end;
   msql(qrAcao,'select  produto from combo_produto  where combo='''+produto+'''',0,1);
   if(qrAcao.RecordCount > 0)then
   begin
     while(not qrAcao.Eof)do
     begin

       cx:= GetNomeCaixaPaiOrFilho(pdv.caixa,qrCaixa);
        msql(qrQtdAtual,'select sum(creditoQtd)-sum(debitoQtd) as qtd2 from controleEstoque where ativo=1 and produto='''+qrAcao.fieldbyname('produto').AsString+''' and caixa='''+cx+'''',0,1);


       {if pdv.caixa='MATRIZ 2' then
       begin
         msql(qrQtdAtual,'select sum(creditoQtd)-sum(debitoQtd) as qtd2 from controleEstoque where ativo=1 and produto='''+qrAcao.fieldbyname('produto').AsString+''' and caixa=''MATRIZ''',0,1);
         cx:='MATRIZ';
       end
       else
       begin
         msql(qrQtdAtual,'select sum(creditoQtd)-sum(debitoQtd) as qtd2 from controleEstoque where ativo=1 and produto='''+qrAcao.fieldbyname('produto').AsString+''' and caixa='''+pdv.caixa+'''',0,1);
         cx:=pdv.caixa;
       end;
       }
       if(StrToFloat( qrQtdAtual.FieldByName('qtd2').AsString) <= 0)then
       begin
         validaCombo.caixa:=cx;
         validaCombo.combo.Text:=produto;
         validaCombo.Show;
         goto x;
       end;
       qrAcao.Next;
     end;
   end;

    if desconto='' then desconto:='0';
    precoCompra:=qrProd.fieldbyname('precoCompra').AsString;
    if precoVenda='' then precoVenda:='0';
    precoVenda:=txtPrecoVenda.Text;
    if precoVenda='' then precoVenda:='0';
    qtdAtual:=txtQtdAtual.Text;
    if qtdAtual='' then qtdAtual:='0';

    msql(qrBalde,'select quantidade from configBalde where descricao='''+produto+'''',0,1);
    if qrBalde.RecordCount > 0 then
    begin
      qtd:=FormatFloat('00',StrToFloat(qrBalde.fieldbyname('quantidade').AsString)*StrToFloat(txtQtd.Text));
    end
    else
    msql(qrBalde,'select quantidade from configBalde where descricao='''+produto+'''',0,1);
    begin
      qtd:=txtQtd.Text;
    end;
      if (StrToFloat(qtd)> StrToFloat(qtdAtual))then
      begin
        ShowMessage('Quantidade em branco ou Quantidade maior que Atual');
      end
      else
      begin
        msql(qrEstoque,'select c.qtdImpressao from categoria c inner join produto p on p.id_categoria=c.id where p.descricao='''+produto+'''',0,1);
        if qrEstoque.RecordCount <> 0 then
        begin
          qtdImp:=qrEstoque.fieldbyname('qtdImpressao').AsString;
        end
        else
        begin
          {msql(qrEstoque,'select id from produto where descricao='''+produto+''' and id_categoria=20000',0,1);
          if(qrEstoque.RecordCount > 0)then
          begin }
            qtdImp:='1';
          //end;
        end;



            {
     //inserir produto novo no estoque
    msql(qrBalde,'select quantidade,produto from configBalde where descricao='''+txtProd.Text+'''',0,1);
    if qrBalde.RecordCount > 0 then
    begin
      qtd:=FormatFloat('00',StrToFloat(qrBalde.fieldbyname('quantidade').AsString)*strtofloat(txtQtd.Text));
      inserirControleEstoque(qrAcao,cx,
      pdv.data,'VENDAS',
      qrBalde.fieldbyname('produto').AsString,
      qtd,'0',
      '0','0','0',pdv.idUsuario,'1','', 0);
    end;
    msql(qrBalde,'select  produto from combo_produto  where combo='''+txtProd.Text+'''',0,1);
    if qrBalde.RecordCount > 0 then
    begin
      while not qrBalde.Eof do
      begin
        inserirControleEstoque(qrAcao,cx,
        pdv.data,'VENDAS',
        qrBalde.fieldbyname('produto').AsString,
        '1','0',
        '0','0','0',pdv.idUsuario,'1','', 0);
        qrBalde.Next;
      end;
    end;

    inserirControleEstoque(qrAcao,cx,
      pdv.data,'VENDAS',
      txtProd.Text,
      txtQtd.Text,'0',
      '0','0','0',pdv.idUsuario,'1','', 0);        }

      if txtRT.EditLabel.Caption ='Receber do Cliente' then
      begin
        receber:= txtRT.Text;
        if receber = '' then
        begin
          receber := '0';
        end;
        troco:='0';
      end
      else
      if txtRT.EditLabel.Caption ='Troco' then
      begin
        troco:= txtRT.Text;
        receber:='0';
      end;

        msql(qrBalde,'select quantidade,produto from configBalde where descricao='''+txtPS.Text+'''',0,1);
          if qrBalde.RecordCount > 0 then
          begin
            v:= FormatFloat('00',StrToFloat(txtQuantidade.Text)* StrToFloat(qrBalde.fieldbyname('quantidade').AsString));
            if v='' then v:='0';
            inserirControleEstoque(qrAcao,pdv.caixa,
            pdv.data,'VENDAS',
            qrBalde.fieldbyname('produto').AsString,
            '0',v,
            '0','0','1',pdv.idUsuario,'1','SUBSTITUIÇÃO DE PRODUTO', 0,'');

          end;

          inserirControleEstoque(qrAcao,pdv.caixa,
            pdv.data,'VENDAS',
            txtPS.Text,
            '0',
            txtQtd.Text,
            '0','0','1',pdv.idUsuario,'1','SUBSTITUIÇÃO DE PRODUTO', 0,'');


        with qrAcao do
        begin
          Close;
          SQL.Clear;
          SQL.Add('insert into subst_produto values(null, ''' + pdv.caixa + ''', ''' + pdv.data + ''', ''' + TimeToStr(Now) + ''',');
          SQL.Add('''' + txtCV.Text + ''', ''' + txtProduto.Text + ''', ''' + txtQuantidade.Text + ''',');
          SQL.Add('''' + Tiravirgula(txtPV.Text) + ''', ''' + txtProd.Text + ''', ''' + txtQtd.Text + ''',');
          SQL.Add('''' + Tiravirgula(txtPrecoVenda.Text) + ''', ''' + pdv.usuario + ''',''' + Tiravirgula(txtTotalV.Text) + ''',''' + Tiravirgula(receber) + ''',''' + Tiravirgula(troco) + ''')');
          ExecSQL;
        end;

        with qrAcao do
        begin
          Close;
          SQL.Clear;
          SQL.Add('delete from controleestoque where caixa= ''' + pdv.caixa + ''' ');
          SQL.Add(' and produto  = '''+ txtProduto.Text + ''' and debitoQtd = ''' + txtQuantidade.Text + ''' and cv = '''+txtCV.Text+'''');
          ExecSQL;
        end;


      msql(qrAcao,'delete from  itens_vendas where id='''+idItem+'''',0,0);
      msql(qrAcao,'delete from  formapgto where id_vendas='''+txtCV.Text+'''',0,0);

      if txtCC.Text = '' then txtCC.Text:='0';
      if txtCD.Text = '' then txtCD.Text:='0';

    if StrToFloat(txtDin.Text)>0 then
    begin
      msql(qrAcao,'insert into formapgto values(null,'''+txtCV.Text+''','''+pdv.caixa+''',''DINHEIRO'','''+Tiravirgula(txtDin.Text)+''')',0,0);
   end;

    if StrToFloat(txtCC.Text)>0 then
    begin
      msql(qrAcao,'insert into formapgto values(null,'''+txtCV.Text+''','''+ pdv.caixa +''',''CCREDITO'','''+Tiravirgula(txtCC.Text)+''')',0,0);
  end;
    if StrToFloat(txtCD.Text)>0 then
    begin
        msql(qrAcao,'insert into formapgto values(null,'''+txtCV.Text+''','''+pdv.caixa+''',''CDEBITO'','''+Tiravirgula(txtCD.Text)+''')',0,0);
    end;

     msql(qrAcao,'update vendas set total = '''+Tiravirgula(txtAT.Text)+''' where id = '''+txtCV.Text+'''',0,0);

      with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into itens_vendas values(null,'''+pdv.caixa+''','''+txtCV.Text+''','''+txtProd.Text+''',');
        SQL.Add(''''+txtQtd.Text+''',''0'',');
        SQL.Add(''''+Tiravirgula(qrProd.fieldbyname('precoCompra').asString)+''','''+Tiravirgula(txtPrecoVenda.Text)+''',');
        SQL.Add('''0'',''1'','''+TimeToStr(now)+''')');
        ExecSQL;
      end;
txtProd.Text := '';
txtPrecoVenda.Text := '';
qrProd.SQL.Text := '';
txtQtdAtual.Text := '';
txtQtd.Text := '';
txtTT.Text := '';
txtAT.Text := '';
txtRT.Text := '';
txtDin.Text := '';
txtCC.Text := '';
txtCD.Text := '';

        idProduto:='';
        pdv.btnConsVendasClick(Sender);
        pdv.DBGrid2.OnDblClick(Sender);
        close;
        x:
       END;
end;

procedure TselecionarTipoEstorno.txtQtdChange(Sender: TObject);
var at, tv, tpa,tpn, pv:string;
begin
  if txtQtd.Text<> '' then
  begin
    txtTT.Text:=FormatFloat('0.00',strtofloat(txtQtd.Text) * strtofloat(txtPrecoVenda.Text));
    tv:=txtTotalV.Text;
    if tv='' then tv:='0';
    tpa:=txtTotal.Text;
    if tpa='' then tpa:='0';
    tpn:=txtTT.Text;
    if tpn='' then tpn:='0';

    txtAT.Text:= FormatFloat('0.00', strtofloat(tv) - strtofloat(tpa)+ strtofloat(tpn));
    txtDin.Text:=txtAT.Text;

    if strtofloat(tpn) > strtofloat(tpa) then
    begin
      txtRT.EditLabel.Caption:='Receber do Cliente';
      txtRT.Text:=  FormatFloat('0.00', strtofloat(tpn) - strtofloat(tpa));
    end
    else
    if strtofloat(tpn) < strtofloat(tpa) then
    begin
      txtRT.EditLabel.Caption:='Troco';
      txtRT.Text:=  FormatFloat('0.00', strtofloat(tpa) - strtofloat(tpn));
    end;


  end;
end;

procedure TselecionarTipoEstorno.txtCCChange(Sender: TObject);
begin
  if txtAt.Text<>''then
  begin
    txtDin.Text:=FormatFloat('0.00',StrToFloat(txtAT.Text)-(StrToFloatdef(txtcc.Text,0)+StrToFloatdef(txtcd.Text,0)));
  end;
end;

procedure TselecionarTipoEstorno.txtCDChange(Sender: TObject);
begin
  txtCC.OnChange(Sender);
end;

procedure TselecionarTipoEstorno.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 if key = vk_f7 then
  begin
    txtCC.SetFocus;
  end
  else
  if key = vk_f8 then
  begin
    txtCD.SetFocus;
  end;
end;

procedure TselecionarTipoEstorno.txtCDKeyPress(Sender: TObject;
  var Key: Char);
begin
  if key=#13 then
  Button3.Click;
end;

procedure TselecionarTipoEstorno.txtCCKeyPress(Sender: TObject;
  var Key: Char);
begin
  if key=#13 then
  txtCd.SetFocus;
end;

end.
