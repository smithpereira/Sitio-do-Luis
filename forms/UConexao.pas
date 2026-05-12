unit UConexao;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, StdCtrls, ExtCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset, Menus, Mask;

type
  Tconexao = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    qrAcao: TZQuery;
    GroupBox1: TGroupBox;
    txtNome: TLabeledEdit;
    gridMovDiversos: TDBGrid;
    cbAtivo: TComboBox;
    Ativo: TLabel;
    Button1: TButton;
    Button2: TButton;
    qrSelect: TZQuery;
    qrSel: TZQuery;
    qrPesq: TZQuery;
    DataSource1: TDataSource;
    btnLimpar: TButton;
    Button4: TButton;
    qrConsVenda: TZQuery;
    txtIP: TMaskEdit;
    CheckBox1: TCheckBox;
    Label1: TLabel;
    procedure Fechar1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure gridMovDiversosDblClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  conexao: Tconexao;  idConexao:string;

implementation

uses Biblioteca, Udm;

{$R *.dfm}

procedure Tconexao.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure Tconexao.FormShow(Sender: TObject);
begin
  msql(qrPesq,'select c.id,c.nome,c.ip, CASE WHEN c.ativo = 1 THEN "SIM" ELSE "NÃO" END AS ativo from conexao c order by c.nome asc',0,1);
end;

procedure Tconexao.Button1Click(Sender: TObject);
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
    if(txtNome.Text<>'')and (txtIP.Text<>'   .   .   .   ') and(cbAtivo.Text<>'')then
    begin
      with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into conexao values(null,'''+txtNome.Text+''','''+txtIP.Text+''','''+ativo+''')');
        ExecSQL;
      end;
      btnLimpar.Click;
    end
    else
    begin
      ShowMessage('Todos os campos são obrigatórios');
    end;
end;

procedure Tconexao.gridMovDiversosDblClick(Sender: TObject);
begin
  idConexao:= qrPesq.fieldbyname('id').AsString;
  txtNome.Text :=  qrPesq.fieldbyname('nome').AsString;
    txtNome.Text :=  qrPesq.fieldbyname('nome').AsString;
    txtIP.EditMask := '999.999.999.999;1;_';
   txtIP.Text := qrPesq.FieldByName('ip').AsString;
  cbAtivo.ItemIndex :=  cbAtivo.items.IndexOf(qrPesq.fieldbyname('ativo').AsString);
end;

procedure Tconexao.Button2Click(Sender: TObject);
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
    if(txtNome.Text<>'')and (txtIP.Text<>'   .   .   .   ')and(cbAtivo.Text<>'')and(idConexao<> '')then
    begin
      with qrAcao do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update conexao set nome = '''+txtNome.text+''',ip = '''+txtIp.Text+''',ativo = '''+ativo+'''  where id = '''+idConexao+'''');
        ExecSQL;
      end;
      btnLimpar.Click;
    end
    else
    begin
      ShowMessage('Verifica se selecionou a conexão, Todos os campos são obrigatórios');
    end;
end;

procedure Tconexao.btnLimparClick(Sender: TObject);
begin
      idConexao:='';
      txtNome.text:='';
      txtIP.text:='';
      cbAtivo.ItemIndex:=-1;
      FormShow(Sender);
end;

procedure Tconexao.Button4Click(Sender: TObject);
begin
     msql(qrAcao,'delete from conexao where id='''+idConexao+'''',0,0);
     ShowMessage('Conexão excluída com sucesso');
      btnLimpar.Click;
end;

procedure Tconexao.CheckBox1Click(Sender: TObject);
begin
  if CheckBox1.Checked then
  begin
    // LOCAL
    txtIP.Text := '127.000.000.001';
  end
  else
  begin
     txtIP.Text := '';
    txtIP.EditMask := '999.999.999.999;1;_';
  end;
end;

end.
