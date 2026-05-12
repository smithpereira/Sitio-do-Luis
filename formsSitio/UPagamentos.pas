unit UPagamentos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Menus, Buttons, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset;

type
  Tpagamentos = class(TForm)
    txtTTdebito: TLabeledEdit;
    cbCliente: TComboBox;
    Label1: TLabel;
    txtpgParcial: TLabeledEdit;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    txtDinheiro: TLabeledEdit;
    txtCC: TLabeledEdit;
    txtCD: TLabeledEdit;
    txtDesconto: TLabeledEdit;
    btnCadastrar: TBitBtn;
    txtDP: TLabeledEdit;
    qrCliente: TZQuery;
    qrAcao: TZQuery;
    qrAcao2: TZQuery;
    procedure Fechar1Click(Sender: TObject);
    procedure btnCadastrarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbClienteSelect(Sender: TObject);
    procedure txtDinheiroKeyPress(Sender: TObject; var Key: Char);
    procedure txtCCKeyPress(Sender: TObject; var Key: Char);
    procedure txtCDKeyPress(Sender: TObject; var Key: Char);
    procedure txtDescontoKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbClienteKeyPress(Sender: TObject; var Key: Char);
  private
    idCliente:integer;
  public
    caixa,idUsuario,data:string;
  end;

var
  pagamentos: Tpagamentos;

implementation

uses Biblioteca, Udm, UControleCliente;

{$R *.dfm}

procedure Tpagamentos.Fechar1Click(Sender: TObject);
begin
  if controleCliente.Visible=true then
  begin
    controleCliente.BitBtn1.Click;
  end;
  close;
end;

procedure Tpagamentos.btnCadastrarClick(Sender: TObject);
var d,cc,cd,desc,res:string;
label x;
begin
  if(txtDP.Text='')then
  begin
    ShowMessage('Débito igual a Zero');
    goto x;
  end;
  if(txtDP.Text='0,00')then
  begin
    ShowMessage('Débito igual a Zero');
    goto x;
  end;
  d:=txtDinheiro.Text;
  if d='' then d:='0';
  desc:=txtDesconto.Text;
  if desc='' then desc:='0';
  cc:=txtCC.Text;
  if cc='' then cc:='0';
  cd:=txtcd.Text;
  if cd='' then cd:='0';
  res:=FormatFloat('0.00',StrToFloat(d)+ StrToFloat(cc)+StrToFloat(cd)+StrToFloat(desc));

  if(StrToFloat(res) > StrToFloat(txtDP.Text))then
  begin
    ShowMessage('Total valor pago maior que o Débito');
    goto x;
  end;
  if StrToFloat(d)>0 then
    begin
      with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQl.Add('insert into pagamentos values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
        SQL.add(''''+IntToStr(idCliente)+''','''+idUsuario+''',''DINHEIRO'','''+Tiravirgula(d)+''',''1'')');
        ExecSQL;
      end;
    end;
    if StrToFloat(desc)>0 then
    begin
      with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQl.Add('insert into pagamentos values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
        SQL.add(''''+IntToStr(idCliente)+''','''+idUsuario+''',''DESCONTO'','''+Tiravirgula(desc)+''',''1'')');
        ExecSQL;
      end;
    end;
    if StrToFloat(cc)>0 then
    begin
      with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQl.Add('insert into pagamentos values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
        SQL.add(''''+IntToStr(idCliente)+''','''+idUsuario+''',''CCREDITO'','''+Tiravirgula(cc)+''',''1'')');
        ExecSQL;
      end;
    end;
    if StrToFloat(cD)>0 then
    begin
      with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQl.Add('insert into pagamentos values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
        SQL.add(''''+IntToStr(idCliente)+''','''+idUsuario+''',''CDEBITO'','''+Tiravirgula(cd)+''',''1'')');
        ExecSQL;
      end;
    end;
    txtDinheiro.Clear;
    txtCC.Clear;
    txtCD.Clear;
    txtTTdebito.Clear;
    txtDP.Clear;
    txtCD.Clear;
    txtDesconto.Clear;
    x:
end;

procedure Tpagamentos.FormShow(Sender: TObject);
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

procedure Tpagamentos.cbClienteSelect(Sender: TObject);
var ttd,pp:string;
begin
  if cbCliente.Text<>'' then
  begin
    msql(qrAcao2,'select id from cliente where nome='''+cbCliente.Text+'''',0,1);
    idCliente:=qrAcao2.fieldbyname('id').AsInteger;
    msql(qrAcao,'select sum(f.valor)as t from formapgto f inner join vendas v  on f.id_vendas=v.id where f.forma=''FIADO'' and v.id_cliente='''+IntToStr(idCliente)+''' and v.ativo=1',0,1);
    ttd:=qrAcao.fieldbyname('t').AsString;
    if ttd='' then ttd:='0';
    txtTTdebito.Text:=FormatFloat('0.00',StrToFloat(ttd));
    msql(qrAcao2,'select sum(valor)as t2 from pagamentos where id_cliente='''+IntToStr(idCliente)+''' and ativo=1',0,1);
    pp:=qrAcao2.fieldbyname('t2').AsString;
    if pp='' then pp:='0';
    txtpgParcial.Text:=FormatFloat('0.00',StrToFloat(pp));
    txtDP.Text:=FormatFloat('0.00',StrToFloat(ttd)-StrToFloat(pp));
  end
  else
  begin
    txtTTdebito.Clear;
    txtpgParcial.Clear;
    txtDP.Clear;
  end;
end;

procedure Tpagamentos.txtDinheiroKeyPress(Sender: TObject; var Key: Char);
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

procedure Tpagamentos.txtCCKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtcd.SetFocus;
  end;
  if key=#27 then
  begin
    txtDinheiro.SetFocus;
  end;
end;

procedure Tpagamentos.txtCDKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtDesconto.SetFocus;
  end;
  if key=#27 then
  begin
    txtCC.SetFocus;
  end;
end;

procedure Tpagamentos.txtDescontoKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    btnCadastrar.SetFocus;
  end;
  if key=#27 then
  begin
    txtCD.SetFocus;
  end;
end;

procedure Tpagamentos.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if key = vk_f9 then
  begin
    btnCadastrar.Click;
  end;
  if key = vk_f6 then
  begin
    Close;
  end;
  if key = vk_f12 then
  begin
    cbCliente.DroppedDown:=true;
    cbCliente.SetFocus;
  end;
end;

procedure Tpagamentos.cbClienteKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  txtDinheiro.SetFocus;
end;

end.
