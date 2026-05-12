unit UPorcoes;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, StdCtrls, ExtCtrls, Buttons, Menus, DB,
  ZAbstractRODataset, ZAbstractDataset, ZDataset;

type
  Tporcoes = class(TForm)
    DBGrid1: TDBGrid;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    BitBtn1: TBitBtn;
    txtNumero: TLabeledEdit;
    BitBtn2: TBitBtn;
    qrCons: TZQuery;
    DataSource1: TDataSource;
    txtQtd: TLabeledEdit;
    qrCount: TZQuery;
    txtMedia: TLabeledEdit;
    txtID: TEdit;
    procedure Fechar1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure BitBtn1Click(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }
  public
    data,caixa:string;
  end;

var
  porcoes: Tporcoes;

implementation

uses Biblioteca, Udm;

{$R *.dfm}

procedure Tporcoes.Fechar1Click(Sender: TObject);
begin
close;
end;

procedure Tporcoes.FormShow(Sender: TObject);
var t:string;
begin
  with qrCons do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select p.id,p.hora,p.cv,concat(c.sigla,p.numero)as numero,p.numero as n,p.produto,p.situacao,');
    SQL.Add('horaBaixa,TIMEDIFF(p.horaBaixa,hora)  as tempo from porcoes p inner join produto pro on p.produto=pro.descricao left join configtick c on c.id_produto=pro.id where p.caixa='''+caixa+''' and p.dataCadastro='''+data+''' order by p.cv desc');
    Open;
  end;
    msql(qrCount,'select count(id)as id from porcoes where caixa='''+caixa+'''and dataCadastro='''+data+''' and situacao=''PENDENTE''',0,1);
    txtQtd.Text:=FormatFloat('00',StrToFloat(qrCount.fieldbyname('id').AsString));
  msql(qrCount,'select time_format( SEC_TO_TIME( avg( TIME_TO_SEC( TIMEDIFF(horaBaixa,hora) ) ) ),''%H:%i:%s'')  as id2 from porcoes where caixa='''+caixa+'''and dataCadastro='''+data+'''',0,1);
  if qrCount.RecordCount > 0 then
  t:= qrCount.fieldbyname('id2').AsString;
  if t='' then t:='0';
 // Hora:=StrToTime(t);
  txtMedia.Text:= t;
end;

procedure Tporcoes.DBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  with DBGrid1 do
  begin
    if AnsiLowerCase(Column.FieldName) = 'situacao' then
    begin
      if qrCons.FieldByName('situacao').AsString='ENTREGUE' then
      begin
        Canvas.Brush.Color := clRed;
      end
      else
      if qrCons.FieldByName('situacao').AsString='PENDENTE' then
      begin
        Canvas.Brush.Color := clGreen;
      end;
    end;
    Canvas.FillRect(Rect);
    DefaultDrawColumnCell(Rect,DataCol,Column,State);
  end;
end;

procedure Tporcoes.BitBtn1Click(Sender: TObject);
var t:string;     Hora: TTime;
begin
 // msql(qrCons,'select p.hora,p.cv,concat(c.sigla,p.numero) as numero,p.numero as n,p.produto,p.situacao,p.horaBaixa,TIMEDIFF(p.horaBaixa,hora)  as tempo from porcoes p inner join produto pro on p.produto=pro.descricao left join configtick c on c.id_produto=pro.id where p.caixa='''+caixa+''' and p.dataCadastro='''+data+''' order by p.cv desc',0,1);

  with qrCons do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select p.id,p.hora,p.cv,concat(c.sigla,p.numero)as numero,p.numero as n,p.produto,p.situacao,');
    SQL.Add('horaBaixa,TIMEDIFF(p.horaBaixa,hora)  as tempo from porcoes p inner join produto pro on p.produto=pro.descricao left join configtick c on c.id_produto=pro.id where p.caixa='''+caixa+''' and p.dataCadastro='''+data+''' order by p.cv desc');
    Open;
  end;
  //msql(qrCons,'select hora,cv,numero,produto,situacao,horaBaixa,TIMEDIFF(horaBaixa,hora) as tempo from porcoes where caixa='''+caixa+'''and dataCadastro='''+data+''' order by numero desc',0,1);
  msql(qrCount,'select count(id)as id from porcoes where caixa='''+caixa+''' and dataCadastro='''+data+''' and situacao=''PENDENTE''',0,1);
  txtQtd.Text:=FormatFloat('00',StrToFloat(qrCount.fieldbyname('id').AsString));
  msql(qrCount,'select time_format( SEC_TO_TIME( avg( TIME_TO_SEC( TIMEDIFF(horaBaixa,hora) ) ) ),''%H:%i:%s'')  as id2 from porcoes where caixa='''+caixa+''' and dataCadastro='''+data+'''',0,1);
  if qrCount.RecordCount > 0 then
  t:= qrCount.fieldbyname('id2').AsString;
  if t='' then t:='0';
 // Hora:=StrToTime(t);
  txtMedia.Text:= t;
end;

procedure Tporcoes.DBGrid1DblClick(Sender: TObject);
begin
  txtNumero.Text:=qrCons.fieldbyname('numero').AsString;
  txtID.Text:=qrCons.fieldbyname('id').AsString;
end;

procedure Tporcoes.BitBtn2Click(Sender: TObject);
begin
  msql(qrCons,'update porcoes set situacao=''ENTREGUE'',horaBaixa='''+TimeToStr(now)+''' where id='''+txtID.Text+'''',0,0);
 BitBtn1.Click;
  txtNumero.Clear;
  txtID.Clear;
end;

end.
