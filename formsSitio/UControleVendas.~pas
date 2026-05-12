unit UControleVendas;

interface

uses
  Windows, Messages, SysUtils, Variants, Menus, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset, StdCtrls, Grids, DBGrids, ExtCtrls, Buttons,
  ComCtrls, Controls, Classes,DateUtils, Graphics, Forms,
  Dialogs;

type
  TcontroleVendas = class(TForm)
    PageControl1: TPageControl;
    TabSheet2: TTabSheet;
    GroupBox3: TGroupBox;
    Label7: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    cbCaixa: TComboBox;
    dt1: TDateTimePicker;
    dt2: TDateTimePicker;
    BitBtn1: TBitBtn;
    DBGrid1: TDBGrid;
    TabSheet1: TTabSheet;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    cbProduto: TComboBox;
    dt3: TDateTimePicker;
    dt4: TDateTimePicker;
    BitBtn3: TBitBtn;
    txtCV: TLabeledEdit;
    qrConsVendas: TZQuery;
    DataSource1: TDataSource;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    rbAtivo: TRadioButton;
    rbInativo: TRadioButton;
    Label1: TLabel;
    txtCV2: TEdit;
    qrItensVenda: TZQuery;
    dsItensVenda: TDataSource;
    DBGrid2: TDBGrid;
    rbAtivo2: TRadioButton;
    rbInativo2: TRadioButton;
    qrComboProduto: TZQuery;
    procedure BitBtn1Click(Sender: TObject);
    procedure Fechar1Click(Sender: TObject);
    procedure rbAtivoClick(Sender: TObject);
    procedure rbInativoClick(Sender: TObject);
    procedure txtCVChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure txtCV2Change(Sender: TObject);
    procedure cbProdutoSelect(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
  private
    ativo:integer;
  public
    { Public declarations }
  end;

var
  controleVendas: TcontroleVendas;

implementation

uses Biblioteca, Udm;

{$R *.dfm}

procedure TcontroleVendas.BitBtn1Click(Sender: TObject);
var ativo:integer;
begin
    if rbAtivo.Checked=true then
    begin
      ativo:=1;
    end
    else
    if rbInativo.Checked=true then
    begin
      ativo:=0;
    end;
  if cbCaixa.Text='' then
  begin
    with qrConsVendas do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select v.id,v.dataCadastro,v.hora,v.caixa, v.id_usuario, v.total, v.motivo, c.nome,');
      SQL.Add('sum((case when f.forma=''DINHEIRO'' then f.valor else 0 end))as dinheiro,');
      SQL.Add('sum((case when f.forma=''CCREDITO'' then f.valor else 0 end))as ccredito,');
      SQL.Add('sum((case when f.forma=''CDEBITO'' then f.valor else 0 end))as cdebito,');
      SQL.Add('sum((case when f.forma=''DESCONTO'' then f.valor else 0 end))as desconto,');
      SQL.Add('sum((case when f.forma=''FIADO'' then f.valor else 0 end))as fiado');
      SQL.Add('from vendas v left join cliente c on c.id=v.id_cliente inner join formapgto f on f.id_vendas=v.id');
      SQL.Add('where v.ativo='''+IntToStr(ativo)+''' and  v.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+''' group by v.id,v.dataCadastro,v.hora,v.caixa, v.id_usuario, v.total, v.motivo, c.nome order by v.caixa,v.id desc');
      Open;
    end;
  end
  else
  begin
    with qrConsVendas do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select v.id,v.dataCadastro,v.hora,v.caixa, v.id_usuario, v.total, v.motivo, c.nome,');
      SQL.Add('sum((case when f.forma=''DINHEIRO'' then f.valor else 0 end))as dinheiro,');
      SQL.Add('sum((case when f.forma=''CCREDITO'' then f.valor else 0 end))as ccredito,');
      SQL.Add('sum((case when f.forma=''CDEBITO'' then f.valor else 0 end))as cdebito,');
      SQL.Add('sum((case when f.forma=''DESCONTO'' then f.valor else 0 end))as desconto,');
      SQL.Add('sum((case when f.forma=''FIADO'' then f.valor else 0 end))as fiado');
      SQL.Add('from vendas v left join cliente c on c.id=v.id_cliente inner join formapgto f on f.id_vendas=v.id');
      SQL.Add('where v.ativo='''+IntToStr(ativo)+''' and v.caixa='''+cbCaixa.Text+''' and  v.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+''' group by v.id,v.dataCadastro,v.hora,v.caixa, v.id_usuario, v.total, v.motivo, c.nome order by v.caixa,v.id desc');
      Open;
    end;
  end;  
end;

procedure TcontroleVendas.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure TcontroleVendas.rbAtivoClick(Sender: TObject);
begin
  ativo:=1;
end;

procedure TcontroleVendas.rbInativoClick(Sender: TObject);
begin
  ativo:=0;
end;

procedure TcontroleVendas.txtCVChange(Sender: TObject);
var ativo:integer;
begin
  if txtCV.Text<>'' then
    if rbAtivo.Checked=true then
    begin
      ativo:=1;
    end
    else
    if rbInativo.Checked=true then
    begin
      ativo:=0;
    end;
  with qrConsVendas do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select v.id,v.dataCadastro,v.hora,v.caixa, v.id_usuario, v.total, v.motivo, c.nome,');
    SQL.Add('sum((case when f.forma=''DINHEIRO'' then f.valor else 0 end))as dinheiro,');
    SQL.Add('sum((case when f.forma=''CCREDITO'' then f.valor else 0 end))as ccredito,');
    SQL.Add('sum((case when f.forma=''CDEBITO'' then f.valor else 0 end))as cdebito,');
    SQL.Add('sum((case when f.forma=''DESCONTO'' then f.valor else 0 end))as desconto,');
    SQL.Add('sum((case when f.forma=''FIADO'' then f.valor else 0 end))as fiado');
    SQL.Add('from vendas v left join cliente c on c.id=v.id_cliente inner join formapgto f on f.id_vendas=v.id');
    SQL.Add('where v.ativo='''+IntToStr(ativo)+''' and v.id='''+txtCV.Text+''' and v.ativo='''+IntToStr(ativo)+''' group by v.id,v.dataCadastro,v.hora,v.caixa, v.id_usuario, v.total, v.motivo, c.nome order by v.caixa,v.id desc');
    Open;
  end;
end;

procedure TcontroleVendas.FormShow(Sender: TObject);
begin
  dt1.Date:=StartOfTheMonth(Date);
  dt2.Date:=UltimoDiaMes(now);
  dt3.Date:=StartOfTheMonth(Date);
  dt4.Date:=UltimoDiaMes(now);
  msql(qrComboProduto,'select descricao from produto where ativo=1 order by descricao asc',0,1);
  cbProduto.Items.Clear;
  cbProduto.Items.Add('');
  with qrComboProduto do
  begin
    while not qrComboProduto.Eof do
      begin
        cbProduto.Items.Add(qrComboProduto.fieldbyname('descricao').AsString);
        qrComboProduto.Next;
      end;
  end;
end;

procedure TcontroleVendas.txtCV2Change(Sender: TObject);
var ativo:integer;
begin
  if txtCV2.Text<>'' then
  begin
    if rbAtivo2.Checked=true then
    begin
      ativo:=1;
    end
    else
    if rbInativo2.Checked=true then
    begin
      ativo:=0;
    end;
    msql(qrItensVenda,'select * from itens_vendas i inner join vendas v on v.id=i.id_vendas  where v.ativo='''+IntToStr(ativo)+''' and i.id_vendas='''+txtCV2.Text+'''',0,1);
  end;
end;

procedure TcontroleVendas.cbProdutoSelect(Sender: TObject);
begin
  if cbProduto.Text<>'' then
  begin
    if rbAtivo2.Checked=true then
    begin
      ativo:=1;
    end
    else
    if rbInativo2.Checked=true then
    begin
      ativo:=0;
    end;
    msql(qrItensVenda,'select * from itens_vendas i inner join vendas v on v.id=i.id_vendas  where v.ativo='''+IntToStr(ativo)+''' and i.produto='''+cbProduto.Text+'''',0,1);
  end;
end;

procedure TcontroleVendas.BitBtn3Click(Sender: TObject);
var ativo:integer;
begin
  if rbAtivo2.Checked=true then
  begin
    ativo:=1;
  end
  else
  if rbInativo2.Checked=true then
  begin
    ativo:=0;
  end;
  msql(qrItensVenda,'select * from itens_vendas i inner join vendas v on v.id=i.id_vendas  where  v.dataCadastro>='''+convdt(DateToStr(Dt3.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(Dt4.Date))+''' and v.ativo='''+IntToStr(ativo)+'''',0,1);
end;

end.
