unit UMovZe;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, ComCtrls, Grids, DBGrids, StdCtrls, ExtCtrls, DB,
  ZAbstractRODataset, ZAbstractDataset, ZDataset;

type
  Tmovze = class(TForm)
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    GroupBox1: TGroupBox;
    rbDin: TRadioButton;
    rbCart: TRadioButton;
    txtValor: TLabeledEdit;
    qrAcao: TZQuery;
    Button1: TButton;
    qrMov: TZQuery;
    DataSource1: TDataSource;
    GroupBox7: TGroupBox;
    Label13: TLabel;
    Label9: TLabel;
    cbCategoriaZe: TComboBox;
    txtValorZe: TLabeledEdit;
    Button5: TButton;
    cbForma: TComboBox;
    DBGrid9: TDBGrid;
    qrCategoria: TZQuery;
    qrCat: TZQuery;
    DataSource2: TDataSource;
    txtDinheiro: TLabeledEdit;
    txtCartao: TLabeledEdit;
    Button2: TButton;
    qrConsulTemp: TZQuery;
    DataSource3: TDataSource;
    DBGrid1: TDBGrid;
    procedure Fechar1Click(Sender: TObject);
    procedure txtValorKeyPress(Sender: TObject; var Key: Char);
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure txtValorZeKeyPress(Sender: TObject; var Key: Char);
    procedure calcularTotal2;
    procedure DBGrid9DblClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure cbCategoriaZeKeyPress(Sender: TObject; var Key: Char);
    procedure cbFormaKeyPress(Sender: TObject; var Key: Char);
    procedure Button5Click(Sender: TObject);
    procedure rbDinClick(Sender: TObject);
    procedure rbCartClick(Sender: TObject);
  private
    { Private declarations }
  public
    idUsuario,data:string;
  end;

var
  movze: Tmovze;

implementation

uses Biblioteca, Udm;

{$R *.dfm}

