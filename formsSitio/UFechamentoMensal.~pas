unit UFechamentoMensal;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, StdCtrls, Buttons, ExtCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset, Grids, DBGrids;

type
  TfechamentoMensal = class(TForm)
    GroupBox3: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    txtDescricao: TLabeledEdit;
    cbCD: TComboBox;
    cbCategoria: TComboBox;
    txtValor: TLabeledEdit;
    btnConsMD: TBitBtn;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    Label1: TLabel;
    cbOrigem: TComboBox;
    qrManter: TZQuery;
    qrConsultar: TZQuery;
    gridMovDiversos: TDBGrid;
    DataSource1: TDataSource;
    qrCombo: TZQuery;
    Parmetros1: TMenuItem;
    BitBtn2: TBitBtn;
    procedure Fechar1Click(Sender: TObject);
    procedure txtValorKeyPress(Sender: TObject; var Key: Char);
    procedure gridMovDiversosDblClick(Sender: TObject);
    procedure btnConsMDClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Parmetros1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure cbCDKeyPress(Sender: TObject; var Key: Char);
    procedure cbCategoriaKeyPress(Sender: TObject; var Key: Char);
    procedure cbOrigemKeyPress(Sender: TObject; var Key: Char);
    procedure txtDescricaoKeyPress(Sender: TObject; var Key: Char);
    procedure carregarParametros;
  private
    { Private declarations }
  public
    data,data2,caixa,idUsuario:string;
  end;

var
  fechamentoMensal: TfechamentoMensal;

implementation

uses Biblioteca, Udm, UParametros, uRelGeral, uRelFechamentoMensal, UPDV,
  uRelMovimentoDiversos;

{$R *.dfm}

procedure TfechamentoMensal.Fechar1Click(Sender: TObject);
begin
  if pdv.visible=true then
  begin
    pdv.carregarParametros;
  end;
  close;
end;

procedure TfechamentoMensal.txtValorKeyPress(Sender: TObject; var Key: Char);
begin
  IF KEY=#27 THEN
  begin
    txtDescricao.SetFocus;
  end;
  IF KEY=#13 THEN
  begin
    if(cbOrigem.Text<>'')and(cbCD.Text<>'')and(cbCategoria.Text<>'')and(txtDescricao.Text<>'')and(txtValor.Text<>'')then
    begin
      if cbCD.Text='C' then
      begin
        with qrManter do
        begin
          Close;
          SQL.Clear;
          SQL.Add('insert into mov values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
          SQL.Add('''C'',''FM'','''+RemoveAcento(trim(txtDescricao.Text))+''','''+Tiravirgula(txtValor.Text)+''',''0'',''1'','''+idUsuario+''',');
          SQL.Add(''''+cbCategoria.Text+''','''+cbOrigem.Text+''')');
          ExecSQL;
        end;
      end
      else
      if cbCD.Text='D' then
      begin
        with qrManter do
        begin
          Close;
          SQL.Clear;
          SQL.Add('insert into mov values(null,'''+caixa+''','''+data+''','''+TimeToStr(now)+''',');
          SQL.Add('''D'',''FM'','''+RemoveAcento(trim(txtDescricao.Text))+''',''0'','''+Tiravirgula(txtValor.Text)+''',''1'','''+idUsuario+''',');
          SQL.Add(''''+cbCategoria.Text+''','''+cbOrigem.Text+''')');
          ExecSQL;
        end;
      end;

      txtDescricao.Clear;
      txtValor.Clear;
      cbCategoria.ItemIndex:=-1;
      cbCD.SetFocus;
      cbCD.DroppedDown:=true;
      btnConsMD.Click;
    end
    else
    begin
      ShowMessage('Todos os campos são Obrigatórios');
    end;
  end;

end;

procedure TfechamentoMensal.gridMovDiversosDblClick(Sender: TObject);
  var rp:integer;
begin
  rp:=application.MessageBox('Deseja excluir o registro?','Confirmação',4);
  if rp=6 then
  begin
    msql(qrManter,'update mov set ativo=0 where caixa='''+caixa+''' and id='''+qrConsultar.fieldbyname('id').AsString+'''',0,0);
    btnConsMD.Click;
  end;

end;

procedure TfechamentoMensal.btnConsMDClick(Sender: TObject);
begin
  with qrConsultar do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select * from mov m WHERE m.ativo=1 and mov=''FM'' and m.caixa='''+caixa+''' and m.dataCadastro='''+data+'''');
    Open;
  end;
end;

procedure TfechamentoMensal.FormShow(Sender: TObject);
begin
  carregarParametros;
end;

procedure TfechamentoMensal.Parmetros1Click(Sender: TObject);
begin
  parametros.showModal;
end;

procedure TfechamentoMensal.BitBtn2Click(Sender: TObject);
begin
   relmd.QRGroup1.enabled := true;
   msql(relmd.qrRelGeral,'select  dataCadastro,descricao,origem,categoria,sum(credito)as credito from mov where dataCadastro='''+data+'''  and mov=''FM'' and ativo=1 group by categoria,origem,datacadastro,descricao order by categoria, datacadastro,credito asc',0,1);
   relmd.qrData.Caption:='';
   relmd.QRLabel7.Caption:='Relatório Fechamento Mensal - Receitas';
   relMD.QRLabel4.Caption:='';
   relMD.qrCaixa.Caption:='';
   relmd.Preview;
end;

procedure TfechamentoMensal.cbCDKeyPress(Sender: TObject; var Key: Char);
begin
  IF KEY=#13 THEN
  begin
    cbOrigem.DroppedDown:=true;
    cbOrigem.SetFocus;
  end;
end;

procedure TfechamentoMensal.cbCategoriaKeyPress(Sender: TObject;
  var Key: Char);
begin
  IF KEY=#27 THEN
  begin
    cbOrigem.DroppedDown:=true;
    cbOrigem.SetFocus;
  end;
  IF KEY=#13 THEN
  begin
    txtDescricao.SetFocus;
  end;
end;

procedure TfechamentoMensal.cbOrigemKeyPress(Sender: TObject;
  var Key: Char);
begin
  IF KEY=#27 THEN
  begin
    cbCD.DroppedDown:=true;
    cbCD.SetFocus;
  end;
  IF KEY=#13 THEN
  begin
    cbCategoria.DroppedDown:=true;
    cbCategoria.SetFocus;
  end;
end;

procedure TfechamentoMensal.txtDescricaoKeyPress(Sender: TObject;
  var Key: Char);
begin
  IF KEY=#27 THEN
  begin
    cbCategoria.DroppedDown:=true;
    cbCategoria.SetFocus;
  end;
  IF KEY=#13 THEN
  begin
    txtValor.SetFocus;
  end;
end;

procedure TfechamentoMensal.carregarParametros;
begin
  msql(qrCombo,'select descricao from parametros where ativo=1 and tipo=''OFM''',0,1);
  cbOrigem.Items.Clear;
  cbOrigem.Items.Add('');
  with qrCombo do
  begin
    while not qrCombo.Eof do
      begin
        cbOrigem.Items.Add(qrCombo.fieldbyname('descricao').AsString);
        qrCombo.Next;
      end;
  end;
  msql(qrCombo,'select descricao from parametros where ativo=1 and tipo=''CFM''',0,1);
  cbCategoria.Items.Clear;
  cbCategoria.Items.Add('');
  with qrCombo do
  begin
    while not qrCombo.Eof do
      begin
        cbCategoria.Items.Add(qrCombo.fieldbyname('descricao').AsString);
        qrCombo.Next;
      end;
  end;
end;

end.
