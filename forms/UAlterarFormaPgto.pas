unit UAlterarFormaPgto;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, DBGrids, Menus, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset, ExtCtrls;

type
  TalterarFP = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    DBGrid1: TDBGrid;
    Label1: TLabel;
    qrCons: TZQuery;
    DataSource1: TDataSource;
    txtDinheiro: TLabeledEdit;
    txtCC: TLabeledEdit;
    txtCd: TLabeledEdit;
    Button1: TButton;
    qrSum: TZQuery;
    qr: TZQuery;
    procedure Fechar1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure txtCCChange(Sender: TObject);
    procedure txtCdChange(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure txtCCKeyPress(Sender: TObject; var Key: Char);
    procedure txtCdKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    idVendas, caixa, total:String;
  end;

var
  alterarFP: TalterarFP;

implementation

uses Biblioteca, Udm, UPDV;

{$R *.dfm}

procedure TalterarFP.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure TalterarFP.FormShow(Sender: TObject);
begin
  msql(qrCons,'select * from formapgto where id_vendas='''+idVendas+'''',0,1);
  msql(qrSum,'select sum(total) as total from vendas where id ='''+idVendas+'''',0,1);
  total:=qrSum.fieldbyname('total').AsString;
  alterarFP.Label1.Caption:='Total: '+FormatFloat('R$ 0.00',StrToFloat(qrSum.fieldbyname('total').AsString));
  msql(qrSum,'select sum(valor) as din from formapgto where id_vendas='''+idVendas+''' and forma=''DINHEIRO''',0,1);
  if(qrSum.FieldByName('din').AsFloat > 0) then
  begin
    txtDinheiro.Text:= FormatFloat('0.00',StrToFloat(qrSum.fieldbyname('din').AsString))
  end
  else
  begin
    txtDinheiro.Text:= '0';
  end;

  msql(qrSum,'select sum(valor) as cc from formapgto where id_vendas='''+idVendas+''' and forma=''CCREDITO''',0,1);
  if(qrSum.FieldByName('cc').AsFloat > 0) then
  begin
    txtCC.Text:= FormatFloat('0.00',StrToFloat(qrSum.fieldbyname('cc').AsString))
  end
  else
  begin
    txtCC.Text:= '0';
  end;

  msql(qrSum,'select sum(valor) as cd from formapgto where id_vendas='''+idVendas+''' and forma=''CDEBITO''',0,1);
  if(qrSum.FieldByName('cd').AsFloat > 0) then
  begin
    txtCD.Text:= FormatFloat('0.00',StrToFloat(qrSum.fieldbyname('cd').AsString))
  end
  else
  begin
    txtCD.Text:= '0';
  end;
end;

procedure TalterarFP.txtCCChange(Sender: TObject);
begin
  if total <> ''then
  begin
    txtDinheiro.Text:=FormatFloat('0.00',StrToFloat(total)-(StrToFloatdef(txtcc.Text,0)+StrToFloatdef(txtcd.Text,0)));
  end;
end;

procedure TalterarFP.txtCdChange(Sender: TObject);
begin
  txtCC.OnChange(Sender);
end;

procedure TalterarFP.Button1Click(Sender: TObject);
begin
     msql(qr,'delete from formapgto where id_vendas='''+idVendas+'''',0,0);
    if txtCC.Text <> '' then
    begin
       msql(qrSum,'insert into formapgto values(null,'''+idVendas+''','''+pdv.caixa+''',''CCREDITO'','''+Tiravirgula(txtCC.Text)+''')',0,0);
    end;
    if txtCD.Text <> '' then
    begin
      msql(qrSum,'insert into formapgto values(null,'''+idVendas+''','''+pdv.caixa+''',''CDEBITO'','''+Tiravirgula(txtCd.Text)+''')',0,0);
    end;
    if txtDinheiro.Text <> '' then
    begin
      msql(qrSum,'insert into formapgto values(null,'''+idVendas+''','''+pdv.caixa+''',''DINHEIRO'','''+Tiravirgula(txtDinheiro.Text)+''')',0,0);
    end;
    Close;
    pdv.DBGrid2DblClick(Sender);
end;



procedure TalterarFP.txtCCKeyPress(Sender: TObject; var Key: Char);
begin
  IF KEY=#13 then
  txtCd.SetFocus;
end;

procedure TalterarFP.txtCdKeyPress(Sender: TObject; var Key: Char);
begin
  IF KEY=#13 then
  Button1.SetFocus;
end;

end.
