unit UValidaCombo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ZAbstractRODataset, ZAbstractDataset, ZDataset, Grids,
  DBGrids, StdCtrls, ExtCtrls, Menus;

type
  TvalidaCombo = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    combo: TLabeledEdit;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    qr: TZQuery;
    procedure Fechar1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    caixa:string;
  end;

var
  validaCombo: TvalidaCombo;

implementation

uses Biblioteca, Udm;

{$R *.dfm}

procedure TvalidaCombo.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure TvalidaCombo.FormShow(Sender: TObject);
begin
  with  qr do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select c.produto,coalesce(sum(e.creditoQtd)-sum(e.debitoQtd),0) as qtd from combo_produto c left join controleEstoque e ');
    SQL.Add('on c.produto=e.produto where e.ativo=1 and c.combo='''+combo.Text+''' and e.caixa='''+caixa+''' ');
    sql.Add('group by c.produto order by c.produto asc');
    open;
  end;
end;

end.
