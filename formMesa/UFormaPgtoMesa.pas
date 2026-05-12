unit UFormaPgtoMesa;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Buttons, Menus, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset, VDOBasePrinter, VDOCaPrinter;

type
  TformaPgtoMesa = class(TForm)
    txtTTGeral: TLabeledEdit;
    txtDinheiro: TLabeledEdit;
    cbCliente: TComboBox;
    Label1: TLabel;
    txtCC: TLabeledEdit;
    txtCD: TLabeledEdit;
    txtFiado: TLabeledEdit;
    BitBtn1: TBitBtn;
    btnCadastrar: TBitBtn;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    txtDesconto: TLabeledEdit;
    qrAcao: TZQuery;
    qrConsulTemp: TZQuery;
    qrCliente: TZQuery;
    cbIp: TCheckBox;
    VDOCaPrinter2: TVDOCaPrinter;
    qrBalde: TZQuery;
    procedure btnCadastrarClick(Sender: TObject);
    procedure Fechar1Click(Sender: TObject);
    procedure calcularTotal;
    procedure txtDinheiroChange(Sender: TObject);
    procedure txtCCChange(Sender: TObject);
    procedure txtCDChange(Sender: TObject);
    procedure txtFiadoChange(Sender: TObject);
    procedure txtDescontoChange(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbClienteSelect(Sender: TObject);
    procedure txtDinheiroKeyPress(Sender: TObject; var Key: Char);
    procedure txtCCKeyPress(Sender: TObject; var Key: Char);
    procedure txtCDKeyPress(Sender: TObject; var Key: Char);
    procedure txtFiadoKeyPress(Sender: TObject; var Key: Char);
    procedure txtDescontoKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbClienteKeyPress(Sender: TObject; var Key: Char);
        procedure carregarCliente;
  private


  public
     data,mesa,nomeMesa,estorno,pg,caixa:string;
       idCliente,idUsuario:integer;
  end;

var
  formaPgtoMesa: TformaPgtoMesa;

implementation

uses Biblioteca, Udm, UPDV, uManterCliente, UMesa;

{$R *.dfm}

procedure TformaPgtoMesa.btnCadastrarClick(Sender: TObject);
const 
cjustif = #13#97#51;
cl12cpi = #13#77;
Esp =  #13+'P';
EscCR = #13;
Tab8 =#13#68#20;

var texto,contador,cont2,ttGeral,qtd,d,cc,cd,f,desc,resultado,res,pg:string;   arq:TextFile; idVendas,cont,z1,z:integer;
label x;
begin
  ttGeral:=txtTTGeral.Text;
  if ttGeral='' then ttGeral:='0';
  d:=txtDinheiro.Text;
  if d='' then d:='0';
  desc:=txtDesconto.Text;
  if desc='' then desc:='0';
  cc:=txtCC.Text;
  if cc='' then cc:='0';
  cd:=txtcd.Text;
  if cd='' then cd:='0';
  f:=txtFiado.Text;
  if f='' then f:='0';
  resultado:=FormatFloat('0.00',StrToFloat(desc)+ StrToFloat(d)+ StrToFloat(cc)+StrToFloat(cd)+StrToFloat(f));
  res:=FormatFloat('0.00',StrToFloat(d)+ StrToFloat(cc)+StrToFloat(cd)+StrToFloat(f));
  if(cbCliente.Text<>'')then
  begin
    if txtFiado.Text='' then
    begin
      ShowMessage('Fiado é Obrigatório');
      txtDinheiro.SetFocus;
      goto x;
    end;
  end;
  if txtFiado.Text<>'' then
  begin
    if(cbCliente.Text='')then
    begin
      ShowMessage('Cliente é Obrigatório');
      txtDinheiro.SetFocus;
      goto x;
    end;
  end;
  if(StrToFloat(resultado)> StrToFloat(ttGeral))then
  begin
    ShowMessage('Total de Formas de Pagamento está Maior que o Total da Venda');
    txtDinheiro.SetFocus;
    goto x;
  end;
  if(StrToFloat(resultado)< StrToFloat(ttGeral))then
  begin
    ShowMessage('Total de Formas de Pagamento está Menor que o Total da Venda');
    txtDinheiro.SetFocus;
    goto x;
  end;
  if(StrToFloat(resultado)<=0) then
  begin
    ShowMessage('Total de Formas de Pagamento Não deve ser menor ou igual a zero');
    txtDinheiro.SetFocus;
    goto x;
  end;
    if(StrToFloat(resultado) <> StrToFloat(ttGeral))then
    begin
      ShowMessage('Total de Formas de Pagamento Diferente do Total da Venda');
      goto x;
    end;
  //INSERIR VENDAS
    msql(qrAcao,'update mesa set sit=''FECHADA'' where mesa='''+mesa+'''',0,0);

      if (txtDesconto.Text<>'')and(StrToFloat(txtDesconto.Text)>0)  then
      begin
        with qrAcao do
        begin
          Close;
          SQL.Clear;
          SQL.Add('insert into vendas values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
          SQL.Add(''''+IntToStr(idUsuario)+''','''+IntToStr(idCliente)+''','''+mesa+''','''+nomeMesa+''','''+Tiravirgula(ttGeral)+''',''1'','''+pg+''',''1'',''0'',''0'',''0'')');
          ExecSQL;
        end;
      end
      else
      begin
        with qrAcao do
        begin
          Close;
          SQL.Clear;
          SQL.Add('insert into vendas values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
          SQL.Add(''''+IntToStr(idUsuario)+''','''+IntToStr(idCliente)+''','''+mesa+''','''+nomeMesa+''','''+Tiravirgula(ttGeral)+''',''1'','''+pg+''',''0'',''0'',''0'',''0'')');
          ExecSQL;
        end;
      end;
    msql(qrConsulTemp,'select max(id) as cv from vendas where caixa='''+caixa+'''',0,1);
    idVendas:=qrConsulTemp.fieldbyname('cv').AsInteger;

    //inserir forma pgto
    if StrToFloat(d)>0 then
    begin
      msql(qrAcao,'insert into formapgto values(null,'''+IntToStr(idVendas)+''','''+caixa+''',''DINHEIRO'','''+Tiravirgula(d)+''')',0,0);
    end;
    if StrToFloat(desc)>0 then
    begin
      msql(qrAcao,'insert into formapgto values(null,'''+IntToStr(idVendas)+''','''+caixa+''',''DESCONTO'','''+Tiravirgula(desc)+''')',0,0);
    end;
    if StrToFloat(cc)>0 then
    begin
      msql(qrAcao,'insert into formapgto values(null,'''+IntToStr(idVendas)+''','''+caixa+''',''CCREDITO'','''+Tiravirgula(CC)+''')',0,0);
    end;
    if StrToFloat(cD)>0 then
    begin
      msql(qrAcao,'insert into formapgto values(null,'''+IntToStr(idVendas)+''','''+caixa+''',''CDEBITO'','''+Tiravirgula(CD)+''')',0,0);
    end;
    if StrToFloat(F)>0 then
    begin
      msql(qrAcao,'insert into formapgto values(null,'''+IntToStr(idVendas)+''','''+caixa+''',''FIADO'','''+Tiravirgula(F)+''')',0,0);
    end;
    //inserir itens de vendas
    if estorno='0' then
    begin
      msql(qrConsulTemp,'select * from itens_vendas_temp where caixa='''+caixa+'''',0,1);
    end
    else
    if estorno='1' then
    begin
      msql(qrConsulTemp,'select * from itens_vendas_tempMesa where caixa='''+caixa+'''',0,1);
    end;

    while(not qrConsulTemp.Eof)do
    begin
      if cbIp.Checked=true then
      begin
         if qrConsulTemp.FieldByName('qtdImpressao').AsInteger=1 then
         begin
           for z:=1 to StrToInt(qrConsulTemp.fieldbyname('quantidade').AsString)do
           begin
             with VDOCaPrinter2 do
             begin
                BeginDoc;
                Font.Size := 8;
                Font.Name := 'Verdana';
                Font.Style := [fsBold];
                contador:= 'CV: '+IntToStr(idVendas);
                Print(00,' SÍTIO DO LUIS   '+DateToStr(now)+ ' '+TimeToStr(now),true);
                Print(00,' '+contador,true);
                Replicate(00, 54);
                Font.Size := 12;
                Font.Name := 'Verdana';
               // Print(00,'                                 '+ contador, True);
                Font.Size := 12;
                Font.Name := 'Verdana';

                Print(00, pdv.centraliza('VALE 1',40), True);
                Font.Style := [fsBold];
                Font.Size := 18;
                Font.Name := 'Verdana';

                Print(00,pdv.centraliza(qrConsulTemp.fieldbyname('produto').AsString,25), True);

                NewLine(15);

                Previous;
                EndDoc;
              end;
           end;
        end;
        if qrConsulTemp.FieldByName('qtdImpressao').AsInteger=2 then
        begin

          msql(pdv.qrContador,'select cont from contador',0,1);
          cont:= pdv.qrContador.fieldbyname('cont').AsInteger;

          for z:=1 to StrToInt(qrConsulTemp.fieldbyname('quantidade').AsString) do
          begin

            for z1:=1 to 2 do
            begin
              with VDOCaPrinter2 do
              begin
                BeginDoc;
                Font.Size := 8;
                Font.Name := 'Verdana';
                Font.Style := [fsBold];
                cont2:= 'Nº: '+IntToStr(cont);
                contador:= 'CV: '+IntToStr(idVendas);
                Print(00,' SÍTIO DO LUIS   '+DateToStr(now)+ ' '+TimeToStr(now),true);
                Print(00,' '+contador,true);


                Replicate(00, 54);

            //   contador2:= '10'+qrx.fieldbyname('id').AsString;
                Font.Size := 12;
                Font.Name := 'Verdana';
                //Print(00,'                                 '+ contador, True);
                Font.Size := 12;
                Font.Name := 'Verdana';

                Print(00, pdv.centraliza('VALE 1 - '+cont2,40), True);

                Font.Style := [fsBold];
                Font.Size := 18;
                Font.Name := 'Verdana';

                Print(00,pdv.centraliza(qrConsulTemp.fieldbyname('produto').AsString,25), True);

                NewLine(15);
                EndDoc;
              end;
              end;
              cont := cont+1;
              msql(pdv.qrContador,'update contador set cont = '''+IntToStr(cont)+'''',0,0);
            end;
        end;
        end;
          with qrAcao do
          begin
            Close;
            SQL.Clear;
            SQL.Add('insert into itens_vendas values(null,'''+caixa+''','''+IntToStr(idVendas)+''','''+qrConsulTemp.fieldbyname('produto').asString+''',');
            SQL.Add(''''+qrConsulTemp.fieldbyname('quantidade').asString+''','''+Tiravirgula(qrConsulTemp.fieldbyname('peso').asString)+''',');
            SQL.Add(''''+Tiravirgula(qrConsulTemp.fieldbyname('precoCompra').asString)+''','''+Tiravirgula(qrConsulTemp.fieldbyname('precoVenda').asString)+''',');
            SQL.Add(''''+Tiravirgula(qrConsulTemp.fieldbyname('desconto').asString)+''',''1'','''+TimeToStr(now)+''')');
            ExecSQL;
          end;
          msql(qrBalde,'select quantidade,produto from configBalde where descricao='''+qrConsulTemp.fieldbyname('produto').asString+'''',0,1);
          if qrBalde.RecordCount > 0 then
          begin
            qtd:=FormatFloat('00',StrToFloat(qrBalde.fieldbyname('quantidade').AsString)*strtofloat(qrConsulTemp.fieldbyname('quantidade').asString));
            inserirControleEstoque(qrAcao,caixa,
            data,'VENDAS',
            qrBalde.fieldbyname('produto').AsString,
            '0',qtd,
            '0','0','0',IntToStr(idUsuario),'1','',0,IntToStr(idVendas));
          end;
          inserirControleEstoque(qrAcao,caixa,
            data,'VENDAS',
            qrConsulTemp.fieldbyname('produto').asString,
            '0',qrConsulTemp.fieldbyname('quantidade').asString,
            '0','0','0',IntToStr(idUsuario),'1','',0,IntToStr(idVendas));

          qrConsulTemp.Next;
        end;
    //deletar vendas temp

    //limpar
    if estorno='0' then
    begin
      pdv.btnLimparMesa.Click;
      pdv.txtProdMesa.SetFocus;
    end
    else
    if estorno='1' then
    begin
      pdv.btnLimparMesa.Click;
      pdv.txtProdMesa.SetFocus;
      msql(qrBalde,'select * from mesa where dataCadastro='''+data+''' and mesa='''+MESA+''' and nome='''+nomeMesa+'''',0,1);
      if qrBalde.RecordCount > 0 then
      begin
        msql(qrAcao,'update mesa set sit=''FECHADA'' where dataCadastro='''+data+''' and mesa='''+mesa+''' and nome='''+nomeMesa+'''',0,0);
      end
      else
      begin
        msql(qrAcao,'insert into mesa values(null,'''+data+''','''+mesa+''','''+nomeMesa+''',''FECHADA'')',0,0);
      end;
    end;
    txtDinheiro.Clear;
    txtTTGeral.Clear;
    txtCC.Clear;
    txtCD.Clear;
    txtFiado.Clear;
    txtDesconto.Clear;
    idCliente:=0;
    estorno:='';
    pdv.cbImpMesa.Checked:=true;
    pdv.btnAbrir.Click;
    close;

    x:
 // end;
end;

procedure TformaPgtoMesa.calcularTotal;
var ttGeral,d,cc,cd,f,desc,resultado:string;
begin
  ttGeral:=txtTTGeral.Text;
  if ttGeral='' then ttGeral:='0';
  d:=txtDinheiro.Text;
  if d='' then d:='0';
  desc:=txtDesconto.Text;
  if desc='' then desc:='0';
  cc:=txtCC.Text;
  if cc='' then cc:='0';
  cd:=txtcd.Text;
  if cd='' then cd:='0';
  f:=txtFiado.Text;
  if f='' then f:='0';
end;

procedure TformaPgtoMesa.Fechar1Click(Sender: TObject);
begin
 idCliente:=0;
 cbCliente.ItemIndex:=-1;
 close;
end;

procedure TformaPgtoMesa.txtDinheiroChange(Sender: TObject);
begin
  calcularTotal;
end;

procedure TformaPgtoMesa.txtCCChange(Sender: TObject);
var ttGeral,d,cc,cd,f,desc,resultado:string;
begin
  ttGeral:=txtTTGeral.Text;
  if ttGeral='' then ttGeral:='0';
  d:=txtDinheiro.Text;
  if d='' then d:='0';
  desc:=txtDesconto.Text;
  if desc='' then desc:='0';
  cc:=txtCC.Text;
  if cc='' then cc:='0';
  cd:=txtcd.Text;
  if cd='' then cd:='0';
  f:=txtFiado.Text;
  if f='' then f:='0';
  txtDinheiro.Text:=FormatFloat('0.00',StrToFloat(ttGeral)-((StrToFloat(f)+StrToFloat(cc)+StrToFloat(cd)+StrToFloat(desc))));

end;

procedure TformaPgtoMesa.txtCDChange(Sender: TObject);
begin
  txtCCChange(Sender);
end;

procedure TformaPgtoMesa.txtFiadoChange(Sender: TObject);
begin
  txtCCChange(Sender);
end;

procedure TformaPgtoMesa.txtDescontoChange(Sender: TObject);
begin
  txtCCChange(Sender);
end;

procedure TformaPgtoMesa.BitBtn1Click(Sender: TObject);
begin
  manterCliente.showModal;
end;

procedure TformaPgtoMesa.FormShow(Sender: TObject);
begin
  carregarCliente;
  txtCC.SetFocus;
end;

procedure TformaPgtoMesa.cbClienteSelect(Sender: TObject);
begin
  msql(qrAcao,'select id from cliente where nome='''+cbCliente.Text+'''',0,1);
  idCliente:=qrAcao.fieldbyname('id').AsInteger;
end;

procedure TformaPgtoMesa.txtDinheiroKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtCC.SetFocus;
  end;
  if key=#27 then
  begin
    cbCliente.SetFocus;
    cbCliente.DroppedDown:=true;
  end;
end;

procedure TformaPgtoMesa.txtCCKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtCD.SetFocus;
  end;
  if key=#27 then
  begin
    txtDinheiro.SetFocus;
  end;
end;

procedure TformaPgtoMesa.txtCDKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtFiado.SetFocus;
  end;
  if key=#27 then
  begin
    txtcc.SetFocus;
  end;
end;

procedure TformaPgtoMesa.txtFiadoKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtDesconto.SetFocus;
  end;
  if key=#27 then
  begin
    txtCD.SetFocus;
  end;
end;

procedure TformaPgtoMesa.txtDescontoKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    btnCadastrar.SetFocus;
  end;
  if key=#27 then
  begin
    txtFiado.SetFocus;
  end;
end;

procedure TformaPgtoMesa.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = vk_f9 then
  begin
    btnCadastrar.Click;
  end;
  if key = vk_f12 then
  begin
    cbCliente.DroppedDown:=true;
    cbCliente.SetFocus;
  end;
  if key = vk_f6 then
  begin
    BitBtn1.Click;
  end;
  if key = vk_f11 then
  begin
    if cbIp.Checked=true then
       cbIp.Checked:=false
    else
      cbIp.Checked:=true;
  end;
end;

procedure TformaPgtoMesa.cbClienteKeyPress(Sender: TObject; var Key: Char);
begin
  if Key=#13 then
  begin
    txtCC.SetFocus;
  end;
end;

procedure TformaPgtoMesa.carregarCliente;
begin
  msql(qrCliente,'select id,nome from cliente where ativo=1 order by nome asc',0,1);
  cbCliente.Items.Clear;
  cbCliente.Items.Add('');
  with qrCliente do
  begin
    while not qrCliente.Eof do
      begin
        cbCliente.Items.Add(qrCliente.fieldbyname('nome').AsString);
        qrCliente.Next;
      end;
  end;
end;

end.
