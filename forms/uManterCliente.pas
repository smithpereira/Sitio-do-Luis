unit uManterCliente;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, Grids, DBGrids, StdCtrls, Mask, ExtCtrls, DB,
  ZAbstractRODataset, ZAbstractDataset, ZDataset, Buttons, ZConnection;

type
  TmanterCliente = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    gb: TGroupBox;
    Label13: TLabel;
    txtNome: TLabeledEdit;
    txtEndereco: TLabeledEdit;
    txtTel1: TLabeledEdit;
    txtDataNasc: TMaskEdit;
    txtCodigo: TLabeledEdit;
    gridClientes: TDBGrid;
    qrClientes: TZQuery;
    qrConsClientes: TZQuery;
    DataSource1: TDataSource;
    btnGravar: TBitBtn;
    btnAlterar: TBitBtn;
    btnConsultar: TBitBtn;
    btnExcluir: TBitBtn;
    ZConnection1: TZConnection;
    cbFunc: TComboBox;
    Label1: TLabel;
    procedure Fechar1Click(Sender: TObject);
    procedure btnConsultarClick(Sender: TObject);
    procedure gridClientesDblClick(Sender: TObject);
    procedure btnGravarClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure txtNomeKeyPress(Sender: TObject; var Key: Char);
    procedure txtNomeChange(Sender: TObject);
  private
    { Private declarations }
  public
    function limpar:string;
  end;

var
  manterCliente: TmanterCliente;

implementation

uses Biblioteca, udm, UFormaPgto, UFormaPgtoMesa, UControleCliente;

{$R *.dfm}

procedure TmanterCliente.Fechar1Click(Sender: TObject);
begin
  if controleCliente.Visible=true then
  begin
    controleCliente.FormShow(Sender);
  end;
  if formaPgto.Visible=true then
  begin
    formaPgto.cbCliente.SetFocus;
    formaPgto.cbCliente.DroppedDown:=true;
      formaPgto.carregarCliente;
  end;
  if formaPgtoMesa.Visible=true then
  begin
    formaPgtoMesa.cbCliente.SetFocus;
    formaPgtoMesa.cbCliente.DroppedDown:=true;
    formaPgtoMesa.carregarCliente;
  end;
  close;
end;

function TmanterCliente.limpar: string;
begin
  txtCodigo.Clear;
  txtNome.Clear;
  txtEndereco.Clear;
  txtTel1.Clear;
  txtDataNasc.Clear;
end;

procedure TmanterCliente.btnConsultarClick(Sender: TObject);
begin
msql(qrConsClientes,'select * from cliente where ativo=1 order by nome asc',0,1);
end;

procedure TmanterCliente.gridClientesDblClick(Sender: TObject);
begin
  txtCodigo.text:=qrConsClientes.fieldbyname('id').asstring;
  txtNome.text:=qrConsClientes.fieldbyname('nome').asstring;
  txtEndereco.text:=qrConsClientes.fieldbyname('endereco').asstring;
  txtTel1.text:=qrConsClientes.fieldbyname('telefones').asstring;
  txtDataNasc.text:=qrConsClientes.fieldbyname('dataNasc').asstring;
  cbFunc.ItemIndex := cbFunc.items.IndexOf(qrConsClientes.fieldbyname('FUNC').AsString);

end;

procedure TmanterCliente.btnGravarClick(Sender: TObject);
VAR FUNC:STRING;
begin
  if txtDataNasc.Text = '  /  /    ' then txtDataNasc.Text:='11/11/1111';
  if cbFunc.Text = '' then begin func:='NAO'; end else begin func:=cbFunc.Text; end;
  if txtNome.Text <> '' then
  begin
    msql(qrClientes,'select nome from cliente where nome='''+txtNome.Text+'''',0,1);
    if qrClientes.RecordCount=1 then
    begin
      ShowMessage('Cliente Já existe');
    end
    else
    begin
      msql(qrClientes,'insert into cliente values(null,'''+txtNome.Text+''','''+txtEndereco.Text+''','''+txtTel1.Text+''','''+convdt(txtDataNasc.Text)+''',''1'','''+func+''')',0,0);
      showMessage('Registro cadastrado com sucesso');
      btnConsultar.Click;
      limpar;
    end;
  end;
end;

procedure TmanterCliente.BitBtn2Click(Sender: TObject);
begin
  msql(qrClientes,'update cliente set func='''+cbFunc.Text+''' where id='''+txtCodigo.Text+'''',0,0);
  limpar;
 { if (txtCodigo.Text <> '')and(txtNome.Text <> '' ) then
  begin
    if txtDataNasc.Text = '  /  /    ' then txtDataNasc.Text:='11/11/1111';
    msql(qrClientes,'update cliente set nome='''+txtNome.Text+''',endereco='''+txtEndereco.Text+''',tel1='''+txtTel1.Text+''',dataNasc='''+convdt(txtDataNasc.Text)+''' where id='''+txtCodigo.Text+'''',0,0);
    showMessage('Registro alterado com sucesso');
    btnConsultar.Click;
    limpar;
    btnAlterar.Enabled:=false;
  end;  }
end;

procedure TmanterCliente.btnExcluirClick(Sender: TObject);
begin
  if (txtCodigo.Text <> '') then
  begin
    msql(qrClientes,'update cliente set ativo=0 where id='''+txtCodigo.Text+'''',0,0);
    showMessage('Registro excluído com sucesso');
    btnConsultar.Click;
    limpar;
  end;  
end;

procedure TmanterCliente.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = vk_f6 then
  begin
    Fechar1.Click;
  end;
end;

procedure TmanterCliente.txtNomeKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  btnGravar.SetFocus;
end;

procedure TmanterCliente.txtNomeChange(Sender: TObject);
begin
  if txtNome.Text<>'' then
  begin
    msql(qrConsClientes,'select * from cliente where nome like '''+txtNome.Text+'%'' AND ativo=1 order by nome asc',0,1);
  end;
end;

end.
