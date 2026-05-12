unit UCaixas;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, StdCtrls, ExtCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset, Menus;

type
  Tcaixas = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    qrAcao: TZQuery;
    GroupBox1: TGroupBox;
    txtNome: TLabeledEdit;
    Label1: TLabel;
    cbCaixa: TComboBox;
    gridMovDiversos: TDBGrid;
    cbAtivo: TComboBox;
    Ativo: TLabel;
    Button1: TButton;
    Button2: TButton;
    qrSelect: TZQuery;
    qrSel: TZQuery;
    qrPesq: TZQuery;
    DataSource1: TDataSource;
    Button3: TButton;
    Button4: TButton;
    qrConsVenda: TZQuery;
    procedure Fechar1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure gridMovDiversosDblClick(Sender: TObject);
    procedure cbCaixaSelect(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  caixas: Tcaixas;  idCaixaPai,idCaixa:string;

implementation

uses Biblioteca, Udm;

{$R *.dfm}

procedure Tcaixas.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure Tcaixas.FormShow(Sender: TObject);
begin
  msql(qrSelect,'select * from caixas order by ordem asc',0,1);
  cbCaixa.Items.Clear;
  cbCaixa.Items.Add('');
  with qrSelect do
  begin
    while not qrSelect.Eof do
      begin
        cbCaixa.Items.Add(qrSelect.fieldbyname('nome').AsString);
        qrSelect.Next;
      end;
  end;
  msql(qrPesq,'SELECT c.id,c.nome,CASE WHEN c.ativo = 1 THEN "SIM" ELSE "NÃO" END AS ativo,c.id_caixa_pai,p.nome AS nome_pai,c.ordem FROM caixas c LEFT JOIN caixas p ON p.id = c.id_caixa_pai ORDER BY c.ordem ASC',0,1);
   
end;

procedure Tcaixas.Button1Click(Sender: TObject);
var ativo :string;
begin
    if(cbAtivo.Text = 'SIM') then
    begin
     ativo:='1';
    end
    else
    begin
      ativo:='0';
    end;
    if(idCaixaPai = '') then
    begin
     idCaixaPai:= '-1';
    end;
    if(txtNome.Text<>'')and(cbAtivo.Text<>'')then
    begin
      with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into caixas values(null,'''+txtNome.Text+''','''+ativo+''','''+idCaixaPai+''',''1'')');
        ExecSQL;
      end;
      idCaixaPai:='';
      txtNome.text:='';
      cbCaixa.ItemIndex:=-1;
      cbAtivo.ItemIndex:=-1;
      FormShow(Sender);
      //msql(qrPesq,'SELECT c.id,c.nome,CASE WHEN c.ativo = 1 THEN "SIM" ELSE "NÃO" END AS ativo,c.id_caixa_pai,p.nome AS nome_pai,c.ordem FROM caixas c LEFT JOIN caixas p ON p.id = c.id_caixa_pai ORDER BY c.ordem ASC',0,1);
    end
    else
    begin
      ShowMessage('Exceto Caixa pai, todos os campos são obrigatórios');
    end;
end;

procedure Tcaixas.gridMovDiversosDblClick(Sender: TObject);
begin
  cbCaixa.ItemIndex := cbCaixa.items.IndexOf(qrPesq.fieldbyname('nome_pai').AsString);
  idCaixa:= qrPesq.fieldbyname('id').AsString;
  txtNome.Text :=  qrPesq.fieldbyname('nome').AsString;
  cbAtivo.ItemIndex :=  cbAtivo.items.IndexOf(qrPesq.fieldbyname('ativo').AsString);
end;

procedure Tcaixas.cbCaixaSelect(Sender: TObject);
begin
  if cbCaixa.Text<> '' then
  begin
    msql(qrSel,'select id from caixas where nome = '''+cbCaixa.Text+'''',0,1);
    if(qrSel.RecordCount > 0)then
    begin
      idCaixaPai:=qrSel.fieldbyname('id').AsString;
    end;
  end;
end;

procedure Tcaixas.Button2Click(Sender: TObject);
var ativo :string;
begin
    if(cbAtivo.Text = 'SIM') then
    begin
     ativo:='1';
    end
    else
    begin
      ativo:='0';
    end;
    if(txtNome.Text<>'')and(cbAtivo.Text<>'')and(idCaixa<> '')then
    begin
      with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update caixas set ativo = '''+ativo+'''  where id = '''+idCaixa+'''');
        ExecSQL;
      end;
      msql(qrPesq,'SELECT c.id,c.nome,CASE WHEN c.ativo = 1 THEN "SIM" ELSE "NÃO" END AS ativo,c.id_caixa_pai,p.nome AS nome_pai,c.ordem FROM caixas c LEFT JOIN caixas p ON p.id = c.id_caixa_pai ORDER BY c.ordem ASC',0,1);
      idCaixaPai:='';
      txtNome.text:='';
      cbCaixa.ItemIndex:=-1;
      cbAtivo.ItemIndex:=-1;
      FormShow(Sender);
    end
    else
    begin
      ShowMessage('Exceto Caixa pai, todos os campos são obrigatórios');
    end;
end;

procedure Tcaixas.Button3Click(Sender: TObject);
begin
      idCaixaPai:='';
      txtNome.text:='';
      cbCaixa.ItemIndex:=-1;
      cbAtivo.ItemIndex:=-1;
      msql(qrPesq,'SELECT c.id,c.nome,CASE WHEN c.ativo = 1 THEN "SIM" ELSE "NÃO" END AS ativo,c.id_caixa_pai,p.nome AS nome_pai,c.ordem FROM caixas c LEFT JOIN caixas p ON p.id = c.id_caixa_pai ORDER BY c.ordem ASC',0,1);
end;

procedure Tcaixas.Button4Click(Sender: TObject);
begin
  msql(qrConsVenda,'select * from vendas where caixa='''+txtNome.Text+'''',0,1);
  if(qrConsVenda.RecordCount = 0) then
  begin
     msql(qrAcao,'delete from caixas where id='''+idCaixa+'''',0,0);
     ShowMessage('Caixa excluído com sucesso');
     FormShow(Sender);
  end
  else
  begin
    ShowMessage('Existe vendas para esse caixa');
  end;
end;

end.
