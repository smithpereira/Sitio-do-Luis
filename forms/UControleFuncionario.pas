unit UControleFuncionario;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, StdCtrls, ExtCtrls, Grids, DBGrids, Buttons, ComCtrls,
  DB, ZAbstractRODataset, ZAbstractDataset,dateUtils, ZDataset;

type
  TcontroleFuncionario = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    Cadastro1: TMenuItem;
    PageControl1: TPageControl;
    TabSheet2: TTabSheet;
    GroupBox3: TGroupBox;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    dt1: TDateTimePicker;
    dt2: TDateTimePicker;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    DBGrid1: TDBGrid;
    cbFuncionario: TComboBox;
    qrCons: TZQuery;
    qrCombo: TZQuery;
    DataSource1: TDataSource;
    rbAtivo: TRadioButton;
    rbInativo: TRadioButton;
    qrPgtos: TZQuery;
    qrVendas: TZQuery;
    qrCliente: TZQuery;
    qrTotal: TZQuery;
    dsVendas: TDataSource;
    DataSource2: TDataSource;
    btnCC: TBitBtn;
    procedure Cadastro1Click(Sender: TObject);
    procedure Fechar1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure cbFuncionarioSelect(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure rbAtivoClick(Sender: TObject);
    procedure rbInativoClick(Sender: TObject);
    procedure total;
    procedure btnCCClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  controleFuncionario: TcontroleFuncionario; ativo:integer;

implementation

uses uFuncionario, Biblioteca, Udm, uRelConsFuncionario, UPDV,
  uRelConsFuncionario2, uManterCliente, UContrFuncionario, UCkContraCheque;

{$R *.dfm}

procedure TcontroleFuncionario.Cadastro1Click(Sender: TObject);
begin
  manterCliente.showmodal;
end;

procedure TcontroleFuncionario.Fechar1Click(Sender: TObject);
begin
  if pdv.Visible=true then
  begin
    pdv.carregarParametros;
  end;
  close;
end;

procedure TcontroleFuncionario.FormShow(Sender: TObject);
begin
  dt1.Date:=StartOfTheMonth(Date);
  dt2.Date:=UltimoDiaMes(now);
  msql(qrCombo,'select id,nome from cliente where ativo=1 and func=''SIM''order by nome asc',0,1);
  cbFuncionario.Items.Clear;
  cbFuncionario.Items.Add('');
  with qrCombo do
  begin
    while not qrCombo.Eof do
      begin
        cbFuncionario.Items.Add(qrCombo.fieldbyname('nome').AsString);
        qrCombo.Next;
      end;
  end;

end;

procedure TcontroleFuncionario.BitBtn1Click(Sender: TObject);
begin
  if (cbFuncionario.Text<>'') then
  begin
    with qrCons do
    begin
      close;
      Sql.Clear;
      sql.add('SELECT dataCadastro,hora,funcionario,credito,debito,  saldo');
      sql.add('FROM (SELECT  dataCadastro,hora,funcionario,credito,debito,@debito_credito := cd AS tipo,');
      sql.add('@saldo := IF(@debito_credito = 1, @saldo + credito, @saldo - debito) AS saldo');
      sql.add('FROM controleFuncionario , (SELECT @debito_credito := 0, @saldo := 0) as vars where  funcionario='''+cbFuncionario.Text+''' and ativo='''+IntToStr(ativo)+'''  and dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''   ORDER BY dataCadastro desc) AS extrato');
      sql.add('union all');
      sql.Add('SELECT null, null, null, null,null, @saldo');
      Open;
    end;
  end
  else
  if (cbFuncionario.Text='') then
  begin
    with qrCons do
    begin
      close;
      Sql.Clear;
      sql.add('SELECT dataCadastro,hora,funcionario,credito,debito,  saldo');
      sql.add('FROM (SELECT  dataCadastro,hora,funcionario,credito,debito,@debito_credito := cd AS tipo,');
      sql.add('@saldo := IF(@debito_credito = 1, @saldo + credito, @saldo - debito) AS saldo');
      sql.add('FROM controleFuncionario , (SELECT @debito_credito := 0, @saldo := 0) as vars where  dataCadastro>='''+convdt(DateToStr(Dt1.Date))+'''and ativo='''+IntToStr(ativo)+''' and dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''     ORDER BY dataCadastro desc) AS extrato');
      sql.add('union all');
      sql.Add('SELECT null, null, null, null,null, @saldo');
      Open;
    end;
  end;
  TNumericField(qrCons.FieldByName('credito')).DisplayFormat := '###,###.##';
  TNumericField(qrCons.FieldByName('debito')).DisplayFormat := '###,###.##';
    TNumericField(qrCons.FieldByName('saldo')).DisplayFormat := '###,###.##';
end;

procedure TcontroleFuncionario.cbFuncionarioSelect(Sender: TObject);
begin
  if (cbFuncionario.Text<>'') then
  begin
    with qrCons do
    begin
      close;
      Sql.Clear;
      sql.add('SELECT dataCadastro,hora,funcionario,credito,debito,  saldo');
      sql.add('FROM (SELECT  dataCadastro,hora,funcionario,credito,debito,@debito_credito := cd AS tipo,');
      sql.add('@saldo := IF(@debito_credito = 1, @saldo + credito, @saldo - debito) AS saldo');
      sql.add('FROM controleFuncionario , (SELECT @debito_credito := 0, @saldo := 0) as vars where  funcionario='''+cbFuncionario.Text+''' and ativo='''+IntToStr(ativo)+'''   ORDER BY dataCadastro desc) AS extrato');
      sql.add('union all');
      sql.Add('SELECT null, null, null, null,null, @saldo');
      Open;
    end;
  end
  else
  if (cbFuncionario.Text='') then
  begin
    with qrCons do
    begin
      close;
      Sql.Clear;
      sql.add('SELECT dataCadastro,hora,funcionario,credito,debito,  saldo');
      sql.add('FROM (SELECT  dataCadastro,hora,funcionario,credito,debito,@debito_credito := cd AS tipo,');
      sql.add('@saldo := IF(@debito_credito = 1, @saldo + credito, @saldo - debito) AS saldo');
      sql.add('FROM controleFuncionario , (SELECT @debito_credito := 0, @saldo := 0) as vars where  ativo='''+IntToStr(ativo)+'''  ORDER BY dataCadastro desc) AS extrato');
      sql.add('union all');
      sql.Add('SELECT null, null, null, null,null, @saldo');
      Open;
    end;
  end;
end;

procedure TcontroleFuncionario.BitBtn2Click(Sender: TObject);
begin
 if (cbFuncionario.Text<>'') then
  begin
    with RelConsFuncionario.qrRelGeral do
    begin
      close;
      Sql.Clear;
      sql.add('SELECT dataCadastro,hora,funcionario,credito,debito,saldo');
      sql.add('FROM (SELECT  dataCadastro,hora,funcionario,credito,debito,@debito_credito := cd AS tipo,');
      sql.add('@saldo := IF(@debito_credito = 1, @saldo + credito, @saldo - debito) AS saldo');
      sql.add('FROM controleFuncionario , (SELECT @debito_credito := 0, @saldo := 0) as vars where funcionario='''+cbFuncionario.Text+''' and ativo='''+IntToStr(ativo)+'''  and dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(Dt2.Date))+'''     ORDER BY dataCadastro desc) AS extrato');
      sql.add('union all');
      sql.Add('SELECT null, null, null, null,null, @saldo');
      Open;
    end;
  end
  else
  if (cbFuncionario.Text='') then
  begin
    with RelConsFuncionario.qrRelGeral  do
    begin
      close;
      Sql.Clear;
      sql.add('SELECT dataCadastro,hora,funcionario,credito,debito,saldo');
      sql.add('FROM (SELECT  dataCadastro,hora,funcionario,credito,debito,@debito_credito := cd AS tipo,');
      sql.add('@saldo := IF(@debito_credito = 1, @saldo + credito, @saldo - debito) AS saldo');
      sql.add('FROM controleFuncionario , (SELECT @debito_credito := 0, @saldo := 0) as vars where dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(Dt2.Date))+''' and ativo='''+IntToStr(ativo)+'''    ORDER BY dataCadastro desc) AS extrato');
      sql.add('union all');
      sql.Add('SELECT null, null, null, null,null, @saldo');
      Open;
    end;
  end;
  if ativo=1 then
  begin
    RelConsFuncionario.qrCaixa.Caption:='Ativo - Período: '+DateToStr(Dt1.Date)+' Á '+DateToStr(Dt2.Date);
  end
  else
  begin
    RelConsFuncionario.qrCaixa.Caption:='Inativo - Período: '+DateToStr(Dt1.Date)+' Á '+DateToStr(Dt2.Date);
  end;
  RelConsFuncionario.Preview;
end;

procedure TcontroleFuncionario.rbAtivoClick(Sender: TObject);
begin
  ativo:=1;
end;

procedure TcontroleFuncionario.rbInativoClick(Sender: TObject);
begin
  ativo:=0;
end;

procedure TcontroleFuncionario.total;
var ttf2,ttp2,deb:string;
begin
  
end;

procedure TcontroleFuncionario.btnCCClick(Sender: TObject);
 var rp:integer; motivo:string;
begin
  if cbFuncionario.Text<>'' then
  begin
    ckContraCheque.cbFuncionario.Text:=cbFuncionario.Text;
    ckcontracheque.showmodal;
  end
  else
  begin
    ShowMessage('Funcionário é obrigatório');
  end;
   { motivo := inputbox('Alerta', 'Valor do Salário','');
    if motivo <> '' then
    begin
      with RelConsFuncionario2.qrRelGeral do
      begin
        Close;
        SQL.Clear;
        SQL.Add('(select v.id as cv,v.dataCadastro,CONCAT(''DESPESAS NO BAR - '',v.caixa)as descricao,');
        SQL.Add('sum((case when f.forma=''FIADO'' then f.valor else 0 end))as debito');
        SQL.Add('from vendas v inner join cliente c on c.id=v.id_cliente inner join formapgto f on f.id_vendas=v.id');
        SQL.Add('where c.ativo=1 and c.func=''SIM'' and c.nome='''+cbFuncionario.Text+''' and v.ativo=1 and  v.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+''' group by v.id,v.dataCadastro,v.caixa) ');
        SQL.Add('union all');
        SQL.Add('(select m.id,m.dataCadastro,m.descricao,m.debito from mov m inner join controleFuncionario c on  m.id=c.id_mov where m.categoria=''PGTO FUNCIONARIOS'' and m.ativo=1 and c.funcionario='''+cbFuncionario.text+''' and m.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and m.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+''')order by dataCadastro desc  ');
        Open;
      end;
      RelConsFuncionario2.qrSalarioMes.Caption:=FormatFloat('0.00',StrToFloat(motivo));
      RelConsFuncionario2.qrTotalDebito.Caption:=FormatFloat('0.00',RelConsFuncionario2.QRExpr2.Value.dblResult);
      RelConsFuncionario2.qrCaixa.Caption:='Funcionário: '+cbFuncionario.Text+' - '+DateToStr(Dt1.Date)+' Á '+DateToStr(Dt2.Date);
      RelConsFuncionario2.Preview;
    end; }
end;

end.
