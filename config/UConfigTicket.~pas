unit UConfigTicket;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ZAbstractRODataset, ZAbstractDataset, ZDataset, Grids,
  DBGrids, StdCtrls, ExtCtrls, Menus;

type
  TconfigTick = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    txtProd: TLabeledEdit;
    DBGrid1: TDBGrid;
    txtSigla: TLabeledEdit;
    txtNini: TLabeledEdit;
    DataSource1: TDataSource;
    qr: TZQuery;
    DBGrid2: TDBGrid;
    Button1: TButton;
    qrA: TZQuery;
    txtIdproduto: TEdit;
    Button2: TButton;
    DataSource2: TDataSource;
    qr2: TZQuery;
    txtId: TEdit;
    Button3: TButton;
    Button4: TButton;
    txtObs: TLabeledEdit;
    cbObs: TCheckBox;
    qrCf: TZQuery;
    qrw: TZQuery;
    procedure Fechar1Click(Sender: TObject);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure txtProdKeyPress(Sender: TObject; var Key: Char);
    procedure txtSiglaKeyPress(Sender: TObject; var Key: Char);
    procedure Button1Click(Sender: TObject);
    procedure txtProdChange(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure DBGrid2DblClick(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure cbObsClick(Sender: TObject);
    procedure txtObsExit(Sender: TObject);
    procedure txtObsKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }     caixa:string;
  end;

var
  configTick: TconfigTick;

implementation

uses Biblioteca, Udm;

{$R *.dfm}

procedure TconfigTick.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure TconfigTick.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtProd.Text:=qr.fieldbyname('descricao').AsString;
    txtIdproduto.Text:=qr.fieldbyname('id').AsString;
    txtSigla.SetFocus;
  end;
  if key=#27 then
  begin
    txtProd.SetFocus;
  end;
end;

procedure TconfigTick.txtProdKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    DBGrid1.SetFocus;
  end;

end;

procedure TconfigTick.txtSiglaKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtNini.SetFocus;
  end;
  if key=#27 then
  begin
    txtProd.SetFocus;
  end;
end;

procedure TconfigTick.Button1Click(Sender: TObject);
begin
  if (txtIdproduto.Text<>'')and(txtSigla.Text<>'')and(txtNini.Text<>'') then
  begin
    msql(qrA,'insert into configtick values(null,'''+txtidProduto.Text+''','''+txtSigla.Text+''','''+txtNini.Text+''','''+txtObs.Text+''')',0,0);
    msql(qrw,'select id,nini from configtick order by id desc limit 1',0,1);
    msql(qrCf,'select id_conf from contador where caixa='''+caixa+''' and id_conf='''+qrw.fieldbyname('id').AsString+'''',0,1);
    if qrCf.RecordCount=0 then
    begin
      msql(qrA,'insert into contador values(null,'''+caixa+''','''+qrw.fieldbyname('id').AsString+''','''+qrw.fieldbyname('nini').AsString+''')',0,0);
    end;
    txtProd.Clear;
    txtSigla.Clear;
    txtNini.Clear;
    qr.SQL.Clear;
    txtIdproduto.Clear;
    Button2.Click;
  end
  else
  begin
    ShowMessage('Todos os campos são obrigatórios, verifique se o produto foi selecionado');
  end;
end;

procedure TconfigTick.txtProdChange(Sender: TObject);
begin
  if txtProd.Text<>'' then
  begin
    msql(qr,'select p.id,p.descricao from produto p inner join categoria c on c.id=p.id_categoria where p.ativo=''1'' and c.qtdImpressao=''2'' and p.descricao like '''+txtProd.Text+'%''',0,1);
  end
  else
  qr.SQL.Clear;
end;

procedure TconfigTick.Button2Click(Sender: TObject);
begin
  msql(qr2,'select ct.caixa,ct.cont,c.obs,p.descricao,c.id,c.id_produto,c.sigla,c.nini from configtick c inner join produto p on p.id=c.id_produto left join contador ct on ct.id_conf = c.id order by p.descricao',0,1);
end;

procedure TconfigTick.DBGrid2DblClick(Sender: TObject);
begin
    txtProd.Text:=qr2.fieldbyname('descricao').AsString;
    txtSigla.Text:=qr2.fieldbyname('sigla').AsString;
    txtNini.Text:=qr2.fieldbyname('nini').AsString;
    txtIdproduto.Text:=qr2.fieldbyname('id_produto').AsString;
    txtId.Text:=qr2.fieldbyname('id').AsString;
    txtObs.Text:=qr2.fieldbyname('obs').AsString;
    txtObs.Enabled:=false;
end;

procedure TconfigTick.Button3Click(Sender: TObject);
begin
  if (txtId.Text<>'')and(txtIdproduto.Text<>'')and(txtSigla.Text<>'')and(txtNini.Text<>'') then
  begin
    msql(qrA,'update configtick set sigla='''+txtSigla.Text+''',nini='''+txtNini.Text+''',obs='''+txtObs.Text+'''  where id='''+txtId.Text+'''',0,0);
    txtProd.Clear;
    txtSigla.Clear;
    txtNini.Clear;
    qr.SQL.Clear;
    txtId.Clear;
    txtIdproduto.Clear;
    Button2.Click;
    cbObs.Enabled:=false;
  end
  else
  begin
    ShowMessage('Todos os campos são obrigatórios, verifique se o produto foi selecionado, verifique a config foi selecionada');
  end;
end;

procedure TconfigTick.Button4Click(Sender: TObject);
begin
  if (txtId.Text<>'') then
  begin
    msql(qrA,'delete from configtick  where id='''+txtId.Text+'''',0,0);
    txtProd.Clear;
    txtSigla.Clear;
    txtNini.Clear;
    qr.SQL.Clear;
    txtId.Clear;
    txtIdproduto.Clear;
    Button2.Click;
  end
  else
  begin
    ShowMessage('verifique a config foi selecionada');
  end;
end;

procedure TconfigTick.cbObsClick(Sender: TObject);
begin
  if cbObs.Checked=false then
  begin
    txtObs.Enabled:=false;
  end
  else
  begin
    txtObs.Enabled:=true;
    txtObs.SetFocus;
  end;
end;

procedure TconfigTick.txtObsExit(Sender: TObject);
begin
  txtObs.Enabled:=false;
end;

procedure TconfigTick.txtObsKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  txtProd.SetFocus;
end;

end.