procedure Tmovze.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure Tmovze.txtValorKeyPress(Sender: TObject; var Key: Char);
var ze, forma:string;
label x;
begin
if key=#13 then
begin
  if (rbDin.Checked =false) and (rbCart.Checked =false) then
  begin
    ShowMessage('Selecione Dinheiro ou Cartão');
    goto x;
  end;
  ze:='ZE';
  if rbDin.Checked = true then
  begin
    forma:='DINHEIRO';
  end
  else
  if rbCart.Checked = true then
  begin
    forma:='CARTÃO';
  end;

  with qrAcao do
  begin
    Close;
    SQL.Clear;
    SQL.Add('insert into movZe values(null,'''+data+''','''+ze+''','''+forma+''','''+Tiravirgula(txtValor.Text)+''')');
    ExecSQL;
  end;
  Button1.Click;
  calcularTotal2;
  txtValor.Text:='';
  rbDin.Checked:=false;
  rbCart.Checked:=false;
  x:
end;


end;

procedure Tmovze.Button1Click(Sender: TObject);
begin
  with qrMov do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM movZe where dtCad='''+data+''' order by ze');
    Open;
  end;
  calcularTotal2;
end;

procedure Tmovze.FormShow(Sender: TObject);
begin
  Button1.Click;
  Button5.Click;
  with qrCategoria do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select id,descricao,cd,tipo from parametros where ativo=1 and tipo=''CZD'' order by descricao asc') ;
  OPEN;
  end;
  cbCategoriaZe.Items.Clear;
  cbCategoriaZe.Items.Add('');
  with qrCategoria do
  begin
    while not qrCategoria.Eof do
      begin
        cbCategoriaZe.Items.Add(qrCategoria.fieldbyname('descricao').AsString);
        qrCategoria.Next;
      end;
  end;
end;

procedure Tmovze.txtValorZeKeyPress(Sender: TObject; var Key: Char);
var dinheiro,cartao:string;
begin
  if key=#13 then
  begin
    if (cbCategoriaZe.Text<>'') and (txtValorZe.Text<>'')and (cbForma.Text<>'')  then
    begin
      if(cbForma.Text='ACRESCENTAR DINHEIRO')then
      begin
        dinheiro:=txtValorZe.Text;
        cartao:='0';
      end
      else
      if(cbForma.Text='ACRESCENTAR CARTAO')then
      begin
        cartao:=txtValorZe.Text;
        dinheiro:='0';
      end
      else
      if(cbForma.Text='RETIRAR DINHEIRO')then
      begin
        dinheiro:=FormatFloat('0.00',StrToFloat(txtValorZe.Text) * -1);
        cartao:='0';
      end
      else
      if(cbForma.Text='RETIRAR CARTAO')then
      begin
        cartao:=FormatFloat('0.00',StrToFloat(txtValorZe.Text) * -1);
        dinheiro:='0';
      end
      else
      if(cbForma.Text='DINHEIRO PARA CARTAO')then
      begin
        cartao:=txtValorZe.Text;
        dinheiro:=FormatFloat('0.00',StrToFloat(txtValorZe.Text) * -1);
      end
      else
      if(cbForma.Text='CARTAO PARA DINHEIRO')then
      begin
        dinheiro:=txtValorZe.Text;
        cartao:=FormatFloat('0.00',StrToFloat(txtValorZe.Text) * -1);
      end;

      msql(qrAcao,'insert into categoriaZe values(null,'''+data+''',''ZE DELIVERY'','''+cbCategoriaZe.Text+''','''+cbForma.Text+''','''+Tiravirgula(dinheiro)+''','''+Tiravirgula(cartao)+''')',0,0);
      txtValorZe.Clear;
      cbCategoriaZe.ItemIndex:=-1;
      cbForma.ItemIndex:=-1;
      cbCategoriaZe.SetFocus;
      cbCategoriaZe.DroppedDown:=TRUE;
      Button5.Click;
      calcularTotal2;
  end;
end;
end;
procedure Tmovze.calcularTotal2;
var din1,din2,ttdin,car1,car2,ttcar:string;
begin
  msql(qrAcao,'select sum(valor)as dinheiro from movZe where dtCad='''+data+''' and forma=''DINHEIRO''',0,1);
  din1:=qrAcao.fieldbyname('dinheiro').AsString;
  if din1='' then din1:='0';
  msql(qrAcao,'select sum(valor)as cartao from movZe where dtCad='''+data+''' and forma=''CARTÃO''',0,1);
  car1:=qrAcao.fieldbyname('cartao').AsString;
  if car1='' then car1:='0';
  //categoria ze
  msql(qrAcao,'select sum(dinheiro)as dinheiro from categoriaZe where dtCad='''+data+'''',0,1);
  din2:=qrAcao.fieldbyname('dinheiro').AsString;
  if din2='' then din2:='0';
  msql(qrAcao,'select sum(cartao)as cartao from categoriaZe where dtCad='''+data+'''',0,1);
  car2:=qrAcao.fieldbyname('cartao').AsString;
  if car2='' then car2:='0';

  txtDinheiro.Text:=FormatFloat('0.00',StrToFloat(din1)+StrToFloat(din2));
  txtCartao.Text:=FormatFloat('0.00',StrToFloat(car1)+StrToFloat(car2));
end;

procedure Tmovze.DBGrid9DblClick(Sender: TObject);
var rp:integer;
begin
  rp:=application.MessageBox('Deseja excluir o registro?','Confirmação',4);
  if rp=6 then
  begin
    msql(qrAcao,'delete from categoriaze where id='''+qrCat.fieldbyname('id').AsString+'''',0,0);
    Button5.Click;
  end;

end;

procedure Tmovze.Button2Click(Sender: TObject);
var total,idVendas:string;
begin
  if txtDinheiro.Text='' then txtDinheiro.Text:='0.00';
  if txtCartao.Text='' then txtCartao.Text:='0.00';
  total:=FormatFloat('0.00',StrToFloat(txtDinheiro.Text)+StrToFloat(txtCartao.Text));
  with qrAcao do
  begin
    Close;
    SQL.Clear;
    SQL.Add('insert into vendas values(null,''ZE DELIVERY'','''+data+''','''+TimeToStr(now)+''',');
    SQL.Add(''''+idUsuario+''',null,null,null,'''+Tiravirgula(total)+''',''1'','''',''0'',''0'',''0'',''0'')');
    ExecSQL;
  end;
        msql(qrConsulTemp,'select max(id) as cv from vendas',0,1);
      idVendas:=FormatFloat('00',StrToFloatdef(qrConsulTemp.fieldbyname('cv').AsString,0));
      //inserir forma pgto
    if StrToFloat(txtDinheiro.Text)>0 then
    begin
      msql(qrAcao,'insert into formapgto values(null,'''+idVendas+''',''ZE DELIVERY'',''DINHEIRO'','''+Tiravirgula(txtDinheiro.Text)+''')',0,0);
    end;
    if StrToFloat(txtCartao.Text)>0 then
    begin
      msql(qrAcao,'insert into formapgto values(null,'''+idVendas+''',''ZE DELIVERY'',''CCREDITO'','''+Tiravirgula(txtCartao.Text)+''')',0,0);
     end;
     txtValor.Text:='';
  rbDin.Checked:=false;
  rbCart.Checked:=false;
  cbCategoriaZe.ItemIndex:=-1;
  cbForma.ItemIndex:=-1;
 txtValorZe.Text:='';
 txtDinheiro.Text:='';
 txtCartao.Text:='';
 ShowMessage('Vendas cadastrada com sucesso');
end;

procedure Tmovze.DBGrid1DblClick(Sender: TObject);
var rp:integer;
begin
  rp:=application.MessageBox('Deseja excluir o registro?','Confirmação',4);
  if rp=6 then
  begin
    msql(qrAcao,'delete from movZe where id='''+qrMov.fieldbyname('id').AsString+'''',0,0);
    Button1.Click;
    
  end;
end;

procedure Tmovze.cbCategoriaZeKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
  cbForma.SetFocus;
  cbForma.DroppedDown:=true;
  end;
end;

procedure Tmovze.cbFormaKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
  begin
    txtValorzE.SetFocus;
  end
  else
  begin
   cbCategoriaZe.SetFocus;
   cbCategoriaZe.DroppedDown:=true;
  end;
end;

procedure Tmovze.Button5Click(Sender: TObject);
begin
  msql(qrCat,'SELECT * FROM categoriaZe where dtCad='''+data+'''',0,1);
  calcularTotal2;
end;

procedure Tmovze.rbDinClick(Sender: TObject);
begin
  txtValor.SetFocus;
end;

procedure Tmovze.rbCartClick(Sender: TObject);
begin
txtValor.SetFocus;
end;

end.
