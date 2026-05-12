unit UControleUsuario;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus;

type
  TcontroleUsuario = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    Cadastro1: TMenuItem;
    procedure Fechar1Click(Sender: TObject);
    procedure Cadastro1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  controleUsuario: TcontroleUsuario;

implementation

uses uCadastroUsuario;

{$R *.dfm}

procedure TcontroleUsuario.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure TcontroleUsuario.Cadastro1Click(Sender: TObject);
begin
  manterusuario.ShowModal;
end;

end.
