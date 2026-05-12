unit UMesa;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, DB,
  ZAbstractRODataset, ZAbstractDataset, ZDataset;

type
  Tmesa = class(TForm)
    DBGrid1: TDBGrid;
    MainMenu1: TMainMenu;
    Fechar1: TMenuItem;
    qrConsulTemp: TZQuery;
    qrBalde: TZQuery;
    qrAcao: TZQuery;
    btnConsVendas: TBitBtn;
    qrP: TZQuery;
    DataSource1: TDataSource;
    txtMesa: TLabeledEdit;
    BitBtn1: TBitBtn;
    qr: TZQuery;
    procedure Fechar1Click(Sender: TObject);
    procedure btnConsVendasClick(Sender: TObject);
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure FormShow(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    autorizaEstorno:integer; idUsuario,data,caixa:string;
  end;

var
  mesa: Tmesa;

implementation

uses Biblioteca, Udm, UPDV;

{$R *.dfm}

procedure Tmesa.Fechar1Click(Sender: TObject);
begin
  close;
end;

procedure Tmesa.btnConsVendasClick(Sender: TObject);
begin
  with qrP do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select * from mesa where dataCadastro='''+data+''' and mesa<>0 order by mesa asc');
    Open;
  end;
end;

procedure Tmesa.DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  with DBGrid1 do
  begin
    if AnsiLowerCase(Column.FieldName) = 'sit' then
    begin
      if qrP.FieldByName('sit').AsString='ABERTA' then
      begin
        Canvas.Brush.Color := clGreen;
      end
      else
      if qrP.FieldByName('sit').AsString='FECHADA' then
      begin
        Canvas.Brush.Color := clRed;
      end;
    end;
    Canvas.FillRect(Rect);
    DefaultDrawColumnCell(Rect,DataCol,Column,State);
  end;
end;

procedure Tmesa.FormShow(Sender: TObject);
begin
  btnConsVendas.Click;
  txtMesa.clear;
end;

procedure Tmesa.DBGrid1DblClick(Sender: TObject);
  var rp:integer;
begin
  rp:=application.MessageBox('Deseja fechar mesa?','Confirmação',4);
  if rp=6 then
  begin
    msql(qrConsulTemp,'select id from itens_vendas_tempmesa where mesa='''+qrP.fieldbyname('mesa').AsString+'''',0,1);
    if(qrConsulTemp.RecordCount > 0)then
    begin
      ShowMessage('Existe itens pendentes nesta mesa');
      pdv.txtMesa.Text:=qrP.fieldbyname('mesa').AsString;
      pdv.txtNome.Text:=qrP.fieldbyname('nome').AsString;
      pdv.consultarVendasMesa;
      pdv.txtProdMesa.SetFocus;
      close;
    end
    else
    begin
      txtMesa.Text:=qrP.fieldbyname('mesa').AsString;
      msql(qr,'update mesa set sit=''FECHADA'' WHERE mesa='''+qrP.fieldbyname('mesa').AsString+'''',0,0);
      txtMesa.Clear;
      btnConsVendas.click;
    end;
  end
  else
  begin
    if qrP.FieldByName('sit').AsString='ABERTA' then
    begin
      pdv.txtMesa.Text:=qrP.fieldbyname('mesa').AsString;
      pdv.txtNome.Text:=qrP.fieldbyname('nome').AsString;
      pdv.consultarVendasMesa;
      pdv.txtProdMesa.SetFocus;
      close;
    end;
  end;
end;

procedure Tmesa.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = vk_f6 then
  begin
    close;
  end;
end;

procedure Tmesa.BitBtn1Click(Sender: TObject);
begin
  msql(qr,'update mesa set sit=''FECHADA'' WHERE mesa='''+txtMesa.Text+'''',0,0);
  txtMesa.Clear;
  btnConsVendas.click;
end;

end.
