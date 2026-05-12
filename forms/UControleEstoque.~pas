unit UControleEstoque;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, StdCtrls, ExtCtrls, Menus, DB,
  ZAbstractRODataset, ZAbstractDataset, ZDataset, Mask;

type
  TcontroleEstoque = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    txtDescricao: TLabeledEdit;
    DBGrid1: TDBGrid;
    btnCadastrar: TButton;
    DataSource1: TDataSource;
    qrManter: TZQuery;
    qrConsultar: TZQuery;
    btnConsultar: TButton;
    btnDesativar: TButton;
    txtQuantidade: TLabeledEdit;
    cbCaixa: TComboBox;
    Label1: TLabel;
    cbCategoria: TComboBox;
    Label2: TLabel;
    txtPeso: TLabeledEdit;
    txtPrecoCompra: TLabeledEdit;
    txtPrecoVenda: TLabeledEdit;
    cbQtdImp: TComboBox;
    Label3: TLabel;
    qrCaixa: TZQuery;
    qrCategoria: TZQuery;
    Categoria1: TMenuItem;
    procedure Fechar1Click(Sender: TObject);
    procedure btnCadastrarClick(Sender: TObject);
    procedure btnConsultarClick(Sender: TObject);
    procedure btnDesativarClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbCaixaSelect(Sender: TObject);
    procedure cbCategoriaSelect(Sender: TObject);
    procedure cbCaixaKeyPress(Sender: TObject; var Key: Char);
    procedure cbCategoriaKeyPress(Sender: TObject; var Key: Char);
    procedure cbQtdImpKeyPress(Sender: TObject; var Key: Char);
    procedure txtDescricaoKeyPress(Sender: TObject; var Key: Char);
    procedure txtQuantidadeKeyPress(Sender: TObject; var Key: Char);
    procedure txtPesoKeyPress(Sender: TObject; var Key: Char);
    procedure txtPrecoCompraKeyPress(Sender: TObject; var Key: Char);
    procedure txtPrecoVendaKeyPress(Sender: TObject; var Key: Char);
  private
    procedure limpar();
  public
    { Public declarations }
  end;

var
  controleEstoque: TcontroleEstoque; idProduto,idCategoria,idCaixa:integer;

implementation

uses Udm, Biblioteca;

{$R *.dfm}

