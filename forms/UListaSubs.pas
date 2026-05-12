unit UListaSubs;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, StdCtrls, Grids, DBGrids, DB,DateUtils, ZAbstractRODataset,
  ZAbstractDataset, ZDataset, ComCtrls;

type
  TsubsProduto = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    cbCaixa: TComboBox;
    cbUsuario: TComboBox;
    cbProdutoAnt: TComboBox;
    Button1: TButton;
    txtDt1: TDateTimePicker;
    txtdt2: TDateTimePicker;
    qrCons: TZQuery;
    DBGrid1: TDBGrid;
    qr: TZQuery;
    cbProdutoAt: TComboBox;
    DataSource1: TDataSource;
    qrCaix: TZQuery;
    procedure Fechar1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  subsProduto: TsubsProduto;

implementation

uses Biblioteca, Udm;

{$R *.dfm}

procedure TsubsProduto.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure TsubsProduto.FormShow(Sender: TObject);
begin
  CarregarCaixasCombo(cbCaixa,qrCaix);
  txtDt1.Date:=StartOfTheMonth(Date);
  txtdt2.Date:=UltimoDiaMes(now);
  msql(qrCons,'select distinct login  from usuario where ativo=1 order by login asc',0,1);
  cbUsuario.Items.Clear;
  cbUsuario.Items.Add('');
  with qrCons do
  begin
    while not qrCons.Eof do
      begin
        cbUsuario.Items.Add(qrCons.fieldbyname('login').AsString);
        qrCons.Next;
      end;
  end;
    msql(qrCons,'select distinct descricao  from produto where ativo=1 order by descricao asc',0,1);
  cbProdutoAnt.Items.Clear;
  cbProdutoAT.Items.Clear;
  cbProdutoAnt.Items.Add('');
  cbProdutoAt.Items.Add('');
  with qrCons do
  begin
    while not qrCons.Eof do
      begin
        cbProdutoAnt.Items.Add(qrCons.fieldbyname('descricao').AsString);
        cbProdutoAt.Items.Add(qrCons.fieldbyname('descricao').AsString);
        qrCons.Next;
      end;
  end;
  qr.SQL.Clear;
  qrCons.SQL.Clear;
end;

procedure TsubsProduto.Button1Click(Sender: TObject);
begin
  with qr do
  begin
    Close;
    SQL.Clear;
    SQL.add('select id,caixa,total_venda,dataCadastro,hora,cv,produto_ant,qtd_ant,preco_venda_ant, preco_venda_ant * qtd_ant as tpan,');
    SQL.add('produto_atual,qtd_atual,preco_atual,preco_atual * qtd_atual as tpa,usuario,a_receber, troco from subst_produto');
    SQL.add(' where dataCadastro >='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
    if cbCaixa.Text<> '' then
    begin
      SQL.add(' and caixa='''+cbCaixa.Text+'''');
    end;
    if cbProdutoAnt.Text<> '' then
    begin
      SQL.add(' and produto_ant='''+cbProdutoAnt.Text+'''');
    end;
    if cbProdutoAt.Text<> '' then
    begin
      SQL.add(' and produto_atual='''+cbProdutoAt.Text+'''');
    end;
    if cbUsuario.Text<> '' then
    begin
      SQL.add(' and usuario='''+cbUsuario.Text+'''');
    end;
    SQL.add(' order by dataCadastro desc');
    Open;
  end;
end;

end.
