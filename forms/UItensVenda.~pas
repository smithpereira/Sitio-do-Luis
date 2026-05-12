unit UItensVenda;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, Menus, StdCtrls, ExtCtrls, DB,
  ZAbstractRODataset, ZAbstractDataset, ZDataset;

type
  TitensVenda = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    DBGrid1: TDBGrid;
    txtCV: TLabeledEdit;
    txtNome: TLabeledEdit;
    qrC: TZQuery;
    DataSource1: TDataSource;
    procedure Fechar1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  itensVenda: TitensVenda;

implementation

uses Biblioteca, Udm;

{$R *.dfm}

procedure TitensVenda.Fechar1Click(Sender: TObject);
begin
Close;
end;

end.
