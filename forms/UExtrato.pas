unit UExtrato;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, DB, ZAbstractRODataset, ZAbstractDataset,
  ZDataset, StdCtrls, DBCtrls, ExtCtrls, Buttons;

type
  Textrato = class(TForm)
    qr: TZQuery;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    Button1: TButton;
    qr2: TZQuery;
    BitBtn1: TBitBtn;
    Edit1: TEdit;
    Edit2: TEdit;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure FormShow(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  extrato: Textrato;

implementation

uses Biblioteca, Udm, Math;

{$R *.dfm}

procedure Textrato.DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
   const IsChecked : array[Boolean] of Integer =
       (DFCS_BUTTONCHECK, DFCS_BUTTONCHECK or DFCS_CHECKED);

 var
  R: TRect;
  Check: integer;
begin
  inherited;
  if Assigned(qr.FindField('ativo')) and (Column.Index = 0) then begin
    if (qr.FieldByName('ativo').Value = 1) then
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

procedure Textrato.FormShow(Sender: TObject);
begin
  msql(qr,'select * from teste',0,1);
    msql(qr2,'select SUM(vl)as p from teste WHERE ATIVO=1',0,1);
    Edit1.Text:=qr2.fieldbyname('p').AsString;
end;

procedure Textrato.DBGrid1DblClick(Sender: TObject);
begin
  if not Assigned(qr.FindField('ativo')) then
    ModalResult := mrOk
  else begin
    qr.Edit;
    qr.FieldByName('ativo').AsInteger := IfThen(qr.FieldByName('ativo').asinteger = 1, 0, 1);
    qr.Post;
  end;
    msql(qr2,'select SUM(vl)as p from teste WHERE ATIVO=1',0,1);
    Edit1.Text:=qr2.fieldbyname('p').AsString;
end;

procedure Textrato.FormCreate(Sender: TObject);
var i : integer;
begin

end;

procedure Textrato.Button1Click(Sender: TObject);
begin
  msql(qr,'select * from vendas_pgto',0,1);
  while not qr.eof do
  begin
    qr.Edit;
    qr.FieldByName('sel').AsInteger := 1;
    qr.Post;
    qr.Next;
  end;
  msql(qr2,'select SUM(fiado)as p from vendas_pgto WHERE sel=1',0,1);
  Edit1.Text:=qr2.fieldbyname('p').AsString;
end;

procedure Textrato.BitBtn1Click(Sender: TObject);
begin
  msql(qr,'select * from vendas_pgto',0,1);
  while not qr.eof do
  begin
    qr.Edit;
    qr.FieldByName('sel').AsInteger := 0;
    qr.Post;
    qr.Next;
  end;
    msql(qr2,'select SUM(fiado)as p from vendas_pgto WHERE sel=1',0,1);
    Edit1.Text:=qr2.fieldbyname('p').AsString;
end;


procedure Textrato.Button2Click(Sender: TObject);
var preco,total,t,g:string; var saldoDevedor,valorPago,pagoParcial:real;
label x, y;
begin

  msql(qr2,'update teste set vl2=0',0,0);
  with qr do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select * from teste where ativo=0 order by vl desc');
    Open;
  end;
  total:='0';
  valorPago:=StrToFloat(Edit2.Text);
  msql(qr2,'select sum(vl) as ttVl1 from teste where ativo=0',0,1);
  g:=qr2.fieldbyname('ttvl1').AsString;
  if g='' then g:='0';
  if StrToFloat(g) <   valorPago then
  begin
    ShowMessage('Fiado com valor menor');
    goto x;
  end;
    while not qr.Eof do
    begin
      preco:= FormatFloat('0.00',StrToFloat(qr.FieldByName('vl').AsString));
      pagoParcial:= StrToFloat(qr.FieldByName('vl2').AsString);

     if valorPago <= StrToFloat(preco) then
      begin
        msql(qr2,'select sum(vl) as ttVl1 from teste where ativo=0',0,1);
        if StrToFloat(qr2.fieldbyname('ttvl1').AsString) <   valorPago then
        begin
          ShowMessage('Fiado com valor menor');
          goto x;
        end
        else
        begin
          valorPago:= StrToFloat(preco) -  valorPago;
          qr.Edit;
          qr.FieldByName('ativo').AsInteger := 1;
          qr.FieldByName('vl2').asFloat := valorPago;
          qr.Post;
          goto x;
        end;
      end
      else
      begin

        repeat

        if valorPago <= StrToFloat(preco) then
        begin
          msql(qr2,'select sum(vl) as ttVl1 from teste where ativo=0',0,1);
          if StrToFloat(qr2.fieldbyname('ttvl1').AsString) <   valorPago then
          begin
            ShowMessage('Fiado com valor menor');
            goto x;
          end
          else
          begin
            valorPago:= StrToFloat(preco) -  valorPago;
            qr.Edit;
            qr.FieldByName('ativo').AsInteger := 1;
            qr.FieldByName('vl2').asFloat := valorPago;
            qr.Post;
            qr.next;
          //  goto x;
          end;
        end;
        if valorPago > StrToFloat(preco) then
        begin

          qr.Edit;
          qr.FieldByName('ativo').AsInteger := 1;
          qr.FieldByName('vl2').asFloat := 0;
          qr.Post;
          valorPago :=  valorPago - StrToFloat(preco);
         // valorPago:=StrToFloat(preco);
          qr.Next;

          if valorPago <= StrToFloat(preco) then
          begin

            valorPago:=StrToFloat(qr.FieldByName('vl').AsString) - valorPago;
                      ShowMessage('ValorPago '+FloatToStr(valorPago));
            qr.Edit;
            qr.FieldByName('ativo').AsInteger := 1;
            qr.FieldByName('vl2').asFloat := valorPago;
            qr.Post;
            goto x;
          end
          else
          begin
            if valorPago > StrToFloat(preco) then
            begin
              valorPago :=  valorPago - StrToFloat(preco);
              qr.Edit;
              qr.FieldByName('ativo').AsInteger := 1;
              qr.FieldByName('vl2').asFloat := valorPago;
              qr.Post;
              qr.Next;
            end;
          end;
        end;
       until(not qr.Eof);
        qr.Next;
      end;
    end;

  x:

  msql(qr2,'select SUM(vl)as p from teste WHERE ATIVO=1',0,1);
  Edit1.Text:=qr2.fieldbyname('p').AsString;

  with qr do
  begin
    Close;
    SQL.Clear;
    Sql.add('select * from teste where ativo=0');
    Open;
  end;

end;

procedure Textrato.Button3Click(Sender: TObject);
var fiado,vlPago,aux:real;
label x;
begin
  with qr do
  begin
    Close;
    SQL.Clear;
    Sql.add('select * from teste where ativo=0 order by vl desc');
    Open;
  end;
  vlPago:=StrToFloat(Edit2.Text);
  aux:=0;
  while(not qr.Eof)do
  begin
    fiado:= StrToFloat(qr.fieldbyname('vl').AsString);
     // 11               10

       if vlPago <= fiado then
       begin
        vlPago:= fiado - vlPago;
        qr.Edit;
        qr.FieldByName('ativo').AsInteger := 1;
        qr.FieldByName('vl2').asFloat := vlPago;
        qr.Post;
        goto x;
      end;
       if vlPago > fiado then   //   3 - 1 = 2
       begin
        vlPago:=vlPago - fiado;
        qr.Edit;
        qr.FieldByName('ativo').AsInteger := 1;
        qr.FieldByName('vl2').asFloat := vlPago;
        qr.Post;
        qr.Next;
      end;
  end;
  x:
  with qr do
  begin
    Close;
    SQL.Clear;
    Sql.add('select * from teste  order by vl desc');
    Open;
  end;
end;

procedure Textrato.Button4Click(Sender: TObject);
var fiado,vlPago,aux:real; 
label x;
begin
  with qr do
  begin
    Close;
    SQL.Clear;
    Sql.add('select vp.fiado,vp.vlPago,vp.sel,vp.id_venda from vendas_pgto vp inner join vendas v on vp.id_venda=v.id inner join cliente c on v.id_cliente=c.id');
    Open;
  end;
  vlPago:=StrToFloat(Edit2.Text);
  aux:=0;
  while(not qr.Eof)do
  begin
     fiado:= StrToFloat(qr.fieldbyname('fiado').AsString);
     if vlPago > fiado then
     begin
        vlPago:= vlPago - fiado;
        qr.Edit;
        qr.FieldByName('sel').AsInteger := 1;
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
        qr.Post;
        goto x;
     end
     else

     if vlPago = fiado then
     begin
        qr.Edit;
        qr.FieldByName('sel').AsInteger := 1;
        qr.FieldByName('vlPago').asFloat := 0;
        qr.FieldByName('fiado').asFloat := 0;
        qr.Post;
        goto x;
     end;
  end;
  x:
  while(not qr.Eof)do
  begin
     fiado:= StrToFloat(qr.fieldbyname('fiado').AsString);
     if fiado > 0 then
     begin
        qr.Edit;
        qr.FieldByName('sel').AsInteger := 0;
        qr.Post;
     end;
  qr.next;
  end;
  with qr do
  begin
    Close;
    SQL.Clear;
    Sql.add('select vp.fiado,vp.vlPago,vp.sel,vp.id_venda from vendas_pgto vp inner join vendas v on vp.id_venda=v.id inner join cliente c on v.id_cliente=c.id');
    Open;
  end;

end;

end.
