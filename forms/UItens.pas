unit UItens;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, Menus;

type
  TItens = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    procedure Fechar1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Itens: TItens;

implementation

{$R *.dfm}

procedure TItens.Fechar1Click(Sender: TObject);
begin
  close;
end;

end.
