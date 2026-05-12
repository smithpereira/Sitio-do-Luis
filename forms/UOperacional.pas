unit UOperacional;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, ComCtrls, Grids, DBGrids, StdCtrls, ExtCtrls, Mask, DB,
  ZAbstractRODataset, ZAbstractDataset, ZDataset;

type
  Toperacional = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    Cliente1: TMenuItem;
    Parcelas1: TMenuItem;
    OrdemdeServio1: TMenuItem;
    Cadastrar1: TMenuItem;
    N1: TMenuItem;
    Gerar1: TMenuItem;
    N2: TMenuItem;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet3: TTabSheet;
    GroupBox1: TGroupBox;
    rbContrato: TRadioButton;
    rbCPF: TRadioButton;
    txtPesquisa: TEdit;
    DBGrid2: TDBGrid;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    DBGrid1: TDBGrid;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    DBGrid3: TDBGrid;
    TabSheet2: TTabSheet;
    TabSheet4: TTabSheet;
    GroupBox3: TGroupBox;
    txtContratoNome: TLabeledEdit;
    DBGrid4: TDBGrid;
    Button1: TButton;
    Label11: TLabel;
    txtVencimento: TMaskEdit;
    PageControl2: TPageControl;
    TabSheet5: TTabSheet;
    TabSheet6: TTabSheet;
    GroupBox4: TGroupBox;
    Label12: TLabel;
    cbServico: TComboBox;
    txtDespesa: TLabeledEdit;
    LabeledEdit1: TLabeledEdit;
    DBGrid5: TDBGrid;
    DBGrid6: TDBGrid;
    LabeledEdit2: TLabeledEdit;
    LabeledEdit3: TLabeledEdit;
    LabeledEdit4: TLabeledEdit;
    LabeledEdit5: TLabeledEdit;
    LabeledEdit6: TLabeledEdit;
    LabeledEdit7: TLabeledEdit;
    LabeledEdit8: TLabeledEdit;
    LabeledEdit9: TLabeledEdit;
    DBGrid7: TDBGrid;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    txtCpf: TMaskEdit;
    qrConsCliente: TZQuery;
    procedure Fechar1Click(Sender: TObject);
    procedure Gerar1Click(Sender: TObject);
    procedure txtPesquisaChange(Sender: TObject);
    procedure rbContratoClick(Sender: TObject);
    procedure rbCPFClick(Sender: TObject);
    procedure txtCpfChange(Sender: TObject);
  private
    { Private declarations }
  public
    data:string; idUsuario:Integer;
  end;

var
  operacional: Toperacional;

implementation

uses UGerarParcelas, Biblioteca, Udm;

{$R *.dfm}

procedure Toperacional.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure Toperacional.Gerar1Click(Sender: TObject);
begin
  gerarParcelas.data:=data;
  gerarParcelas.idUsuario:=idUsuario;
end;

procedure Toperacional.txtPesquisaChange(Sender: TObject);
begin
  if rbContrato.Checked= true then
  begin

  end;
end;

procedure Toperacional.rbContratoClick(Sender: TObject);
begin
  txtPesquisa.Visible:=true;
  txtCpf.Visible:=false;
end;

procedure Toperacional.rbCPFClick(Sender: TObject);
begin
  txtPesquisa.Visible:=false;
  txtCpf.Visible:=true;
end;

procedure Toperacional.txtCpfChange(Sender: TObject);
begin
  if txtCpf.Text<>'   .   .   -  'then
  begin
    with qrConsCliente do
    begin
      Close;
      SQL.Clear;
      SQL.Add('');
      Open;
    end;
  end;
end;

end.
