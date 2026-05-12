unit UCkContraCheque;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, DB, ZAbstractRODataset, ZAbstractDataset,
  ZDataset, StdCtrls, DBCtrls,dateUtils, ExtCtrls, Buttons, Menus, ComCtrls;

type
  TckContraCheque = class(TForm)
    qr: TZQuery;
    DataSource1: TDataSource;
    qr2: TZQuery;
    BitBtn1: TBitBtn;
    Edit1: TEdit;
    cb: TCheckBox;
    Edit2: TEdit;
    Timer1: TTimer;
    MainMenu1: TMainMenu;
    Fecha1: TMenuItem;
    DBGrid1: TDBGrid;
    Label9: TLabel;
    dt1: TDateTimePicker;
    Label10: TLabel;
    Label11: TLabel;
    dt2: TDateTimePicker;
    BitBtn2: TBitBtn;
    qrCombo: TZQuery;
    txtValor: TLabeledEdit;
    btnCC: TBitBtn;
    qr3: TZQuery;
    cbFuncionario: TEdit;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure cbClick(Sender: TObject);
    procedure Fecha1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCCClick(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ckContraCheque: TckContraCheque;

implementation

uses Biblioteca, Udm, Math, uRelConsFuncionario2;

{$R *.dfm}

procedure TckContraCheque.DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
   const IsChecked : array[Boolean] of Integer =
       (DFCS_BUTTONCHECK, DFCS_BUTTONCHECK or DFCS_CHECKED);

 var
  R: TRect;
  Check: integer;
begin
  inherited;
  if Assigned(qr.FindField('sel')) and (Column.Index = 0) then begin
    if (qr.FieldByName('sel').Value = 1) then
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

procedure TckContraCheque.DBGrid1DblClick(Sender: TObject);
begin
  if not Assigned(qr.FindField('sel')) then
    ModalResult := mrOk
  else begin
    qr.Edit;
    qr.FieldByName('sel').AsInteger := IfThen(qr.FieldByName('sel').asinteger = 1, 0, 1);
    qr.Post;
  end;
end;

procedure TckContraCheque.BitBtn1Click(Sender: TObject);
begin
    with qr do
    begin
      Close;
      SQL.Clear;
      SQL.Add('(select m.dataCadastro,m.sel,m.descricao,m.debito from mov m where m.categoria=''PGTO FUNCIONARIOS'' and m.ativo=1 and m.funcionario='''+cbFuncionario.text+''' and m.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and m.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+''')order by dataCadastro desc  ');
      Open;
    end;
    while not qr.eof do
    begin
      qr.Edit;
      qr.FieldByName('sel').AsInteger := 0;
      qr.Post;
      qr.Next;
    end;
end;


procedure TckContraCheque.cbClick(Sender: TObject);
var preco,total:string;
label x;
begin
  msql(qr,'select * from teste where preco='''+Tiravirgula(edit2.Text)+'''',0,1);

    if qr.RecordCount > 0 then
    begin
      qr.Edit;
      qr.FieldByName('ativo').AsInteger := 1;
      qr.Post;
      goto x;
    end;
    msql(qr,'select * from teste',0,1);
    total:='0';
    while not qr.Eof do
    begin
      preco:= FormatFloat('0.00',StrToFloat(qr.FieldByName('preco').AsString)) ;

      if((StrToFloat(total))< StrToFloat(Edit2.Text))then
      begin
       if((StrToFloat(total)+ StrToFloat(preco))> StrToFloat(Edit2.Text))then
       begin
         qr.Next;
       end
       else
       begin
        qr.Edit;
        qr.FieldByName('ativo').AsInteger := 1;
        qr.Post;
        total:= FormatFloat('0.00',StrToFloat(total)+StrToFloat(preco)) ;
        qr.Next;
       end;
      end;
       if((StrToFloat(total))= StrToFloat(Edit2.Text))then
      begin
        goto x;
      end;
    end;
  x:
  msql(qr2,'select SUM(PRECO)as p from teste WHERE ATIVO=1',0,1);
  Edit1.Text:=qr2.fieldbyname('p').AsString;


end;

procedure TckContraCheque.Fecha1Click(Sender: TObject);
begin
  Close;
end;

procedure TckContraCheque.BitBtn2Click(Sender: TObject);
begin
 if (cbFuncionario.Text<>'') then
  begin
    with qr do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select m.dataCadastro,m.sel,m.descricao,m.debito from mov m  where m.categoria=''PGTO FUNCIONARIOS'' and m.funcionario = '''+cbFuncionario.text+''' and m.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and m.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''  ');
      Open;
    end;
    while not qr.eof do
    begin
      qr.Edit;
      qr.FieldByName('sel').AsInteger := 1;
      qr.Post;
      qr.Next;
    end;
  end;
end;

procedure TckContraCheque.FormShow(Sender: TObject);
begin
  dt1.Date:=StartOfTheMonth(Date);
  dt2.Date:=UltimoDiaMes(now);
  BitBtn2.Click;
end;

procedure TckContraCheque.btnCCClick(Sender: TObject);
label x;  var sm,md,db:string;
begin
if txtValor.Text='' then begin ShowMessage('Valor do salário é obrigatório'); goto x; end;
  with RelConsFuncionario2.qrRelGeral do
      begin
        Close;
        SQL.Clear;
        SQL.Add('(select v.id as cv,v.dataCadastro,CONCAT(''DESPESAS NO BAR - '',v.caixa)as descricao,');
        SQL.Add('sum((case when f.forma=''FIADO'' then f.valor else 0 end))as debito');
        SQL.Add('from vendas v inner join cliente c on c.id=v.id_cliente inner join formapgto f on f.id_vendas=v.id');
        SQL.Add('where c.ativo=1 and c.func=''SIM'' and c.nome='''+cbFuncionario.Text+''' and v.ativo=1 and  v.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+''' group by v.id,v.dataCadastro,v.caixa) ');
        SQL.Add('union all');
        SQL.Add('(select CASE m.caixa when '''' then ''F.MENSAL'' else m.caixa end as caixa,m.dataCadastro,m.descricao,m.debito from mov m where m.sel=1 and m.categoria=''PGTO FUNCIONARIOS'' and m.ativo=1 and m.funcionario='''+cbFuncionario.text+''' and m.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and m.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+''')order by dataCadastro desc  ');
        Open;
      end;
      RelConsFuncionario2.qrSalarioMes.Caption:=FormatFloat('0.00',StrToFloat(txtValor.Text));
      with qr3 do
      begin
        Close;
        SQL.Clear;
        SQL.Add('select sum(f.valor)as debito');
        SQL.Add('from vendas v inner join cliente c on c.id=v.id_cliente inner join formapgto f on f.id_vendas=v.id');
        SQL.Add('where f.forma=''FIADO'' and c.ativo=1 and c.func=''SIM'' and c.nome='''+cbFuncionario.Text+''' and v.ativo=1 and  v.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+''' ');
        Open;
      end;
      db:= qr3.fieldbyname('debito').AsString;
      if db='' then db:='0';
     RelConsFuncionario2.qrDB.Caption:=FormatFloat('0.00',StrToFloat(db));


      with qr3 do
      begin
        Close;
        SQL.Clear;
        SQL.Add('select sum(m.debito)as debito from mov m where m.sel=1 and m.categoria=''PGTO FUNCIONARIOS'' and m.ativo=1 and m.funcionario='''+cbFuncionario.text+''' and m.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and m.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''');
        Open;
      end;

      md:= qr3.fieldbyname('debito').AsString;
      if md='' then md:='0';

     RelConsFuncionario2.qrMD.Caption:=FormatFloat('0.00',StrToFloat(md));
     RelConsFuncionario2.qrSaldo.Caption:=FormatFloat('0.00', StrToFloat(txtValor.Text) - (StrToFloat(md)+ StrToFloat(db)));

     RelConsFuncionario2.qrData.Caption:='Funcionário: '+cbFuncionario.Text+' - '+DateToStr(Dt1.Date)+' Á '+DateToStr(Dt2.Date);
     RelConsFuncionario2.Preview;
     x:
end;

procedure TckContraCheque.BitBtn3Click(Sender: TObject);
begin
 if (cbFuncionario.Text<>'') then
  begin
    with qr do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select m.dataCadastro,m.sel,m.descricao,m.debito from mov m,controleFuncionario cf  where cf.id_mov =m.id and cf.funcionario = '''+cbFuncionario.text+''' and m.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and m.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''  ');
      Open;
    end;
    while not qr.eof do
    begin
      qr.Edit;
      qr.FieldByName('sel').AsInteger := 1;
      qr.Post;
      qr.Next;
    end;
  end;
end;

procedure TckContraCheque.BitBtn4Click(Sender: TObject);
label x;  var sm,md,db:string;
begin
if txtValor.Text='' then begin ShowMessage('Valor do salário é obrigatório'); goto x; end;
  with RelConsFuncionario2.qrRelGeral do
      begin
        Close;
        SQL.Clear;
        SQL.Add('(select v.id as cv,v.dataCadastro,CONCAT(''DESPESAS NO BAR - '',v.caixa)as descricao,');
        SQL.Add('sum((case when f.forma=''FIADO'' then f.valor else 0 end))as debito');
        SQL.Add('from vendas v inner join cliente c on c.id=v.id_cliente inner join formapgto f on f.id_vendas=v.id');
        SQL.Add('where c.ativo=1 and c.func=''SIM'' and c.nome='''+cbFuncionario.Text+''' and v.ativo=1 and  v.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+''' group by v.id,v.dataCadastro,v.caixa) ');
        SQL.Add('union all');
        SQL.Add('(select null,m.dataCadastro,m.descricao,m.debito from mov m,controleFuncionario cf where cf.id_mov=m.id and m.sel=1 and m.categoria=''PGTO FUNCIONARIOS'' and m.ativo=1 and cf.funcionario='''+cbFuncionario.text+''' and m.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and m.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+''')order by dataCadastro desc  ');
        Open;
      end;
      RelConsFuncionario2.qrSalarioMes.Caption:=FormatFloat('0.00',StrToFloat(txtValor.Text));
      with qr3 do
      begin
        Close;
        SQL.Clear;
        SQL.Add('select sum(f.valor)as debito');
        SQL.Add('from vendas v inner join cliente c on c.id=v.id_cliente inner join formapgto f on f.id_vendas=v.id');
        SQL.Add('where f.forma=''FIADO'' and c.ativo=1 and c.func=''SIM'' and c.nome='''+cbFuncionario.Text+''' and v.ativo=1 and  v.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+''' ');
        Open;
      end;
      db:= qr3.fieldbyname('debito').AsString;
      if db='' then db:='0';
     RelConsFuncionario2.qrDB.Caption:=FormatFloat('0.00',StrToFloat(db));


      with qr3 do
      begin
        Close;
        SQL.Clear;
        SQL.Add('select sum(m.debito)as debito from mov m,controleFuncionario cf where cf.id_mov=m.id and m.sel=1 and m.categoria=''PGTO FUNCIONARIOS'' and m.ativo=1 and cf.funcionario='''+cbFuncionario.text+''' and m.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and m.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''');
        Open;
      end;

      md:= qr3.fieldbyname('debito').AsString;
      if md='' then md:='0';

     RelConsFuncionario2.qrMD.Caption:=FormatFloat('0.00',StrToFloat(md));
     RelConsFuncionario2.qrSaldo.Caption:=FormatFloat('0.00', StrToFloat(txtValor.Text) - (StrToFloat(md)+ StrToFloat(db)));

     RelConsFuncionario2.qrData.Caption:='Funcionário: '+cbFuncionario.Text+' - '+DateToStr(Dt1.Date)+' Á '+DateToStr(Dt2.Date);
     RelConsFuncionario2.Preview;
     x:

end;

end.
