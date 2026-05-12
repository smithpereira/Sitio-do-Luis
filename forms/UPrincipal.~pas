unit UPrincipal;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, StdCtrls, Buttons, ComCtrls, ToolWin, ExtCtrls;

type
  Tprincipal = class(TForm)
    MainMenu1: TMainMenu;
    Sair1: TMenuItem;
    SairdoSistema1: TMenuItem;
    btnLogar: TBitBtn;
    BitBtn2: TBitBtn;
    btnFechar: TBitBtn;
    sb: TStatusBar;
    Timer1: TTimer;
    procedure SairdoSistema1Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
  private
    { Private declarations }
  public
    data:string;idUsuario:integer; idArea:integer;
  end;

var
  principal: Tprincipal;

implementation




{$R *.dfm}

procedure Tprincipal.SairdoSistema1Click(Sender: TObject);
begin
  Application.Terminate;
end;

procedure Tprincipal.Timer1Timer(Sender: TObject);
begin
  sb.Panels[1].Text:= TimeToStr(now);
end;

end.
