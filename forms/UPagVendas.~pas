unit UPagVendas;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, DB, Menus, ZAbstractRODataset, ZAbstractDataset,
  ZDataset;

type
  TpagVendas = class(TForm)
    qr: TZQuery;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    procedure Fechar1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  pagVendas: TpagVendas;

implementation

uses Biblioteca, Udm;

{$R *.dfm}

procedure TpagVendas.Fechar1Click(Sender: TObject);
begin
  close;
end;

end.
