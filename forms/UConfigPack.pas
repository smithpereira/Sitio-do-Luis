unit UConfigPack;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, StdCtrls, ExtCtrls, Menus, DB,
  ZAbstractRODataset, ZAbstractDataset, ZDataset;

type
  TconfigPack = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    txtDescPack: TLabeledEdit;
    Label1: TLabel;
    cbProduto: TComboBox;
    txtQtd: TLabeledEdit;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    qrCons: TZQuery;
    qrAcao: TZQuery;
    qrCombo: TZQuery;
    Button1: TButton;
    Button2: TButton;
    qr: TZQuery;
    procedure Fechar1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure cbProdutoSelect(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  configPack: TconfigPack; idProduto:integer;

implementation

uses Biblioteca, Udm;

{$R *.dfm}

procedure TconfigPack.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure TconfigPack.FormShow(Sender: TObject);
begin
  msql(qrCombo,'select * from produto where ativo=1 order by descricao asc',0,1);
  cbProduto.Items.Clear;
  cbProduto.Items.Add('');
  with qrCombo do
  begin
    while not qrCombo.Eof do
      begin
        cbProduto.Items.Add(qrCombo.fieldbyname('descricao').AsString);
        qrCombo.Next;
      end;
  end;
  Button2.Click;
end;

procedure TconfigPack.Button1Click(Sender: TObject);
begin
  if(txtDescPack.Text='')or(txtQtd.Text='')or(cbProduto.Text='')then
  begin
     ShowMessage('Todos os campos são obrigatórios');
  end
  else
  begin
    msql(qrAcao,'insert into configPack values(null,'''+IntToStr(idProduto)+''','''+txtDescPack.Text+''','''+txtQtd.Text+''')',0,0);
    txtDescPack.Clear;
    txtQtd.Clear;
    Button2.Click;
    txtDescPack.SetFocus;
  end;
end;

procedure TconfigPack.cbProdutoSelect(Sender: TObject);
begin
  msql(qr,'select * from produto where descricao='''+cbProduto.Text+'''',0,1);
  idProduto:=qr.fieldbyname('id').AsInteger;
end;

procedure TconfigPack.Button2Click(Sender: TObject);
begin
  msql(qrCons,'select cp.id,cp.descricao,p.descricao as produto,cp.quantidade from configPack cp left join produto p on p.id=cp.id_produto order by cp.descricao asc',0,1);
end;

procedure TconfigPack.DBGrid1DblClick(Sender: TObject);
  var rp:integer;
begin
  rp:=application.MessageBox('Deseja excluir o registro?','Confirmação',4);
  if rp=6 then
  begin
    if (qrCons.FieldByName('id').AsString <> '')then
    begin
      msql(qrAcao,'delete from configPack where id='''+qrCons.FieldByName('id').AsString+'''',0,0);
      Button2.Click;
    end
    else
    begin
      ShowMessage('Selecione uma descrição');
    end;
  end;
end;

end.
