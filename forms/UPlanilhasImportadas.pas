unit UPlanilhasImportadas;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ZAbstractRODataset, ZAbstractDataset, ZDataset, Menus,
  Grids, DBGrids;

type
  Tplanilhas = class(TForm)
    DBGrid1: TDBGrid;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    DataSource1: TDataSource;
    qr: TZQuery;
    procedure Fechar1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  planilhas: Tplanilhas;

implementation

uses Biblioteca, Udm;

{$R *.dfm}

procedure Tplanilhas.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure Tplanilhas.FormShow(Sender: TObject);
begin
  msql(qr,'select * from finalizaze order by dtCad desc',0,1);
end;

end.
