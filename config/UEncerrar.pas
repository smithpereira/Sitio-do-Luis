unit UEncerrar;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, DB, ZAbstractRODataset, ZAbstractDataset, ZDataset,
  Grids, DBGrids;

type
  TabrirCaixa = class(TForm)
    qr: TZQuery;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    qrAcao: TZQuery;
    procedure Fechar1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  abrirCaixa: TabrirCaixa;

implementation

uses Biblioteca, Udm, ULogin;

{$R *.dfm}

procedure TabrirCaixa.Fechar1Click(Sender: TObject);
begin
 close;
end;

procedure TabrirCaixa.FormShow(Sender: TObject);
begin
  msql(qr,'select * from encerra_caixa order by dtCad desc',0,1);
end;

procedure TabrirCaixa.DBGrid1DblClick(Sender: TObject);
var rp:integer;
begin
         rp:=application.MessageBox('Deseja abrir o caixa?','Confirmação',4);
         if rp=6 then
        begin
            msql(qrAcao,'delete from encerra_caixa where id='''+qr.fieldbyname('id').AsString+'''',0,0 );
            close;
         end;
end;

end.
