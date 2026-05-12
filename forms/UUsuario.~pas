unit UUsuario;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, StdCtrls, ExtCtrls, Menus, DB,
  ZAbstractRODataset, ZAbstractDataset, ZDataset;

type
  Tusuario = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    txtNome: TLabeledEdit;
    DBGrid1: TDBGrid;
    btnCadastrar: TButton;
    DataSource1: TDataSource;
    qrManter: TZQuery;
    qrConsultar: TZQuery;
    btnConsultar: TButton;
    btnDesativar: TButton;
    txtLogin: TLabeledEdit;
    txtSenha: TLabeledEdit;
    procedure Fechar1Click(Sender: TObject);
    procedure btnCadastrarClick(Sender: TObject);
    procedure txtNomeKeyPress(Sender: TObject; var Key: Char);
    procedure btnConsultarClick(Sender: TObject);
    procedure btnDesativarClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  usuario: Tusuario;   idOrigem:integer;

implementation

uses Udm, Biblioteca;

{$R *.dfm}

procedure Tusuario.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure Tusuario.btnCadastrarClick(Sender: TObject);
begin
  if txtDesc.Text<>'' then
  begin
    with qrManter do
    begin
      Close;
      SQL.Clear;
      SQL.Add('insert into origem values(null,'''+txtDesc.Text+''',''1'')');
      ExecSQL;
      ShowMessage('Origem cadastrada com sucesso');
      btnConsultar.Click;
      txtDesc.Clear;
      txtDesc.SetFocus;
    end;
  end
  else
  begin
    ShowMessage('Descrição é obrigatório');
    txtDesc.SetFocus;
  end;
end;

procedure Tusuario.txtNomeKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    btnCadastrar.Click;
  end;
end;

procedure Tusuario.btnConsultarClick(Sender: TObject);
begin
  msql(qrConsultar,'select * from origem where ativo=1 order by descricao asc',0,1);
end;

procedure Tusuario.btnDesativarClick(Sender: TObject);
var rp:integer;
begin
  rp:=application.MessageBox('Deseja excluir o registro?','Confirmação',4);
  if rp=6 then
  begin
    msql(qrManter,'update origem set ativo=''0'' where idOrigem='''+IntToStr(idOrigem)+'''',0,0);
    txtDesc.Clear;
    btnConsultar.Click;
    idOrigem:=-1;
  end;
end;

procedure Tusuario.DBGrid1DblClick(Sender: TObject);
begin
  txtDesc.Text:=qrConsultar.fieldbyname('descricao').AsString;
  idOrigem:=qrConsultar.fieldbyname('idOrigem').AsInteger;
end;

end.
