unit UOrdemServico;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, ComCtrls, StdCtrls, Mask, Grids, DBGrids, Buttons,
  ExtCtrls, DB, ZAbstractRODataset, ZAbstractDataset, ZDataset;

type
  TordemServico = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    GroupBox1: TGroupBox;
    cbTipoServico: TComboBox;
    GroupBox2: TGroupBox;
    rbContrato: TRadioButton;
    rbCPF: TRadioButton;
    txtCpf: TMaskEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label9: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    txtContrato: TEdit;
    GroupBox3: TGroupBox;
    GroupBox4: TGroupBox;
    cbFuncionario: TComboBox;
    DBGrid1: TDBGrid;
    btnConsultar: TBitBtn;
    BitBtn1: TBitBtn;
    GroupBox5: TGroupBox;
    Memo1: TMemo;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    TabSheet2: TTabSheet;
    GroupBox6: TGroupBox;
    rbCPD: TRadioButton;
    rbCPF2: TRadioButton;
    txtCPF2: TMaskEdit;
    txtPesquisa: TEdit;
    rbNOS: TRadioButton;
    rbTS: TRadioButton;
    rbEnd: TRadioButton;
    rbFunc: TRadioButton;
    DBGrid2: TDBGrid;
    cbFunc: TComboBox;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    BitBtn4: TBitBtn;
    TabSheet3: TTabSheet;
    DBGrid3: TDBGrid;
    GroupBox8: TGroupBox;
    Label14: TLabel;
    cbSitOS: TComboBox;
    Label15: TLabel;
    cbFunc2: TComboBox;
    Label16: TLabel;
    ComboBox1: TComboBox;
    Label17: TLabel;
    Label18: TLabel;
    ComboBox3: TComboBox;
    LabeledEdit1: TLabeledEdit;
    DBGrid4: TDBGrid;
    Label19: TLabel;
    Memo2: TMemo;
    BitBtn5: TBitBtn;
    GroupBox7: TGroupBox;
    Label7: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label10: TLabel;
    MaskEdit1: TMaskEdit;
    Edit1: TEdit;
    qrCombo: TZQuery;
    cbServico: TComboBox;
    Cliente1: TMenuItem;
    Cadastro1: TMenuItem;
    N1: TMenuItem;
    Consulta1: TMenuItem;
    Parcelas1: TMenuItem;
    Gerar1: TMenuItem;
    N2: TMenuItem;
    Consulta2: TMenuItem;
    procedure Fechar1Click(Sender: TObject);
    procedure rbCPDClick(Sender: TObject);
    procedure rbCPF2Click(Sender: TObject);
    procedure rbNOSClick(Sender: TObject);
    procedure rbTSClick(Sender: TObject);
    procedure rbEndClick(Sender: TObject);
    procedure rbFuncClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
  private
    { Private declarations }
  public
    idArea, idUsuario:integer;  data:string;
  end;

var
  ordemServico: TordemServico;

implementation

uses Biblioteca, Udm, URelOS;

{$R *.dfm}

procedure TordemServico.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure TordemServico.rbCPDClick(Sender: TObject);
begin
  txtPesquisa.Visible:=true;
  txtPesquisa.SetFocus;
  txtCPF2.Visible:=false;
  cbFunc.Visible:=false;
  cbServico.Visible:=false;
end;

procedure TordemServico.rbCPF2Click(Sender: TObject);
begin
  txtPesquisa.Visible:=false;
  txtCPF2.Visible:=true;
  txtcpf2.SetFocus;
  cbFunc.Visible:=false;
  cbServico.Visible:=false;
end;

procedure TordemServico.rbNOSClick(Sender: TObject);
begin
  txtPesquisa.Visible:=true;
  txtPesquisa.SetFocus;
  txtCPF2.Visible:=false;
  cbFunc.Visible:=false;
  cbServico.Visible:=false;
end;

procedure TordemServico.rbTSClick(Sender: TObject);
begin
  txtPesquisa.Visible:=false;
  txtCPF2.Visible:=false;
  cbFunc.Visible:=false;
  cbServico.Visible:=true;
  cbServico.DroppedDown:=true;
  cbServico.SetFocus;
end;

procedure TordemServico.rbEndClick(Sender: TObject);
begin
  txtPesquisa.Visible:=true;
  txtPesquisa.SetFocus;
  txtCPF2.Visible:=false;
  cbFunc.Visible:=false;
  cbServico.Visible:=false;
end;

procedure TordemServico.rbFuncClick(Sender: TObject);
begin
  txtPesquisa.Visible:=false;
  txtCPF2.Visible:=false;
  cbFunc.Visible:=true;
  cbFunc.DroppedDown:=true;
  cbFunc.SetFocus;
  cbServico.Visible:=false;
end;

procedure TordemServico.FormShow(Sender: TObject);
begin
  msql(qrCombo,'select id,descricao from parametros where tipo=''TS'' and ativo=''1'' order by descricao asc',0,1);
  cbTipoServico.Items.Clear;
  cbServico.Items.Clear;
  with qrCombo do
  begin
    while not qrCombo.Eof do
    begin
      cbTipoServico.Items.Add(qrCombo.fieldbyname('descricao').AsString);
      cbServico.Items.Add(qrCombo.fieldbyname('descricao').AsString);
      qrCombo.Next;
    end;
  end;

  msql(qrCombo,'select id,prNome from funcionario where  ativo=''1'' order by prNome asc',0,1);
  cbFuncionario.Items.Clear;
  cbFunc.Items.Clear;
  cbFunc2.Items.Clear;
  with qrCombo do
  begin
    while not qrCombo.Eof do
    begin
      cbFuncionario.Items.Add(qrCombo.fieldbyname('prNome').AsString);
      cbFunc.Items.Add(qrCombo.fieldbyname('prNome').AsString);
      cbFunc2.Items.Add(qrCombo.fieldbyname('prNome').AsString);
      qrCombo.Next;
    end;
  end;
end;

procedure TordemServico.BitBtn3Click(Sender: TObject);
begin
  relOs.preview;
end;

end.
