unit UContrFuncionario;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, StdCtrls, Buttons, ComCtrls, Menus, DB,
  ZAbstractRODataset, ZAbstractDataset,dateUtils, ZDataset, ExtCtrls;

type
  Tcontracheque = class(TForm)
    MainMenu1: TMainMenu;
    Fecha1: TMenuItem;
    PageControl1: TPageControl;
    TabSheet2: TTabSheet;
    GroupBox3: TGroupBox;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    dt1: TDateTimePicker;
    dt2: TDateTimePicker;
    BitBtn1: TBitBtn;
    cbFuncionario: TComboBox;
    btnCC: TBitBtn;
    DBGrid1: TDBGrid;
    qr: TZQuery;
    DataSource1: TDataSource;
    qrCombo: TZQuery;
    rbDB: TRadioButton;
    rbDMD: TRadioButton;
    procedure Fecha1Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCCClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  contracheque: Tcontracheque;

implementation

uses Biblioteca, Udm, uRelConsFuncionario2;

{$R *.dfm}

procedure Tcontracheque.Fecha1Click(Sender: TObject);
begin
  close;
end;

procedure Tcontracheque.BitBtn1Click(Sender: TObject);
begin
  if rbDB.Checked=true then
  begin
    with qr do
    begin
      Close;
      SQL.Clear;
      SQL.Add('(select v.hora,v.id as cv,v.dataCadastro,CONCAT(''DESPESAS NO BAR - '',v.caixa)as descricao,');
      SQL.Add('sum((case when f.forma=''FIADO'' then f.valor else 0 end))as debito');
      SQL.Add('from vendas v inner join cliente c on c.id=v.id_cliente inner join formapgto f on f.id_vendas=v.id');
      SQL.Add('where c.ativo=1 and c.func=''SIM'' and c.nome='''+cbFuncionario.Text+''' and v.ativo=1 and  v.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+''' group by v.id,v.dataCadastro,v.caixa) ');
      Open;
    end;
  end
  else
  if rbDMD.Checked=true then
  begin
    with qr do
    begin
      Close;
      SQL.Clear;
      SQL.Add('(select m.hora,m.id,m.dataCadastro,m.descricao,m.debito from mov m inner join controleFuncionario c on  m.id=c.id_mov where m.categoria=''PGTO FUNCIONARIOS'' and m.ativo=1 and c.funcionario='''+cbFuncionario.text+''' and m.dataCadastro>='''+convdt(DateToStr(Dt1.Date))+''' and m.dataCadastro<='''+convdt(DateToStr(Dt2.Date))+''')order by dataCadastro desc  ');
      Open;
    end;
  end;
  TNumericField(qr.FieldByName('debito')).DisplayFormat := '###,###.##';
end;

procedure Tcontracheque.FormShow(Sender: TObject);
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

procedure Tcontracheque.btnCCClick(Sender: TObject);
var rp:integer; motivo:string;
begin
  {motivo := inputbox('Alerta', 'Valor do Salário','');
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
                 }

end;

procedure Tcontracheque.DBGrid1DblClick(Sender: TObject);
 var rp:integer;
begin

    rp:=application.MessageBox('Deseja excluir o registro?','Confirmação',4);
    if rp=6 then
    begin
      if rbDB.Checked=true then
      begin
        msql(qrCombo,'update vendas set ativo=0 where id='''+qr.fieldbyname('cv').AsString+'''',0,0);
      end;
      if rbDMD.Checked=true  then
      begin
        msql(qrCombo,'update mov set ativo=0 where id='''+qr.fieldbyname('id').AsString+'''',0,0);
      end;
      BitBtn1.Click;
    end;


end;

end.
