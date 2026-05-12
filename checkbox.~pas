unit checkbox;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, DB, ZAbstractRODataset, ZAbstractDataset,
  ZDataset, StdCtrls, DBCtrls, ExtCtrls, Buttons;

type
  TForm3 = class(TForm)
    qr: TZQuery;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    Button1: TButton;
    qr2: TZQuery;
    BitBtn1: TBitBtn;
    Edit1: TEdit;
    cb: TCheckBox;
    Edit2: TEdit;
    Timer1: TTimer;
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure FormShow(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure cbClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form3: TForm3;

implementation

uses Biblioteca, Udm, Math;

{$R *.dfm}

procedure TForm3.DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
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

procedure TForm3.FormShow(Sender: TObject);
begin
  msql(qr,'select * from teste',0,1);
    msql(qr2,'select SUM(PRECO)as p from teste WHERE ATIVO=1',0,1);
    Edit1.Text:=qr2.fieldbyname('p').AsString;
end;

procedure TForm3.DBGrid1DblClick(Sender: TObject);
begin
  if not Assigned(qr.FindField('ativo')) then
    ModalResult := mrOk
  else begin
    qr.Edit;
    qr.FieldByName('ativo').AsInteger := IfThen(qr.FieldByName('ativo').asinteger = 1, 0, 1);
    qr.Post;
  end;
    msql(qr2,'select SUM(PRECO)as p from teste WHERE ATIVO=1',0,1);
    Edit1.Text:=qr2.fieldbyname('p').AsString;
end;

procedure TForm3.FormCreate(Sender: TObject);
var i : integer;
begin

end;

procedure TForm3.Button1Click(Sender: TObject);
begin
  msql(qr,'select * from teste',0,1);
  while not qr.eof do
  begin
    qr.Edit;
    qr.FieldByName('ativo').AsInteger := 1;
    qr.Post;
    qr.Next;
  end;
  msql(qr2,'select SUM(PRECO)as p from teste WHERE ATIVO=1',0,1);
  Edit1.Text:=qr2.fieldbyname('p').AsString;
end;

procedure TForm3.BitBtn1Click(Sender: TObject);
begin
  msql(qr,'select * from teste',0,1);
  while not qr.eof do
  begin
    qr.Edit;
    qr.FieldByName('ativo').AsInteger := 0;
    qr.Post;
    qr.Next;
  end;
    msql(qr2,'select SUM(PRECO)as p from teste WHERE ATIVO=1',0,1);
    Edit1.Text:=qr2.fieldbyname('p').AsString;
end;


procedure TForm3.cbClick(Sender: TObject);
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

end.
