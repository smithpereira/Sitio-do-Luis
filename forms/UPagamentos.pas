unit UPagamentos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Menus, Buttons, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset, Grids, DBGrids;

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
    qrV: TZQuery;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    qr: TZQuery;
    qr2: TZQuery;
    txtTotal: TLabeledEdit;
    txtNome: TEdit;
    DBGrid2: TDBGrid;
    DataSource2: TDataSource;
    lbNome: TLabel;
    qrAcao3: TZQuery;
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
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure txtNomeChange(Sender: TObject);
    procedure DBGrid2KeyPress(Sender: TObject; var Key: Char);
    procedure txtNomeKeyPress(Sender: TObject; var Key: Char);
  private
    idCliente:integer;
  public
    caixa,idUsuario,data:string;
    naoPodeInserir:Boolean;
  end;

var
  pagamentos: Tpagamentos;

implementation

uses Biblioteca, Udm, UControleCliente, Math;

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
var d,cc,cd,desc,res:string; fiado,vlPago,aux:real; idPg:integer;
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


 // end;

  if StrToFloat(d)>0 then
    begin
      with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQl.Add('insert into pagamentos values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
        SQL.add(''''+IntToStr(idCliente)+''','''+idUsuario+''',''DINHEIRO'','''+Tiravirgula(d)+''',''1'','''+IntToStr(idPg)+''')');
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
        SQL.add(''''+IntToStr(idCliente)+''','''+idUsuario+''',''DESCONTO'','''+Tiravirgula(desc)+''',''1'','''+IntToStr(idPg)+''')');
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
        SQL.add(''''+IntToStr(idCliente)+''','''+idUsuario+''',''CCREDITO'','''+Tiravirgula(cc)+''',''1'','''+IntToStr(idPg)+''')');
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
        SQL.add(''''+IntToStr(idCliente)+''','''+idUsuario+''',''CDEBITO'','''+Tiravirgula(cd)+''',''1'','''+IntToStr(idPg)+''')');
        ExecSQL;
      end;
    end;
 


      msql(qrV,'select p.id from pagamentos p where p.id_cliente='''+IntToStr(idCliente)+''' order by id desc limit 1',0,1);
  idpg:=qrV.fieldbyname('id').AsInteger;

  with qr do
  begin
    Close;
    SQL.Clear;
    Sql.add('select vp.id_pgto,vp.fiado,vp.vlPago,vp.sel,vp.id_venda from vendas_pgto vp inner join vendas v on vp.id_venda=v.id inner join cliente c on v.id_cliente=c.id');
    SQL.Add('where v.id_cliente='''+IntToStr(idCliente)+''' order by vp.id asc');
    Open;
  end;
  vlPago:=StrToFloat(res);
  aux:=0;
  while(not qr.Eof)do
  begin
    msql(qrAcao,'insert into vendas_pg values(null,'''+caixa+''','''+qr.fieldbyname('id_venda').AsString+''','''+IntToStr(idPg)+''')',0,0);

     fiado:= StrToFloat(qr.fieldbyname('fiado').AsString);
     if vlPago > fiado then
     begin
        vlPago:= vlPago - fiado;
        qr.Edit;
        qr.FieldByName('sel').AsInteger := 1;
        qr.FieldByName('id_pgto').AsInteger := idPg;
        qr.FieldByName('vlPago').asFloat := 0;
        qr.FieldByName('fiado').asFloat := 0;
        qr.Post;
        qr.next;
     end
     else

     if vlPago < fiado then
     begin
        aux:=fiado - vlPago;
        qr.Edit;
        qr.FieldByName('sel').AsInteger := 0;
        qr.FieldByName('vlPago').asFloat := 0;
        qr.FieldByName('fiado').asFloat := aux;
        qr.FieldByName('id_pgto').AsInteger := idPg;
        qr.Post;
      //  msql(qrAcao,'insert into vendas_pg values(null,'''+caixa+''','''+qr.fieldbyname('id_venda').AsString+''','''+IntToStr(idPg)+''')',0,0);
        goto x;
     end
     else

     if vlPago = fiado then
     begin
        qr.Edit;
        qr.FieldByName('sel').AsInteger := 1;
        qr.FieldByName('vlPago').asFloat := 0;
        qr.FieldByName('fiado').asFloat := 0;
        qr.FieldByName('id_pgto').AsInteger := idPg;
        qr.Post;
      //  msql(qrAcao,'insert into vendas_pg values(null,'''+caixa+''','''+qr.fieldbyname('id_venda').AsString+''','''+IntToStr(idPg)+''')',0,0);
        goto x;
     end;
  end;

   x:
    txtDinheiro.Clear;
    txtCC.Clear;
    txtCD.Clear;
    txtTTdebito.Clear;
    txtDP.Clear;
    txtCD.Clear;
    txtDesconto.Clear;
    lbNome.Visible:=false;
    txtNome.Clear;
    txtNome.SetFocus;

end;

procedure Tpagamentos.FormShow(Sender: TObject);
begin
  lbNome.Visible:=false;
  txtNome.SetFocus;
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
   // msql(qrV,'select v.pg,v.id as id_vendas,f.valor as total from vendas v inner join formapgto f on f.id_vendas=v.id where v.id_cliente='''+IntToStr(idCliente)+'''and v.ativo=1  order by v.id',0,1);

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
    txtNome.SetFocus;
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
    txtNome.SetFocus;
  end;
end;

procedure Tpagamentos.cbClienteKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  txtDinheiro.SetFocus;
end;

procedure Tpagamentos.DBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
 var
  R: TRect;
  Check: integer;
begin
  inherited;
  if Assigned(qrV.FindField('pg')) and (Column.Index = 0) then begin
    if (qrV.FieldByName('pg').Value = 1) then
      Check := DFCS_BUTTONCHECK or DFCS_CHECKED
    else
      Check := DFCS_BUTTONCHECK;
    DBGrid1.Canvas.FillRect(Rect);
    R := Rect;
    InflateRect(R, -2, -2);
    DrawFrameControl(DBGrid1.Canvas.Handle, R, DFC_BUTTON, Check);
  end else
    DBGrid1.DefaultDrawColumnCell(Rect, DataCol, Column, State);

end;

procedure Tpagamentos.DBGrid1DblClick(Sender: TObject);
begin
  if not Assigned(qrV.FindField('pg')) then
    ModalResult := mrOk
  else begin
    qrV.Edit;
    qrV.FieldByName('pg').AsInteger := IfThen(qrV.FieldByName('pg').asinteger = 1, 0, 1);
    qrV.Post;
  end;
end;

procedure Tpagamentos.CheckBox1Click(Sender: TObject);
var total,aux:real; I:integer;
label x;
begin
 { aux:=0;
  msql(qrAcao2,'select id from cliente where nome='''+cbCliente.Text+'''',0,1);
  idCliente:=qrAcao2.fieldbyname('id').AsInteger;
  msql(qr,'select v.pg,v.id as id_vendas,f.valor as total from vendas v inner join formapgto f on f.id_vendas=v.id where v.id_cliente='''+IntToStr(idCliente)+'''and v.ativo=1  order by v.id',0,1);
  while not qr.Eof do
  begin
    total:= qr.FieldByName('total').AsFloat - qr.FieldByName('valorPago').AsFloat;
    if total= StrToFloat(txtTotal.Text)then
    begin
      aux:= total + qr.FieldByName('valorPago').AsFloat;
      msql(qrAcao,'update vendas set valorPago='''+Tiravirgula(FloatToStr(aux))+''' where id_cliente='''+IntToStr(idCliente)+''' and id='''+qr.FieldByName('id').AsString+'''',0,0);
      goto x;
      end;
      if total < StrToFloat(txtTotal.Text)then
      begin
        aux:= StrToFloat(txtTotal.Text) - total;
        msql(qrAcao,'update vendas set valorPago=valorPago+'''+Tiravirgula(FloatToStr(aux))+''' where id_cliente='''+IntToStr(idCliente)+''' and id='''+qr.FieldByName('id').AsString+'''',0,0);
        total:=aux;
      end;

     if total > StrToFloat(txtTotal.Text)then
     begin
      aux:= total - StrToFloat(txtTotal.Text);
      msql(qrAcao,'update vendas set valorPago=valorPago+'''+Tiravirgula(txtTotal.Text)+''' where id_cliente='''+IntToStr(idCliente)+''' and id='''+qr.FieldByName('id').AsString+'''',0,0);
      total:=aux;
      goto x;
     end;
    end;
    qr.Next;
  end;
x:
 // msql(qr2,'select SUM(total)as p from vendas WHERE pg=1 and idCliente='''+IntToStr(idCliente)+'''',0,1);
//  txtt.Text:=qr2.fieldbyname('p').AsString;
cbCliente.OnSelect(Sender); }

end;

procedure Tpagamentos.txtNomeChange(Sender: TObject);
begin
  if txtNome.Text<>'' then
  begin
    lbNome.Visible:=false;
    msql(qrAcao2,'select id,nome from cliente where nome like '''+txtNome.Text+'%'' and ativo=1',0,1);
  end
  ELSE
  begin
    txtTTdebito.Clear;
    txtpgParcial.Clear;
    txtDP.Clear;
    qrAcao2.SQL.Clear;
    lbNome.Caption:='';
  end;
end;

procedure Tpagamentos.DBGrid2KeyPress(Sender: TObject; var Key: Char);
var ttd,pp:string;
begin
  IF KEY=#13 then
  begin
     idCliente:=qrAcao2.fieldbyname('id').AsInteger;
     if idCliente > 0 then
     begin
       lbNome.Caption:=qrAcao2.fieldbyname('nome').AsString;
       lbNome.Visible:=true;
       msql(qrAcao,'select sum(f.valor)as t from formapgto f inner join vendas v  on f.id_vendas=v.id where f.forma=''FIADO'' and v.id_cliente='''+IntToStr(idCliente)+''' and v.ativo=1',0,1);
      ttd:=qrAcao.fieldbyname('t').AsString;
      if ttd='' then ttd:='0';
      txtTTdebito.Text:=FormatFloat('0.00',StrToFloat(ttd));
      msql(qrAcao3,'select sum(valor)as t2 from pagamentos where id_cliente='''+IntToStr(idCliente)+''' and ativo=1',0,1);
      pp:=qrAcao3.fieldbyname('t2').AsString;
      if pp='' then pp:='0';
      txtpgParcial.Text:=FormatFloat('0.00',StrToFloat(pp));
      txtDP.Text:=FormatFloat('0.00',StrToFloat(ttd)-StrToFloat(pp));
      txtDinheiro.SetFocus;
     end
     else
     begin
       lbNome.Caption:='';
       lbNome.Visible:=false;
        txtTTdebito.Clear;
        txtpgParcial.Clear;
        txtDP.Clear;
        qrAcao2.SQL.Clear;
     end;

  end;
  if key=#27 then
  begin
    txtNome.SetFocus;
       lbNome.Caption:='';
       lbNome.Visible:=false;
        txtTTdebito.Clear;
        txtpgParcial.Clear;
        txtDP.Clear;
        qrAcao2.SQL.Clear;
  end;

end;

procedure Tpagamentos.txtNomeKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    DBGrid2.SetFocus;
  end;
end;

end.
