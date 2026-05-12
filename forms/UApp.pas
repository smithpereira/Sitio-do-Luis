unit UApp;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ZAbstractRODataset, ZAbstractDataset, ZDataset, StdCtrls,
  Menus;

type
  TForm1 = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    Button1: TButton;
    qr: TZQuery;
    qrRemote: TZQuery;
    procedure Fechar1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses Biblioteca, Udm;

{$R *.dfm}

procedure TForm1.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
//ordem de serviço
  msql(qr,'select * from ordemservico where ativo = 1 and situacao=''AGUARDANDO''',0,1);
  while(not qr.eof)do
  begin
    with qrRemote do
    begin
      Close;
      SQL.Clear;
      SQL.Add('insert into ordemservico values('''+qr.fieldbyname('idOs').AsString+''','''+qr.fieldbyname('id').AsString+''','''+convdata(qr.fieldbyname('dataCadastro').AsString)+''',,');
      SQL.Add(''''+qr.fieldbyname('id_cliente').AsString+''','''+qr.fieldbyname('servico').AsString+''','''+qr.fieldbyname('id_funcionario').AsString+''',');
      SQL.Add(''''+qr.fieldbyname('situacao').AsString+''','''+qr.fieldbyname('parecerCliente').AsString+''','''+qr.fieldbyname('parecerTecnico').AsString+''','''+qr.fieldbyname('material').AsString+''')');
      ExecSQL;
    end;
    qr.Next;
  end;
  ShowMessage('ok');
end;

end.
