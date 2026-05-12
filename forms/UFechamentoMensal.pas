unit UFechamentoMensal;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, StdCtrls, Buttons, ExtCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset, Grids, DBGrids, ComCtrls;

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
    cbFuncionario: TComboBox;
    Label2: TLabel;
    qrMaxIdMD: TZQuery;
    qrCategoria: TZQuery;
    Button1: TButton;
    edIdMov: TEdit;
    Button2: TButton;
    Label3: TLabel;
    dtCadastro: TDateTimePicker;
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
    procedure cbCategoriaExit(Sender: TObject);
    procedure cbFuncionarioKeyPress(Sender: TObject; var Key: Char);
    procedure cbCategoriaSelect(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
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
label x;
var id,evento:integer;
begin
  IF KEY=#27 THEN
  begin
    txtDescricao.SetFocus;
  end;
  IF KEY=#13 THEN
  begin
    if  cbCategoria.Text='PGTO FUNCIONARIOS' then
    begin
      if cbFuncionario.Text='' then
      begin
        ShowMessage('Funcionário Obrigatório');
        goto x;
      end;
      if cbCD.Text='C' then
      begin
        ShowMessage('Não é possivel lançar Crédito do Funcionário');
        goto x;
      end;
    end;
    if(cbOrigem.Text<>'')and(cbCD.Text<>'')and(cbCategoria.Text<>'')and(txtDescricao.Text<>'')and(txtValor.Text<>'')then
    begin
      if cbCD.Text='C' then
      begin
        with qrManter do
        begin
          Close;
          SQL.Clear;
          SQL.Add('insert into mov values(null,'''+caixa+''','''+convdt(DateToStr(dtCadastro.Date))+''','''+TimeToStr(now)+''',');
          SQL.Add('''C'',''FM'','''+RemoveAcento(trim(txtDescricao.Text))+''','''+Tiravirgula(txtValor.Text)+''',''0'',''1'','''+idUsuario+''',');
          SQL.Add(''''+cbCategoria.Text+''','''+cbOrigem.Text+''',''0'',''0'', null,null, null)');
          ExecSQL;
        end;

      end
      else
      if cbCD.Text='D' then
      begin
         msql(qrMaxIdMD,'select max(id)as id from mov',0,1);
         id:=qrMaxIdMD.fieldbyname('id').AsInteger + 1;

        if cbCategoria.Text='PGTO FUNCIONARIOS' then
        begin
          with qrManter do
          begin
            Close;
            SQL.Clear;
            SQL.Add('insert into controleFuncionario values(null,'''+IntToStr(id)+''','''+convdt(DateToStr(dtCadastro.Date))+''','''+TimeToStr(now)+''',');
            SQL.Add('''0'','''+cbfuncionario.text+''',''0'','''+Tiravirgula(txtValor.Text)+''',''1'','''+idUsuario+''')');
            ExecSQL;
          end;
        with qrManter do
        begin
          Close;
          SQL.Clear;
          SQL.Add('insert into mov values(null,'''+caixa+''','''+convdt(DateToStr(dtCadastro.Date))+''','''+TimeToStr(now)+''',');
          SQL.Add('''D'',''FM'','''+RemoveAcento(trim(txtDescricao.Text))+''',''0'','''+Tiravirgula(txtValor.Text)+''',''1'','''+idUsuario+''',');
          SQL.Add(''''+cbCategoria.Text+''','''+cbOrigem.Text+''',''0'',''0'','''+cbFuncionario.Text+''', null, null)');
          ExecSQL;
        end;
      end
      else
      begin

              with qrManter do
        begin
          Close;
          SQL.Clear;
          SQL.Add('insert into mov values(null,'''+caixa+''','''+convdt(DateToStr(dtCadastro.Date))+''','''+TimeToStr(now)+''',');
          SQL.Add('''D'',''FM'','''+RemoveAcento(trim(txtDescricao.Text))+''',''0'','''+Tiravirgula(txtValor.Text)+''',''1'','''+idUsuario+''',');
          SQL.Add(''''+cbCategoria.Text+''','''+cbOrigem.Text+''',''0'',''0'',null, null, null)');
          ExecSQL;
        end;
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
    x:
  end;

end;

procedure TfechamentoMensal.gridMovDiversosDblClick(Sender: TObject);
  var rp:integer;
begin
cbCategoria.ItemIndex := cbCategoria.items.IndexOf(qrConsultar.fieldbyname('categoria').AsString);
cbOrigem.ItemIndex := cbOrigem.items.IndexOf(qrConsultar.fieldbyname('origem').AsString);
cbCd.ItemIndex := cbCd.items.IndexOf(qrConsultar.fieldbyname('cd').AsString);
cbFuncionario.ItemIndex := cbFuncionario.items.IndexOf(qrConsultar.fieldbyname('funcionario').AsString);
txtDescricao.Text:= qrConsultar.fieldbyname('descricao').AsString;
if cbCD.Text='C' then
begin
  txtValor.Text:= qrConsultar.fieldbyname('credito').AsString;
end
else
begin
    txtValor.Text:= qrConsultar.fieldbyname('debito').AsString;
end;
edIdMov.Text:= qrConsultar.fieldbyname('id').AsString;

end;

procedure TfechamentoMensal.btnConsMDClick(Sender: TObject);
begin
  with qrConsultar do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select * from mov m inner join usuario u on u.id=m.id_usuario WHERE m.ativo=1 and mov=''FM'' and m.caixa='''+caixa+''' and m.dataCadastro='''+convdt(DateToStr(dtCadastro.Date))+'''');
    Open;
  end;
end;

procedure TfechamentoMensal.FormShow(Sender: TObject);
begin
  dtCadastro.Date:=Date();
  carregarParametros;
    msql(qrCategoria,'select nome from cliente where ativo=1 and func=''SIM'' order by nome asc',0,1);
  cbFuncionario.Items.Clear;
  cbFuncionario.Items.Add('');
  with qrCategoria do
  begin
    while not qrCategoria.Eof do
      begin
        cbFuncionario.Items.Add(qrCategoria.fieldbyname('nome').AsString);
        qrCategoria.Next;
      end;
  end;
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
    if cbCategoria.Text='PGTO FUNCIONARIOS' then
  begin
  cbFuncionario.DroppedDown:=true;
    cbFuncionario.SetFocus;
  END
  else
  begin
      txtDescricao.SetFocus;
  end;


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
  msql(qrCombo,'select descricao from parametros where ativo=1 and tipo=''OFM'' order by descricao asc',0,1);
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
  msql(qrCombo,'select descricao from parametros where ativo=1 and tipo=''CFM'' order by descricao asc',0,1);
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

procedure TfechamentoMensal.cbCategoriaExit(Sender: TObject);
begin
  if cbCategoria.Text='PGTO FUNCIONARIOS' then
  begin
    cbFuncionario.Visible:=TRUE;
    label2.Visible:=TRUE;
    cbFuncionario.Enabled:=TRUE;
  END
  else
  begin
      label2.Visible:=false;
    cbFuncionario.Visible :=FALSE;
            cbFuncionario.Enabled:=FALSE;
  end;
end;

procedure TfechamentoMensal.cbFuncionarioKeyPress(Sender: TObject;
  var Key: Char);
begin
  IF KEY=#27 THEN
  begin
    cbCategoria.DroppedDown:=true;
    cbCategoria.SetFocus;
  end;
  IF KEY=#13 THEN
  begin
    txtDescricao.SetFocus;
  end;
end;

procedure TfechamentoMensal.cbCategoriaSelect(Sender: TObject);
begin
cbCategoriaExit(Sender);
end;

procedure TfechamentoMensal.Button1Click(Sender: TObject);
label x;
var credito,debito : string;
begin
  if  cbCategoria.Text='PGTO FUNCIONARIOS' then
  begin
    if cbFuncionario.Text='' then
    begin
      ShowMessage('Funcionário Obrigatório');
      goto x;
    end;
    if cbCD.Text='C' then
    begin
      ShowMessage('Não é possivel lançar Crédito do Funcionário');
      goto x;
    end;
  end;
  if(edIdMov.Text<>'')and(cbOrigem.Text<>'')and(cbCD.Text<>'')and(cbCategoria.Text<>'')and(txtDescricao.Text<>'')and(txtValor.Text<>'')then
  begin
    if cbCD.Text = 'C' then
    begin
      credito := Tiravirgula(txtValor.Text);
      debito := '0';
    end
    else
    if cbCD.Text = 'D' then
    begin
      debito := Tiravirgula(txtValor.Text);
      credito := '0';
    end;
      //dataCadastro='''+data+''',hora='''+TimeToStr(now)+''',
    with qrManter do
    begin
      Close;
      SQL.Clear;
      SQL.Add('update mov set caixa='''+caixa+''',dataCadastro='''+convdt(DateToStr(dtCadastro.Date))+''',');
      SQL.Add('cd='''+cbCD.Text+''',descricao='''+RemoveAcento(trim(txtDescricao.Text))+''',credito='''+credito+''',debito='''+debito+''',id_usuario='''+idUsuario+''',');
      SQL.Add('categoria='''+cbCategoria.Text+''',origem='''+cbOrigem.Text+''' where id = '''+edIdMov.Text+'''');
      ExecSQL;
    end;
    with qrManter do
    begin
      Close;
      SQL.Clear;
      SQL.Add('update controleFuncionario set dataCadastro='''+convdt(DateToStr(dtCadastro.Date))+''',');
      SQL.Add('funcionario='''+cbfuncionario.text+''',credito='''+credito+''',debito='''+debito+''',id_usuario='''+idUsuario+''' where id_mov = '''+edIdMov.Text+'''');
      ExecSQL;
    end;
      txtDescricao.Clear;
      txtValor.Clear;
      cbCategoria.ItemIndex:=-1;
      cbFuncionario.ItemIndex:=-1;
      cbCD.ItemIndex:=-1;
      cbOrigem.ItemIndex:=-1;
      edIdMov.Clear;
      btnConsMD.Click;

  end;

  x:
end;

procedure TfechamentoMensal.Button2Click(Sender: TObject);
var rp:integer;
begin
  rp:=application.MessageBox('Deseja excluir o registro?','Confirmação',4);
  if rp=6 then
  begin
    msql(qrManter,'update mov set ativo=0 where caixa='''+caixa+''' and id='''+edIdMov.Text+'''',0,0);
    txtDescricao.Clear;
    txtValor.Clear;
    cbCategoria.ItemIndex:=-1;
    cbFuncionario.ItemIndex:=-1;
    cbCD.ItemIndex:=-1;
    cbOrigem.ItemIndex:=-1;
    edIdMov.Clear;
    btnConsMD.Click;
  end;
end;

end.
