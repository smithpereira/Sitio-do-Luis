unit uControleMesa;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, Menus, StdCtrls, ComCtrls, DB,
  ZAbstractRODataset, ZAbstractDataset, ZDataset, ExtCtrls,DateUtils;

type
  TcontroleMesa = class(TForm)
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    txtDt1: TDateTimePicker;
    txtdt2: TDateTimePicker;
    Button1: TButton;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    DBGrid1: TDBGrid;
    qr: TZQuery;
    qrCombo2: TZQuery;
    DataSource1: TDataSource;
    txtMesa: TEdit;
    DBGrid2: TDBGrid;
    DataSource2: TDataSource;
    qrM: TZQuery;
    txtTotal: TLabeledEdit;
    txtQtd: TLabeledEdit;
    txtMedia: TLabeledEdit;
    Label1: TLabel;
    Button2: TButton;
    qrM1: TZQuery;
    procedure Fechar1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure txtMesaChange(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure DBGrid2DblClick(Sender: TObject);
    procedure DBGrid2CellClick(Column: TColumn);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  controleMesa: TcontroleMesa;  linha:integer;

implementation

uses Biblioteca, udm, uRelatorioMesa, uRelatorioControle,
  uPreRel, uRelMesa1;

{$R *.dfm}

procedure TcontroleMesa.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure TcontroleMesa.Button1Click(Sender: TObject);
var total,qtd,media:string;
begin
 if (txtMesa.Text<>'') then
  begin
    msql(qrM1,'select v.dataCadastro,v.mesa,v.nome_mesa,i.produto as descricao,sum(i.peso)as peso,i.precoVenda,i.desconto,sum(i.quantidade)as quantidade,sum(v.total)as total from vendas v inner join itens_vendas i on v.id=i.id_vendas where v.mesa='''+txtMesa.Text+''' and v.mesa>0 and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' group by v.dataCadastro,mesa,v.nome_mesa,i.produto order by v.datacadastro desc',0,1);
    if qrM1.RecordCount > 0 then
    begin
       TNumericField(qrM1.FieldByName('precoVenda')).DisplayFormat := '0.00';
       TNumericField(qrM1.FieldByName('peso')).DisplayFormat := '0.00';
        TNumericField(qrM1.FieldByName('desconto')).DisplayFormat := '0.00';
        TNumericField(qrM1.FieldByName('total')).DisplayFormat := '0.00';
        TNumericField(qrM1.FieldByName('quantidade')).DisplayFormat := '00';
    end;
  end
  else
  if (txtMesa.Text='') then
  begin
    with qrM1 do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select v.dataCadastro,v.mesa,v.nome_mesa,i.produto as descricao,sum(i.peso)as peso,i.precoVenda,i.desconto,');
      SQL.add('sum(i.quantidade)as quantidade,sum(v.total)as total from vendas v inner join itens_vendas i on v.id=i.id_vendas');
      SQL.Add('where  v.mesa>0 and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+'''');
      SQL.Add('group by v.dataCadastro,mesa,v.nome_mesa,i.produto order by v.datacadastro desc');
      Open;
    end;
    if qrM1.RecordCount > 0 then
    begin
       TNumericField(qrM1.FieldByName('precoVenda')).DisplayFormat := '0.00';
       TNumericField(qrM1.FieldByName('peso')).DisplayFormat := '0.00';
        TNumericField(qrM1.FieldByName('desconto')).DisplayFormat := '0.00';
        TNumericField(qrM1.FieldByName('total')).DisplayFormat := '0.00';
        TNumericField(qrM1.FieldByName('quantidade')).DisplayFormat := '00';
    end;
  end;
  with qrM do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select mesa,sum(total) as total,(select count(Distinct mesa) from vendas where mesa >0');
    SQL.Add('and  dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''') as quantidade,');
    SQL.Add('sum(total/(select count(Distinct mesa) from vendas where mesa >0 and  dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''')) as media from vendas where  dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and');
    SQL.Add('dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and mesa>0 group by mesa order by mesa asc');
    Open;
  end;
  TNumericField(qrM.FieldByName('media')).DisplayFormat := '0.00';
  TNumericField(qrM.FieldByName('total')).DisplayFormat := '0.00';
  TNumericField(qrM.FieldByName('quantidade')).DisplayFormat := '00';

   msql(qr,'select  sum(total) as total from vendas where dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and mesa>0',0,1);
   total:=qr.fieldbyname('total').AsString;
   if total='' then total:='0';
   txtTotal.Text:=total;

   txtQtd.Text:=IntToStr(qrM.FieldByName('quantidade').AsInteger);
   if txtQtd.Text='' then txtQtd.Text:='0';

   txtMedia.Text:=FormatFloat('0.00',StrToFloat(total)/StrToFloat(txtQtd.Text));
end;

procedure TcontroleMesa.FormShow(Sender: TObject);
begin
txtDt1.Date:=StartOfTheMonth(now);
txtDt2.Date:=UltimoDiaMes(now);

end;

procedure TcontroleMesa.txtMesaChange(Sender: TObject);
var total,qtd,media:string;
begin
  if (txtMesa.Text<>'') then
  begin
    with qrM do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select mesa,sum(total) as total,(select count(Distinct mesa) from vendas where mesa='''+txtMesa.Text+''' and mesa >0');
      SQL.Add('and  dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''') as quantidade,');
      SQL.Add('sum(total/(select count(Distinct mesa) from vendas where mesa='''+txtMesa.Text+''' and  mesa >0 and  dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''')) as media from vendas where mesa='''+txtMesa.Text+''' and  dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and');
      SQL.Add('dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and mesa>0 group by mesa order by mesa asc');
      Open;
    end;
    TNumericField(qrM.FieldByName('media')).DisplayFormat := '0.00';
    TNumericField(qrM.FieldByName('total')).DisplayFormat := '0.00';
    TNumericField(qrM.FieldByName('quantidade')).DisplayFormat := '00';

     msql(qr,'select  sum(total) as total from vendas where mesa='''+txtMesa.Text+''' and  dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' and mesa>0',0,1);
     total:=qr.fieldbyname('total').AsString;
     if total='' then total:='0';
     txtTotal.Text:=total;

     txtQtd.Text:=IntToStr(qrM.FieldByName('quantidade').AsInteger);
     if txtQtd.Text='' then txtQtd.Text:='0';

     txtMedia.Text:=FormatFloat('0.00',StrToFloat(total)/StrToFloat(txtQtd.Text));
  end
  else
  begin
     Button1Click(Self);

  end;
end;

procedure TcontroleMesa.Button2Click(Sender: TObject);
var saldAnt,saldo:string;
begin
  if (txtMesa.Text<>'') then
  begin

  msql(relMesa1.qrGeral,'select v.dataCadastro,v.mesa,v.nome_mesa,i.produto as descricao,sum(i.peso)as peso,i.precoVenda,i.desconto,sum(i.quantidade)as quantidade,sum(v.total)as total from vendas v inner join itens_vendas i on v.id=i.id_vendas where v.mesa='''+txtMesa.Text+''' and v.mesa>0 and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' group by v.dataCadastro,v.mesa,v.nome_mesa,i.produto,i.precoVenda,i.desconto order by v.datacadastro desc',0,1);
    if relMesa1.qrGeral.RecordCount > 0 then
    begin
       TNumericField(relMesa1.qrGeral.FieldByName('precoVenda')).DisplayFormat := '0.00';
       TNumericField(relMesa1.qrGeral.FieldByName('peso')).DisplayFormat := '0.00';
        TNumericField(relMesa1.qrGeral.FieldByName('desconto')).DisplayFormat := '0.00';
        TNumericField(relMesa1.qrGeral.FieldByName('total')).DisplayFormat := '0.00';
        TNumericField(relMesa1.qrGeral.FieldByName('quantidade')).DisplayFormat := '00';
    end;
  end
  else
  if (txtMesa.Text='') then
  begin
    msql(relMesa1.qrGeral,'select v.dataCadastro,v.mesa,v.nome_mesa,i.produto as descricao,sum(i.peso)as peso,i.precoVenda,i.desconto,sum(i.quantidade)as quantidade,sum(v.total)as total from vendas v inner join itens_vendas i on v.id=i.id_vendas where v.mesa>0 and v.dataCadastro>='''+convdt(DateToStr(txtDt1.Date))+''' and v.dataCadastro<='''+convdt(DateToStr(txtDt2.Date))+''' group by v.dataCadastro,v.mesa,v.nome_mesa,i.produto,i.precoVenda,i.desconto order by v.datacadastro desc',0,1);
    if relMesa1.qrGeral.RecordCount > 0 then
    begin
       TNumericField(relMesa1.qrGeral.FieldByName('precoVenda')).DisplayFormat := '0.00';
       TNumericField(relMesa1.qrGeral.FieldByName('peso')).DisplayFormat := '0.00';
       TNumericField(relMesa1.qrGeral.FieldByName('desconto')).DisplayFormat := '0.00';
       TNumericField(relMesa1.qrGeral.FieldByName('total')).DisplayFormat := '0.00';
       TNumericField(relMesa1.qrGeral.FieldByName('quantidade')).DisplayFormat := '00';
    end;
  end;
  relMesa1.qrData.Caption:=DateToStr(txtDt1.Date)+' A '+DateToStr(txtDt2.Date);
  relMesa1.Preview;
end;

procedure TcontroleMesa.Button3Click(Sender: TObject);
begin
  DBGrid1.Visible:=true;
end;

procedure TcontroleMesa.DBGrid2DblClick(Sender: TObject);
begin
    msql(qrCombo2,'select dataCadastro,mesa,nome_mesa,produto as descricao,sum(peso)as peso,precoVenda,desconto,sum(quantidade)as quantidade,sum(total)as total from vendas v inner join itens_vendas i on v.id=i.id_vendas where mesa='''+qrM.fieldbyname('mesa').AsString+''' group by dataCadastro,nome_mesa,produto order by datacadastro desc',0,1);
    if qrCombo2.RecordCount > 0 then
    begin
       TNumericField(qrCombo2.FieldByName('precoVenda')).DisplayFormat := '0.00';
       TNumericField(qrCombo2.FieldByName('peso')).DisplayFormat := '0.00';
       TNumericField(qrCombo2.FieldByName('desconto')).DisplayFormat := '0.00';
       TNumericField(qrCombo2.FieldByName('total')).DisplayFormat := '0.00';
       TNumericField(qrCombo2.FieldByName('quantidade')).DisplayFormat := '00';
    end;
end;

procedure TcontroleMesa.DBGrid2CellClick(Column: TColumn);
begin
    msql(qrCombo2,'select v.dataCadastro,v.mesa,v.nome_mesa,i.produto as descricao,sum(i.peso)as peso,i.precoVenda,i.desconto,sum(i.quantidade)as quantidade,sum(v.total)as total from vendas v inner join itens_vendas i on v.id=i.id_vendas where v.mesa='''+qrM.fieldbyname('mesa').AsString+''' group by dataCadastro,nome_mesa,produto order by datacadastro desc',0,1);
    if qrCombo2.RecordCount > 0 then
    begin
       TNumericField(qrCombo2.FieldByName('precoVenda')).DisplayFormat := '0.00';
       TNumericField(qrCombo2.FieldByName('peso')).DisplayFormat := '0.00';
       TNumericField(qrCombo2.FieldByName('desconto')).DisplayFormat := '0.00';
       TNumericField(qrCombo2.FieldByName('total')).DisplayFormat := '0.00';
       TNumericField(qrCombo2.FieldByName('quantidade')).DisplayFormat := '00';
    end;
end;

end.
