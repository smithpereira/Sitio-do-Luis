unit UAtivarDesativarProdutos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, Grids, DBGrids, StdCtrls, ExtCtrls, DB,
  ZAbstractRODataset, ZAbstractDataset, ZDataset;

type
  TativarDesativarProduto = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    txtProduto: TLabeledEdit;
    DBGrid1: TDBGrid;
    qr: TZQuery;
    DataSource1: TDataSource;
    Button1: TButton;
    procedure txtProdutoChange(Sender: TObject);
    procedure Fechar1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ativarDesativarProduto: TativarDesativarProduto;

implementation

uses Biblioteca, Udm, Math, UEstoque;

{$R *.dfm}

procedure TativarDesativarProduto.txtProdutoChange(Sender: TObject);
begin
  if txtProduto.Text<>'' then
  begin
    msql(qr,'select id,ativo,descricao,(case when ativo=1 then ''SIM'' else ''NÃO'' end)as status from produto where descricao like '''+txtProduto.Text+'%'' order by descricao asc',0,1);
  end;
end;

procedure TativarDesativarProduto.Fechar1Click(Sender: TObject);
begin
  estoque.FormShow(Sender);
  close;
end;

procedure TativarDesativarProduto.Button1Click(Sender: TObject);
begin
    msql(qr,'select id,ativo,descricao,(case when ativo=1 then ''SIM'' else ''NÃO'' end)as status from produto order by descricao asc',0,1);

end;

procedure TativarDesativarProduto.DBGrid1DrawColumnCell(Sender: TObject;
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

procedure TativarDesativarProduto.DBGrid1DblClick(Sender: TObject);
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
  end;
  qr.RecNo := vRecNo;
end;

end.
