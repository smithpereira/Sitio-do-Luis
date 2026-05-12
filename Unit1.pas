unit Unit1;

interface

uses
  Windows, Messages, SysUtils,DateUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  TForm1 = class(TForm)
    Edit1: TEdit;
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses Biblioteca;

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
var
data,formatar,dataF: string;
d1,d2,d3,d4,d5,m1,m2,m3,m4,a1,a2,a3,a4:string;
begin

  ShowMessage(convdtAmericana('2/27/21'));

end;

end.
