unit uFuncionario;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, Grids, DBGrids, StdCtrls, Mask, ExtCtrls, DB,
  ZAbstractRODataset, ZAbstractDataset, ZDataset, Buttons, ZConnection;

type
  Tfuncionario = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    gb: TGroupBox;
    Label13: TLabel;
    txtNome: TLabeledEdit;
    txtEndereco: TLabeledEdit;
    txtTel1: TLabeledEdit;
    txtDataNasc: TMaskEdit;
    txtCodigo: TLabeledEdit;
    DataSource1: TDataSource;
    btnGravar: TBitBtn;
    btnAlterar: TBitBtn;
    btnConsultar: TBitBtn;
    btnExcluir: TBitBtn;
    ZConnection1: TZConnection;
    qrConsfuncionarios: TZQuery;
    qrFuncionarios: TZQuery;
    gridFuncionarios: TDBGrid;
    procedure Fechar1Click(Sender: TObject);
    procedure btnConsultarClick(Sender: TObject);
    procedure gridfuncionariosDblClick(Sender: TObject);
    procedure btnGravarClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure txtNomeKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    function limpar:string;
  end;

var
  funcionario: Tfuncionario;

implementation

uses Biblioteca, udm, UFormaPgto, UControleFuncionario;

{$R *.dfm}

procedure Tfuncionario.Fechar1Click(Sender: TObject);
begin
  controleFuncionario.FormShow(Sender);
  close;
end;

function Tfuncionario.limpar: string;
begin
  txtCodigo.Clear;
  txtNome.Clear;
  txtEndereco.Clear;
  txtTel1.Clear;
  txtDataNasc.Clear;
end;

procedure Tfuncionario.btnConsultarClick(Sender: TObject);
begin
msql(qrConsfuncionarios,'select * from funcionario where ativo=1 order by nome asc',0,1);
end;

procedure Tfuncionario.gridfuncionariosDblClick(Sender: TObject);
begin
  txtCodigo.text:=qrConsfuncionarios.fieldbyname('id').asstring;
  txtNome.text:=qrConsfuncionarios.fieldbyname('nome').asstring;
  txtEndereco.text:=qrConsfuncionarios.fieldbyname('endereco').asstring;
  txtTel1.text:=qrConsfuncionarios.fieldbyname('telefones').asstring;
  txtDataNasc.text:=qrConsfuncionarios.fieldbyname('dataNasc').asstring;
end;

procedure Tfuncionario.btnGravarClick(Sender: TObject);
begin
  if txtDataNasc.Text = '  /  /    ' then txtDataNasc.Text:='11/11/1111';
  if txtNome.Text <> '' then
  begin
    msql(qrfuncionarios,'select nome from funcionario where nome='''+txtNome.Text+'''',0,1);
    if qrfuncionarios.RecordCount=1 then
    begin
      ShowMessage('funcionario Já existe');
    end
    else
    begin
      msql(qrfuncionarios,'insert into funcionario values(null,'''+txtNome.Text+''','''+txtEndereco.Text+''','''+txtTel1.Text+''','''+convdt(txtDataNasc.Text)+''',''1'')',0,0);
      showMessage('Registro cadastrado com sucesso');
      btnConsultar.Click;
      limpar;
    end;
  end;
end;

procedure Tfuncionario.BitBtn2Click(Sender: TObject);
begin
 { if (txtCodigo.Text <> '')and(txtNome.Text <> '' ) then
  begin
    if txtDataNasc.Text = '  /  /    ' then txtDataNasc.Text:='11/11/1111';
    msql(qrfuncionarios,'update funcionario set nome='''+txtNome.Text+''',endereco='''+txtEndereco.Text+''',tel1='''+txtTel1.Text+''',dataNasc='''+convdt(txtDataNasc.Text)+''' where id='''+txtCodigo.Text+'''',0,0);
    showMessage('Registro alterado com sucesso');
    btnConsultar.Click;
    limpar;
    btnAlterar.Enabled:=false;
  end;  }
end;

procedure Tfuncionario.btnExcluirClick(Sender: TObject);
begin
  if (txtCodigo.Text <> '') then
  begin
    msql(qrfuncionarios,'update funcionario set ativo=0 where id='''+txtCodigo.Text+'''',0,0);
    showMessage('Registro excluído com sucesso');
    btnConsultar.Click;
    limpar;
  end;  
end;

procedure Tfuncionario.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = vk_f6 then
  begin
    Fechar1.Click;
  end;
end;

procedure Tfuncionario.txtNomeKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  btnGravar.SetFocus;
end;

end.
