unit UAtivarDesativarClientes;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, Grids, DBGrids, StdCtrls, ExtCtrls, DB,
  ZAbstractRODataset, ZAbstractDataset, ZDataset;

type
  TativarDesativarClientes = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    txtNome: TLabeledEdit;
    DBGrid1: TDBGrid;
    qr: TZQuery;
    DataSource1: TDataSource;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    procedure txtNomeChange(Sender: TObject);
    procedure Fechar1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ativarDesativarClientes: TativarDesativarClientes;

implementation

uses Biblioteca, Udm, Math, UControleCliente, UFormaPgto, UFormaPgtoMesa;

{$R *.dfm}

procedure TativarDesativarClientes.txtNomeChange(Sender: TObject);
begin
  if txtNome.Text<>'' then
  begin
    msql(qr,'select ativo,nome,(case when ativo=1 then ''SIM'' else ''NÃO'' end)as status,func from cliente where nome like '''+txtNome.Text+'%'' order by nome asc',0,1);
  end;
end;

procedure TativarDesativarClientes.Fechar1Click(Sender: TObject);
begin
  if controleCliente.Visible=true then
  begin
    controleCliente.FormShow(Sender);
  end;
  if formaPgto.Visible=true then
  begin
    formaPgto.cbCliente.SetFocus;
    formaPgto.cbCliente.DroppedDown:=true;
      formaPgto.carregarCliente;
  end;
  if formaPgtoMesa.Visible=true then
  begin
    formaPgtoMesa.cbCliente.SetFocus;
    formaPgtoMesa.cbCliente.DroppedDown:=true;
    formaPgtoMesa.carregarCliente;
  end;
  close;
end;

procedure TativarDesativarClientes.Button1Click(Sender: TObject);
begin
    msql(qr,'select ativo,nome,func,(case when ativo=1 then ''SIM'' else ''NÃO'' end)as status from cliente order by nome asc',0,1);
end;

procedure TativarDesativarClientes.DBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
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

procedure TativarDesativarClientes.DBGrid1DblClick(Sender: TObject);
var 
  vRecNo : Integer;
begin
  vRecNo := qr.RecNo;
  if not Assigned(qr.FindField('ativo')) then
    ModalResult := mrOk
  else begin
    qr.Edit;
    qr.FieldByName('ativo').AsInteger := IfThen(qr.FieldByName('ativo').asinteger = 1, 0, 1);
    qr.Post;

    {qrB2.Edit;
    qrB2.FieldByName('ativo').AsInteger := IfThen(qr.FieldByName('ativo').asinteger = 1, 0, 1);
    qrB2.Post;  }
  end;
  Button1.Click;
  qr.RecNo := vRecNo; 
end;

procedure TativarDesativarClientes.Button2Click(Sender: TObject);
begin
  msql(qr,'update cliente set ativo=1',0,0);
  //msql(qrB2,'update cliente set ativo=1',0,0);
  Button1.Click;
end;

procedure TativarDesativarClientes.Button3Click(Sender: TObject);
begin
  msql(qr,'update cliente set ativo=0',0,0);
 // msql(qrB2,'update cliente set ativo=0',0,0);
  Button1.Click;
end;

end.
