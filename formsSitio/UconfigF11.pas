unit UconfigF11;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, StdCtrls, Grids, DBGrids, ZAbstractRODataset,
  ZAbstractDataset, ZDataset, Menus;

type
  TconfigF11 = class(TForm)
    qrCons: TZQuery;
    DBGrid1: TDBGrid;
    Label1: TLabel;
    cbCaixa: TComboBox;
    cbAtivo: TComboBox;
    Label2: TLabel;
    qr: TZQuery;
    Button1: TButton;
    Button2: TButton;
    DataSource2: TDataSource;
    Button3: TButton;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    qrCaix: TZQuery;
    procedure Button1Click(Sender: TObject);
    procedure Fechar1Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    idConf:string;
  end;

var
  configF11: TconfigF11;

implementation

uses Biblioteca, Udm;

{$R *.dfm}

procedure TconfigF11.Button1Click(Sender: TObject);
var at,ativo:string;
begin
  at:=cbAtivo.Text;
  if at='SIM' then
  begin
    ativo:='1';
    end
  else
  begin
    ativo:='0';
  end;

  if (cbCaixa.Text<>'')and(cbAtivo.Text<>'') then
  begin
    msql(qr,'insert into configf11 values(null,'''+ativo+''','''+cbCaixa.Text+''')',0,0);
 Button3.Click;
  end
  else
  begin
    ShowMessage('Todos os campos são obrigatórios');
  end;

end;

procedure TconfigF11.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure TconfigF11.Button3Click(Sender: TObject);
begin
  msql(qrCons,'select id,caixa,(case when ativo=1 then ''SIM'' else ''NÃO'' end)as ativo from configf11',0,1);
end;

procedure TconfigF11.DBGrid1DblClick(Sender: TObject);
begin
  cbCaixa.ItemIndex:= cbCaixa.Items.IndexOf(qrCons.fieldbyname('caixa').AsString);
  cbAtivo.ItemIndex:= cbAtivo.Items.IndexOf(qrCons.fieldbyname('ativo').AsString);
  idConf:= qrCons.fieldbyname('id').AsString;
end;

procedure TconfigF11.Button2Click(Sender: TObject);
var at,ativo:string;
begin
  at:=cbAtivo.Text;
  if at='SIM' then
  begin
    ativo:='1';
    end
  else
  begin
    ativo:='0';
  end;

  if (cbCaixa.Text<>'')and(cbAtivo.Text<>'') then
  begin
    msql(qr,'update configf11 set ativo='''+ativo+''',caixa='''+cbCaixa.Text+''' where id='''+idConf+'''',0,0);
  Button3.Click;
  end
  else
  begin
    ShowMessage('Todos os campos são obrigatórios');
  end;


end;

procedure TconfigF11.FormShow(Sender: TObject);
begin
  CarregarCaixasCombo(cbCaixa,qrCaix);
end;

end.
