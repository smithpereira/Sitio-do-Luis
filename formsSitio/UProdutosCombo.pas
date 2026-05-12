unit UProdutosCombo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, DB, Menus, StdCtrls, ExtCtrls,
  ZAbstractRODataset, ZAbstractDataset, ZDataset;

type
  TprodutoCombo = class(TForm)
    txtCombo: TLabeledEdit;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    qr: TZQuery;
    procedure Fechar1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  produtoCombo: TprodutoCombo;

implementation

uses UPDV, Udm;

{$R *.dfm}

procedure TprodutoCombo.Fechar1Click(Sender: TObject);
begin
  close;
end;

end.
