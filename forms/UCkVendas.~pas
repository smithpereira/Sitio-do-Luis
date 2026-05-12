unit UCkVendas;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, DB, ZAbstractRODataset, ZAbstractDataset,
  ZDataset, StdCtrls, DBCtrls, ExtCtrls, Buttons, Menus;

type
  TckVendas = class(TForm)
    qr: TZQuery;
    DataSource1: TDataSource;
    Button1: TButton;
    qr2: TZQuery;
    BitBtn1: TBitBtn;
    Edit1: TEdit;
    cb: TCheckBox;
    Edit2: TEdit;
    Timer1: TTimer;
    MainMenu1: TMainMenu;
    Fecha1: TMenuItem;
    DBGrid1: TDBGrid;
    txtProduto: TLabeledEdit;
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure FormShow(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure cbClick(Sender: TObject);
    procedure Fecha1Click(Sender: TObject);
    procedure txtProdutoChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ckVendas: TckVendas;

implementation

uses Biblioteca, Udm, Math;

{$R *.dfm}

procedure TckVendas.DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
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

procedure TckVendas.FormShow(Sender: TObject);
begin
  msql(qr,'select * from produto order by descricao asc',0,1);
end;

procedure TckVendas.DBGrid1DblClick(Sender: TObject);
begin
  if not Assigned(qr.FindField('sel')) then
    ModalResult := mrOk
  else begin
    qr.Edit;
    qr.FieldByName('sel').AsInteger := IfThen(qr.FieldByName('sel').asinteger = 1, 0, 1);
    qr.Post;
  end;
end;

procedure TckVendas.Button1Click(Sender: TObject);
begin
  msql(qr,'select * from produto order by descricao asc',0,1);
  while not qr.eof do
  begin
    qr.Edit;
    qr.FieldByName('sel').AsInteger := 1;
    qr.Post;
    qr.Next;
  end;
end;

procedure TckVendas.BitBtn1Click(Sender: TObject);
begin
  msql(qr,'select * from produto order by descricao asc',0,1);
  while not qr.eof do
  begin
    qr.Edit;
    qr.FieldByName('sel').AsInteger := 0;
    qr.Post;
    qr.Next;
  end;
end;


procedure TckVendas.cbClick(Sender: TObject);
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

procedure TckVendas.Fecha1Click(Sender: TObject);
begin
  Close;
end;

procedure TckVendas.txtProdutoChange(Sender: TObject);
begin
  if txtProduto.Text<>'' then
  begin
    msql(qr,'select * from produto where descricao like '''+txtProduto.Text+'%'' order by descricao asc',0,1);
  end
  else
  begin
    msql(qr,'select * from produto order by descricao asc',0,1);
  end;
end;

end.
