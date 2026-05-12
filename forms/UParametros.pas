unit UParametros;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, StdCtrls, ExtCtrls, Menus, DB,
  ZAbstractRODataset, ZAbstractDataset, ZDataset, Buttons, ZConnection;

type
  Tparametros = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    txtDesc: TLabeledEdit;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    qrManter: TZQuery;
    qrConsultar: TZQuery;
    btnCadastrar: TBitBtn;
    btnConsultar: TBitBtn;
    btnExcluir: TBitBtn;
    GroupBox1: TGroupBox;
    rbCMD: TRadioButton;
    rbO: TRadioButton;
    rbCFM: TRadioButton;
    rbEventos: TRadioButton;
    rbCategoria: TRadioButton;
    cd: TLabel;
    cbCd: TComboBox;
    rbCatZe: TRadioButton;
    procedure Fechar1Click(Sender: TObject);
    procedure btnCadastrarClick(Sender: TObject);
    procedure txtDescKeyPress(Sender: TObject; var Key: Char);
    procedure btnConsultarClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure rbOClick(Sender: TObject);
    procedure rbCMDClick(Sender: TObject);
    procedure rbCFMClick(Sender: TObject);
    procedure rbPDClick(Sender: TObject);
    procedure rbPFMClick(Sender: TObject);
    procedure rbCCClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure txtDescChange(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure rbEventosClick(Sender: TObject);
    procedure rbCategoriaClick(Sender: TObject);
    procedure rbCatZeClick(Sender: TObject);
  private
    { Private declarations }
        tipo:string;
  public

  end;

var
  parametros: Tparametros;  id:integer;

implementation

uses Udm, Biblioteca, UPDV, UFechamentoMensal;

{$R *.dfm}

procedure Tparametros.Fechar1Click(Sender: TObject);
begin
  if pdv.visible=true then
  begin
    pdv.carregarParametros;
  end;
  if fechamentoMensal.visible=true then
  begin
    fechamentoMensal.carregarParametros;
  end;
  close;
end;

procedure Tparametros.btnCadastrarClick(Sender: TObject);
label x;
var cd:string;
begin
  if (txtDesc.Text<>'') and (tipo<>'') then
  begin
    if (tipo='CBE') then
    begin
      if cbCd.Text='' then
      begin
        ShowMessage('Crédito / Débito obrigatório');
        goto x;
      end;
      cd:= cbCd.Text;
    end
    else
    begin
      cd := '';
    end;
    msql(qrManter,'select descricao from parametros where tipo='''+tipo+''' and descricao='''+txtDesc.Text+'''',0,1);
    if qrManter.RecordCount = 0 then
    begin
      with qrManter do
      begin
        Close;
        SQL.Clear;
        SQL.Add('insert into parametros values(null,'''+tipo+''','''+RemoveAcento(trim(txtDesc.Text))+''',''1'','''+cd+''')');
        ExecSQL;
      end;
     ShowMessage('Registro inserido com sucesso');
     btnConsultar.Click;
     txtDesc.Clear;
     txtDesc.SetFocus;
    end
    else
    begin
      ShowMessage('Descrição já existe');
    end
  end
  else
  begin
    ShowMessage('Descrição e Tipo são obrigatórios');
    txtDesc.SetFocus;
  end;
  x:
end;

procedure Tparametros.txtDescKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    btnCadastrar.Click;
  end;
end;

procedure Tparametros.btnConsultarClick(Sender: TObject);
begin
  msql(qrConsultar,'select * from parametros where  tipo='''+tipo+''' and ativo=1 order by descricao asc',0,1);
end;

procedure Tparametros.DBGrid1DblClick(Sender: TObject);
begin
  txtDesc.Text:=qrConsultar.fieldbyname('descricao').AsString;
  id:=qrConsultar.fieldbyname('id').AsInteger;
end;

procedure Tparametros.rbOClick(Sender: TObject);
begin
  tipo:='OFM';
  btnConsultar.Click;
  txtDesc.MaxLength:=15;
  txtDesc.Clear;
  cd.Visible:=false;
  cbCd.Visible:=false;
  DBGrid1.Columns[1].Visible:=false;
end;

procedure Tparametros.rbCMDClick(Sender: TObject);
begin
  tipo:='CMD';
  btnConsultar.Click;
  txtDesc.MaxLength:=15;
  txtDesc.Clear;
  cd.Visible:=false;
  cbCd.Visible:=false;
  DBGrid1.Columns[1].Visible:=false;
end;

procedure Tparametros.rbCFMClick(Sender: TObject);
begin
  tipo:='CFM';
  btnConsultar.Click;
  txtDesc.MaxLength:=50;
  txtDesc.Clear;
  cd.Visible:=false;
  cbCd.Visible:=false;
  DBGrid1.Columns[1].Visible:=false;
end;

procedure Tparametros.rbPDClick(Sender: TObject);
begin
  tipo:='PD';
  btnConsultar.Click;
  txtDesc.MaxLength:=15;
  txtDesc.Clear;
  cd.Visible:=false;
  cbCd.Visible:=false;
end;

procedure Tparametros.rbPFMClick(Sender: TObject);
begin
  tipo:='PFM';
  txtDesc.MaxLength:=15;
  btnConsultar.Click;
  txtDesc.Clear;
  cd.Visible:=false;
  cbCd.Visible:=false;
end;

procedure Tparametros.rbCCClick(Sender: TObject);
begin
  tipo:='PR';
  txtDesc.MaxLength:=15;
  btnConsultar.Click;
    txtDesc.Clear;
    cd.Visible:=false;
  cbCd.Visible:=false;
end;

procedure Tparametros.FormShow(Sender: TObject);
begin
   rbCMD.Checked:=false;
   rbO.Checked:=false;
   tipo:='';
end;

procedure Tparametros.btnExcluirClick(Sender: TObject);
var rp:integer;
begin
  rp:=application.MessageBox('Deseja excluir o registro?','Confirmação',4);
  if rp=6 then
  begin
    if qrConsultar.FieldByName('descricao').AsString<>'TRANSF.RECURSOS' THEN
    msql(qrManter,'update parametros set ativo=''0'' where id='''+IntToStr(id)+'''',0,0);
 txtDesc.Clear;
    btnConsultar.Click;
    id:=-1;
  end;
end;

procedure Tparametros.txtDescChange(Sender: TObject);
begin
  msql(qrConsultar,'select * from parametros where tipo='''+tipo+''' and descricao like '''+txtDesc.Text+'%'' and ativo=1 order by descricao asc',0,1);
end;

procedure Tparametros.RadioButton1Click(Sender: TObject);
begin
  tipo:='P';
  txtDesc.MaxLength:=35;
  btnConsultar.Click;
  txtDesc.Clear;
end;

procedure Tparametros.rbEventosClick(Sender: TObject);
begin
  tipo:='EV';
  btnConsultar.Click;
  txtDesc.MaxLength:=15;
  txtDesc.Clear;
  cd.Visible:=false;
  cbCd.Visible:=false;
  DBGrid1.Columns[1].Visible:=false;
end;

procedure Tparametros.rbCategoriaClick(Sender: TObject);
begin
  tipo:='CBE';
  btnConsultar.Click;
  txtDesc.MaxLength:=30;
  txtDesc.Clear;
    cd.Visible:=true;
  cbCd.Visible:=true;
  DBGrid1.Columns[1].Visible:=true;
end;

procedure Tparametros.rbCatZeClick(Sender: TObject);
begin
  tipo:='CZD';
  btnConsultar.Click;
  txtDesc.MaxLength:=30;
  txtDesc.Clear;
    cd.Visible:=false;
  cbCd.Visible:=false;
  DBGrid1.Columns[1].Visible:=false;
end;

end.
