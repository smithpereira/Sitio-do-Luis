unit USelecionarMotivo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Menus, DB, ZAbstractRODataset, ZAbstractDataset,
  ZDataset;

type
  TselecionarMotivo = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    cbMotivo: TComboBox;
    qr: TZQuery;
    Button1: TButton;
    procedure Fechar1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  selecionarMotivo: TselecionarMotivo;

implementation

uses Biblioteca, Udm, UPDV;

{$R *.dfm}

procedure TselecionarMotivo.Fechar1Click(Sender: TObject);
begin
close;
end;

procedure TselecionarMotivo.FormShow(Sender: TObject);
begin
  msql(qr,'select * from motivo where ativo=1 order by descricao asc',0,1);
  cbMotivo.Items.Clear;
  cbMotivo.Items.Add('');
  with qr do
  begin
    while not qr.Eof do
      begin
        cbMotivo.Items.Add(qr.fieldbyname('descricao').AsString);
        qr.Next;
      end;
  end;
end;

procedure TselecionarMotivo.Button1Click(Sender: TObject);
begin
 if cbMotivo.Text<>'' then
 begin
  pdv.motivo:=cbMotivo.Text;
  pdv.btnEstornarClick(Sender);
  close;
 end
 else
 begin
   ShowMessage('Motivo é obrigatório');
 end;
end;

end.
