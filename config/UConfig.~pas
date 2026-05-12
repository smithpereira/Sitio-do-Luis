unit UConfig;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, Grids, DBGrids, StdCtrls, ZAbstractRODataset,
  ZAbstractDataset,StrUtils, ZDataset;

type
  Tconfig = class(TForm)
    qr: TZQuery;
    Button1: TButton;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    qrManter: TZQuery;
    Button2: TButton;
    procedure Button1Click(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  config: Tconfig;

implementation

uses Biblioteca, Udm;

{$R *.dfm}

procedure Tconfig.Button1Click(Sender: TObject);
var data,msg:string;
begin
  msql(qr,'select distinct c.contrato,c.* from clientes c where datadeslig=''11/11/1111''',0,1);
  while(not qr.eof)do
  begin
    data:=qr.fieldbyname('data').asString;
    if qr.fieldbyname('data').asString='' then
    begin
      data:='11/11/1111';
    end;
    with qrManter do
    begin
      Close;
      SQL.Clear;
      SQL.Add('insert into cliente values('''+qr.fieldbyname('contrato').asString+''','''+RemoveAcento(qr.fieldbyname('cidade').asString)+''','''+convdt(data)+''','''+TimeToStr(now)+''',');
      SQL.Add('null,');
      SQL.Add(''''+RemoveAcento(qr.fieldbyname('endereco').asString)+''','''+RemoveAcento(qr.fieldbyname('bairro').asString)+''',''PF'',');
      SQL.Add(''''+RemoveAcento(qr.fieldbyname('nome').asString)+''',');
      SQL.Add(''''+qr.fieldbyname('cpf').asString+''','''+qr.fieldbyname('identidade').asString+''',');
      SQL.Add('null,'''+qr.fieldbyname('email').asString+''',');
      SQL.Add('null,null,');
      SQL.Add('null,'''+qr.fieldbyname('PADICIONAL').asString+''',');
      SQL.Add(''''+qr.fieldbyname('lacre').asString+''','''+qr.fieldbyname('telefone').asString+''',');
      if RemoveAcento(qr.fieldbyname('cidade').asString)='VITORIA'THEN
      BEGIN
        msg:='44,90';
      end
      else
      begin
        msg:='35,00';
      end;
      SQL.add(''''+qr.fieldbyname('celular').asString+''','''+tiravirgula(msg)+''','''+qr.fieldbyname('condicao').asString+''')');
      ExecSQL;
    end;
    qr.Next;
  end;
  ShowMessage('Clientes cadastrados');
end;

procedure Tconfig.DBGrid1DblClick(Sender: TObject);
var iPos: Integer; 
begin 


end;

procedure Tconfig.Button2Click(Sender: TObject);
begin
  msql(qr,'select contrato, datadeslig from clientes where datadeslig<>''11/11/1111''',0,1);
  while(not qr.eof)do
  begin
    msql(qrManter,'update cliente set datadeslig='''+convdt(qr.fieldbyname('datadeslig').AsString)+''' where id='''+qr.fieldbyname('contrato').AsString+'''',0,0);
    qr.Next;
  end;
  ShowMessage('ok');
end;

end.
