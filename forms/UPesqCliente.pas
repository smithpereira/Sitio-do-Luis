unit UPesqCliente;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Menus, Grids, DBGrids, ExtCtrls, Buttons;

type
  TpesqCliente = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    RadioButton3: TRadioButton;
    LabeledEdit1: TLabeledEdit;
    DBGrid1: TDBGrid;
    BitBtn4: TBitBtn;
    procedure Fechar1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  pesqCliente: TpesqCliente;

implementation

{$R *.dfm}

procedure TpesqCliente.Fechar1Click(Sender: TObject);
begin
Close;
end;

end.
