unit UEstorno;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, StdCtrls, Grids, DBGrids, DB,DateUtils, ZAbstractRODataset,
  ZAbstractDataset, ZDataset, ComCtrls;

type
  Testorno = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    GroupBox1: TGroupBox;
    qr: TZQuery;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    cbCaixa: TComboBox;
    Label1: TLabel;
    cbTipo: TComboBox;
    Label2: TLabel;
    cbUsuario: TComboBox;
    Label3: TLabel;
    cbProduto: TComboBox;
    Label4: TLabel;
    Button1: TButton;
    qrCons: TZQuery;
    ZQuery2: TZQuery;
    txtDt1: TDateTimePicker;
    Label5: TLabel;
    Label6: TLabel;
    txtdt2: TDateTimePicker;
    Label7: TLabel;
    Label8: TLabel;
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
  estorno: Testorno;

implementation

uses Biblioteca, Udm, UPrerel2;

{$R *.dfm}

procedure Testorno.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure Testorno.FormShow(Sender: TObject);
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
  cbProduto.Items.Clear;
  cbProduto.Items.Add('');
  with qrCons do
  begin
    while not qrCons.Eof do
      begin
        cbProduto.Items.Add(qrCons.fieldbyname('descricao').AsString);
        qrCons.Next;
      end;
  end;
  msql(qrCons,'select distinct tipo  from estorno order by tipo asc',0,1);
  cbTipo.Items.Clear;
  cbTipo.Items.Add('');
  with qrCons do
  begin
    while not qrCons.Eof do
      begin
        cbTipo.Items.Add(qrCons.fieldbyname('tipo').AsString);
        qrCons.Next;
      end;
  end;
  qr.SQL.Clear;
  qrCons.SQL.Clear;
 { with qr do
  begin
    Close;
    SQL.Clear;
    SQL.add('select e.dtCad,e.hora,e.produto,e.motivo,e.qtd,e.tipo,(case when e.tipo=''TRANSFERENCIA'' then concat(e.caixaDe," - ",e.caixaPara) else e.caixaDe end)as caixa,u.login from estorno e inner join usuario u on u.id=e.id_usuario');
    SQL.add('order by e.dtCad desc');
    Open;
  end; }
end;

procedure Testorno.Button1Click(Sender: TObject);
begin
  with qr do
  begin
    Close;
    SQL.Clear;
    SQL.add('select e.cv,e.dtCad,e.hora,e.produto,e.motivo,e.qtd,e.tipo,(case when e.tipo=''TRANSFERENCIA'' then concat(e.caixaDe," - ",e.caixaPara) else e.caixaDe end)as caixa,u.login from estorno e inner join usuario u on u.id=e.id_usuario');
    SQL.add('where dtCad >='''+convdt(DateToStr(txtDt1.Date))+''' and dtCad<='''+convdt(DateToStr(txtDt2.Date))+'''');
    if cbCaixa.Text<> '' then
    begin
      SQL.add('and caixaDe='''+cbCaixa.Text+'''');
    end;
    if cbTipo.Text<> '' then
    begin
      SQL.add('and tipo='''+cbTipo.Text+'''');
    end;
    if cbProduto.Text<> '' then
    begin
      SQL.add('and e.produto='''+cbProduto.Text+'''');
    end;
    if cbUsuario.Text<> '' then
    begin
      SQL.add('and u.login='''+cbUsuario.Text+'''');
    end;
    SQL.add('order by e.dtCad desc');
    Open;
  end;
end;

end.