procedure TcontroleEstoque.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure TcontroleEstoque.btnCadastrarClick(Sender: TObject);
begin
  if (cbCaixa.Text<>'')and (cbCategoria.Text<>'')and (cbQtdImp.Text<>'')
     and (txtDescricao.Text<>'')and (txtPrecoCompra.Text<>'')
     and (txtPrecoVenda.Text<>'')
   then
  begin
    with qrManter do
    begin
      Close;
      SQL.Clear;
      SQL.Add('insert into produto values(null,'''+IntToStr(idCategoria)+''','''+IntToStr(idCaixa)+''',');
      SQL.Add(''''+txtDescricao.Text+''','''+txtQuantidade.Text+''','''+FormatarDecimal(txtPeso.Text)+''',');
      SQL.Add(''''+FormatarDecimal(txtPrecoCompra.Text)+''','''+FormatarDecimal(txtPrecoVenda.Text)+''','''+cbQtdImp.Text+''',''1'')');
      ExecSQL;
      ShowMessage('Produto cadastrado com sucesso');
      btnConsultar.Click;
      limpar;
    end;
  end
  else
  begin
    ShowMessage('Todos os campos são obrigatórios, exceto o Peso e Quantidade');
  end;
end;

procedure TcontroleEstoque.btnConsultarClick(Sender: TObject);
begin
  msql(qrConsultar,'select * from v$_produtos',0,1);
end;

procedure TcontroleEstoque.btnDesativarClick(Sender: TObject);
var rp:integer;
begin
  rp:=application.MessageBox('Deseja excluir o registro?','Confirmação',4);
  if rp=6 then
  begin
    if idProduto > 0 then
    begin
      msql(qrManter,'update produto set ativo=''0'' where idProduto='''+IntToStr(idProduto)+'''',0,0);
      limpar;
      btnConsultar.Click;
      idProduto:=-1;
    end
    else
    begin
      ShowMessage('Selecione um produto');
    end;
  end;
end;

procedure TcontroleEstoque.DBGrid1DblClick(Sender: TObject);
begin
  cbCaixa.ItemIndex := cbCaixa.items.IndexOf(qrConsultar.fieldbyname('caixa').AsString);
  cbCategoria.ItemIndex := cbCategoria.items.IndexOf(qrConsultar.fieldbyname('categoria').AsString);
  cbQtdImp.ItemIndex := cbQtdImp.items.IndexOf(qrConsultar.fieldbyname('qtdImpressao').AsString);
  txtDescricao.Text:=qrConsultar.fieldbyname('descricao').AsString;
  txtQuantidade.Text:=qrConsultar.fieldbyname('quantidade').AsString;
  txtPeso.Text:=qrConsultar.fieldbyname('peso').AsString;
  txtPrecoCompra.Text:=qrConsultar.fieldbyname('precoCompra').AsString;
  txtPrecoVenda.Text:=qrConsultar.fieldbyname('precoVenda').AsString;
  idProduto:=qrConsultar.fieldbyname('idProduto').AsInteger;
end;

procedure TcontroleEstoque.limpar;
begin
  txtDescricao.Clear;
  txtQuantidade.Clear;
  txtPeso.Clear;
  txtPrecoCompra.Clear;
  txtPrecoVenda.Clear;
  cbCaixa.ItemIndex:=-1;
  cbCategoria.ItemIndex:=-1;
  cbQtdImp.ItemIndex:=-1;
  cbCaixa.SetFocus;
end;

procedure TcontroleEstoque.FormShow(Sender: TObject);
begin
  msql(qrCaixa,'select idCaixa,descricao from caixa where ativo=1 order by descricao asc',0,1);
  cbCaixa.Items.Clear;
  with cbCaixa do
  begin
    while not qrCaixa.Eof do
    begin
      cbCaixa.Items.Add(qrCaixa.fieldbyname('descricao').AsString);
      qrCaixa.Next;
    end;
  end;
  msql(qrCategoria,'select idCategoria,descricao from categoria where ativo=1 and tipo=''PR'' order by descricao asc',0,1);
  cbCategoria.Items.Clear;
  while not qrCategoria.Eof do
  begin
    cbCategoria.Items.Add(qrCategoria.fieldbyname('descricao').AsString);
    qrCategoria.Next;
  end;

end;

procedure TcontroleEstoque.cbCaixaSelect(Sender: TObject);
begin
  idCaixa:=qrCaixa.fieldbyname('idCaixa').AsInteger;
end;

procedure TcontroleEstoque.cbCategoriaSelect(Sender: TObject);
begin
  idCategoria:=qrCategoria.fieldbyname('idCategoria').AsInteger;
end;

procedure TcontroleEstoque.cbCaixaKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    cbCategoria.SetFocus;
  end;
end;

procedure TcontroleEstoque.cbCategoriaKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    cbQtdImp.SetFocus;
  end
  else
  if key=#27 then
  begin
    cbCaixa.SetFocus;
  end;
end;

procedure TcontroleEstoque.cbQtdImpKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtDescricao.SetFocus;
  end
  else
  if key=#27 then
  begin
    cbCategoria.SetFocus;
  end;
end;

procedure TcontroleEstoque.txtDescricaoKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtQuantidade.SetFocus;
  end
  else
  if key=#27 then
  begin
    cbQtdImp.SetFocus;
  end;
end;

procedure TcontroleEstoque.txtQuantidadeKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtpeso.SetFocus;
  end
  else
  if key=#27 then
  begin
    txtDescricao.SetFocus;
  end;
end;

procedure TcontroleEstoque.txtPesoKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtPrecoCompra.SetFocus;
  end
  else
  if key=#27 then
  begin
    txtQuantidade.SetFocus;
  end;
end;

procedure TcontroleEstoque.txtPrecoCompraKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtPrecoVenda.SetFocus;
  end
  else
  if key=#27 then
  begin
    txtPeso.SetFocus;
  end;
end;

procedure TcontroleEstoque.txtPrecoVendaKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    btnCadastrar.SetFocus;
  end
  else
  if key=#27 then
  begin
    txtPrecoCompra.SetFocus;
  end;
end;

end.
